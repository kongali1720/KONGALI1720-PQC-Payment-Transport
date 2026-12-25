package main

import (
	"crypto/tls"
	"crypto/x509"
	"errors"
	"net"
	"strings"
	"testing"
	"time"
)

func TestClassifyTransport(t *testing.T) {
	cases := []struct {
		id   tls.CurveID
		want string
	}{
		{tls.X25519MLKEM768, "hybrid"},
		{tls.X25519, "classic"},
		{tls.CurveP256, "classic"},
		{0, "none"},
	}
	for _, c := range cases {
		if got := ClassifyTransport(c.id); got != c.want {
			t.Errorf("ClassifyTransport(%v) = %q, mau %q", c.id, got, c.want)
		}
	}
}

func TestClassifyAuth(t *testing.T) {
	if got := ClassifyAuth(nil); got != "none" {
		t.Errorf("tanpa sertifikat: %q", got)
	}
	ec := &x509.Certificate{SignatureAlgorithm: x509.ECDSAWithSHA256}
	if got := ClassifyAuth([]*x509.Certificate{ec}); got != "classic" {
		t.Errorf("ECDSA: %q", got)
	}
}

func TestClassifyAuthMLDSA(t *testing.T) {
	// 18 = ML-DSA-65 di Go 1.27+. Tanpa konstanta supaya tetap kompilasi di 1.25.
	sig := x509.SignatureAlgorithm(18)
	if !strings.HasPrefix(sig.String(), "ML-DSA") {
		t.Skip("Go ini belum mengenal ML-DSA; klasifikasi auth=hybrid butuh Go 1.27+")
	}
	if got := ClassifyAuth([]*x509.Certificate{{SignatureAlgorithm: sig}}); got != "hybrid" {
		t.Errorf("ML-DSA: %q", got)
	}
}

func TestExitFor(t *testing.T) {
	if got := ExitFor(&net.DNSError{IsTimeout: true}); got != exitTimeout {
		t.Errorf("timeout: %d", got)
	}
	if got := ExitFor(x509.UnknownAuthorityError{}); got != exitVerify {
		t.Errorf("unknown authority: %d", got)
	}
	if got := ExitFor(&tls.CertificateVerificationError{Err: errors.New("x")}); got != exitVerify {
		t.Errorf("cert verification: %d", got)
	}
	if got := ExitFor(errors.New("handshake")); got != exitHandshake {
		t.Errorf("generic: %d", got)
	}
}

func TestTLSConfigPinned(t *testing.T) {
	cfg := TLSConfig(Options{SNI: "localhost"}, nil)
	if cfg.MinVersion != tls.VersionTLS13 || cfg.MaxVersion != tls.VersionTLS13 {
		t.Fatal("TLS 1.3 harus dikunci min dan max")
	}
	if len(cfg.CurvePreferences) != 1 || cfg.CurvePreferences[0] != tls.X25519MLKEM768 {
		t.Fatalf("CurvePreferences harus tunggal X25519MLKEM768, dapat %v", cfg.CurvePreferences)
	}
	if cfg.InsecureSkipVerify {
		t.Fatal("verifikasi sertifikat tidak boleh dilewati")
	}
}

func TestBuildPoolMissingDir(t *testing.T) {
	if _, err := BuildPool("tidak-ada"); err == nil {
		t.Fatal("direktori CA yang tidak ada harus error")
	}
}

func TestAttemptNoServer(t *testing.T) {
	// Port 1 tertutup: harus gagal di dial, bukan panik.
	res := attempt(Options{Host: "127.0.0.1", Port: "1", SNI: "localhost",
		CADir: "../../pki/ca", Timeout: 2 * time.Second})
	if res.Exit == exitPass {
		t.Fatalf("tidak mungkin lulus tanpa server: %v", res.Fields)
	}
}
