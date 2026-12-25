// KONGALI1720 — klien uji handshake TLS 1.3 hybrid PQC.
//
// Klien ini hanya menawarkan X25519MLKEM768. Tidak ada fallback diam-diam:
// kalau server tidak mendukung hybrid, handshake gagal (exit 20) alih-alih
// turun ke kurva klasik. Klasifikasi transport dan auth dicatat terpisah.
package main

import (
	"crypto/tls"
	"crypto/x509"
	"errors"
	"flag"
	"fmt"
	"io"
	"net"
	"os"
	"path/filepath"
	"strings"
	"time"
)

// Kode keluar, sama untuk semua klien di repo ini.
const (
	exitPass      = 0  // transport=hybrid
	exitDowngrade = 10 // transport=classic, ditandai harvest-risk=yes
	exitHandshake = 20 // handshake gagal
	exitUnknown   = 21 // hasil tidak bisa diklasifikasi
	exitTimeout   = 24 // batas waktu terlampaui
	exitVerify    = 30 // verifikasi sertifikat gagal
)

// Options adalah seluruh masukan klien. Dipisah dari main supaya bisa diuji.
type Options struct {
	Host    string
	Port    string
	SNI     string
	CADir   string
	Timeout time.Duration
}

// Result adalah keluaran ter-normalisasi satu percobaan.
type Result struct {
	Fields []string // urutan baris key=value
	Exit   int
}

// BuildPool memuat semua *.crt sebagai CA tepercaya.
func BuildPool(dir string) (*x509.CertPool, error) {
	pool := x509.NewCertPool()
	entries, err := os.ReadDir(dir)
	if err != nil {
		return nil, fmt.Errorf("baca CA dir %s: %w", dir, err)
	}
	added := 0
	for _, e := range entries {
		if e.IsDir() || !strings.HasSuffix(e.Name(), ".crt") {
			continue
		}
		pem, err := os.ReadFile(filepath.Join(dir, e.Name()))
		if err != nil {
			return nil, fmt.Errorf("baca %s: %w", e.Name(), err)
		}
		if pool.AppendCertsFromPEM(pem) {
			added++
		}
	}
	if added == 0 {
		return nil, fmt.Errorf("tidak ada CA di %s (jalankan make certs)", dir)
	}
	return pool, nil
}

// ClassifyTransport memetakan CurveID hasil negosiasi ke kelas transport.
func ClassifyTransport(id tls.CurveID) string {
	switch id {
	case tls.X25519MLKEM768:
		return "hybrid"
	case 0:
		return "none"
	default:
		return "classic"
	}
}

// ClassifyAuth melihat tanda tangan sertifikat peer. Ini otentikasi, bukan
// key exchange: sesi bisa hybrid di transport tapi klasik di auth.
// Dicocokkan lewat nama supaya tetap kompilasi di Go 1.25/1.26; pengenalan
// sertifikat ML-DSA di crypto/x509 baru ada di Go 1.27.
func ClassifyAuth(certs []*x509.Certificate) string {
	if len(certs) == 0 {
		return "none"
	}
	if strings.HasPrefix(certs[0].SignatureAlgorithm.String(), "ML-DSA") {
		return "hybrid"
	}
	return "classic"
}

// ExitFor memetakan error handshake ke kode keluar.
func ExitFor(err error) int {
	var nerr net.Error
	if errors.As(err, &nerr) && nerr.Timeout() {
		return exitTimeout
	}
	var cverr *tls.CertificateVerificationError
	if errors.As(err, &cverr) {
		return exitVerify
	}
	var ua x509.UnknownAuthorityError
	if errors.As(err, &ua) {
		return exitVerify
	}
	var he x509.HostnameError
	if errors.As(err, &he) {
		return exitVerify
	}
	var ce x509.CertificateInvalidError
	if errors.As(err, &ce) {
		return exitVerify
	}
	return exitHandshake
}

// TLSConfig membangun konfigurasi klien: TLS 1.3 saja, satu grup hibrida.
// CurvePreferences sengaja diisi satu nilai supaya tidak ada fallback.
func TLSConfig(opts Options, pool *x509.CertPool) *tls.Config {
	return &tls.Config{
		ServerName:       opts.SNI,
		MinVersion:       tls.VersionTLS13,
		MaxVersion:       tls.VersionTLS13,
		CurvePreferences: []tls.CurveID{tls.X25519MLKEM768},
		RootCAs:          pool,
	}
}

// attempt menjalankan satu handshake dan mengembalikan Result tanpa memanggil
// os.Exit, sehingga bisa dipakai di dalam test.
func attempt(opts Options) Result {
	pool, err := BuildPool(opts.CADir)
	if err != nil {
		return Result{
			Fields: []string{"result=fail", "reason=ca", "error=" + err.Error()},
			Exit:   exitUnknown,
		}
	}

	d := &net.Dialer{Timeout: opts.Timeout}
	raw, err := d.Dial("tcp", net.JoinHostPort(opts.Host, opts.Port))
	if err != nil {
		return Result{
			Fields: []string{"result=fail", "reason=dial", "error=" + err.Error()},
			Exit:   ExitFor(err),
		}
	}
	defer raw.Close()
	_ = raw.SetDeadline(time.Now().Add(opts.Timeout))

	conn := tls.Client(raw, TLSConfig(opts, pool))
	if herr := conn.Handshake(); herr != nil {
		// Transport yang sempat dinegosiasikan tetap dicatat walau auth gagal.
		fields := []string{"result=fail", "reason=handshake"}
		if cs := conn.ConnectionState(); cs.CurveID != 0 {
			fields = append(fields,
				"negotiated_group="+cs.CurveID.String(),
				"transport="+ClassifyTransport(cs.CurveID))
		}
		fields = append(fields, "error="+herr.Error())
		return Result{Fields: fields, Exit: ExitFor(herr)}
	}
	defer conn.Close()

	cs := conn.ConnectionState()
	transport := ClassifyTransport(cs.CurveID)
	auth := ClassifyAuth(cs.PeerCertificates)

	fields := []string{
		"target=" + net.JoinHostPort(opts.Host, opts.Port),
		"sni=" + opts.SNI,
		"requested_group=X25519MLKEM768",
		"negotiated_group=" + cs.CurveID.String(),
		"tls_version=" + tls.VersionName(cs.Version),
	}
	if len(cs.PeerCertificates) > 0 {
		fields = append(fields, "peer_sigtype="+cs.PeerCertificates[0].SignatureAlgorithm.String())
	} else {
		fields = append(fields, "peer_sigtype=none")
	}
	fields = append(fields, "verification=OK", "transport="+transport, "auth="+auth)
	if transport == "classic" {
		fields = append(fields, "harvest-risk=yes")
	}

	switch transport {
	case "hybrid":
		fields = append(fields, "result=pass")
		return Result{Fields: fields, Exit: exitPass}
	case "classic":
		fields = append(fields, "result=pass-downgrade")
		return Result{Fields: fields, Exit: exitDowngrade}
	default:
		fields = append(fields, "result=unknown")
		return Result{Fields: fields, Exit: exitUnknown}
	}
}

func main() {
	opts := Options{}
	flag.StringVar(&opts.Host, "host", "127.0.0.1", "alamat tujuan")
	flag.StringVar(&opts.Port, "port", "4433", "port tujuan")
	flag.StringVar(&opts.SNI, "sni", "localhost", "SNI sekaligus nama host yang diverifikasi")
	flag.StringVar(&opts.CADir, "ca", "pki/ca", "direktori CA tepercaya (*.crt)")
	flag.DurationVar(&opts.Timeout, "timeout", 15*time.Second, "batas waktu handshake")
	flag.Parse()

	if err := os.MkdirAll("logs", 0o755); err != nil {
		fmt.Fprintf(os.Stderr, "log: %v\n", err)
		os.Exit(exitUnknown)
	}
	stamp := time.Now().Format("20060102T150405")
	f, err := os.Create(filepath.Join("logs", "go-client-"+stamp+".log"))
	if err != nil {
		fmt.Fprintf(os.Stderr, "log: %v\n", err)
		os.Exit(exitUnknown)
	}
	defer f.Close()
	w := io.MultiWriter(os.Stdout, f)

	res := attempt(opts)
	fmt.Fprintf(w, "ts=%s\n", stamp)
	for _, line := range res.Fields {
		fmt.Fprintln(w, line)
	}
	os.Exit(res.Exit)
}
