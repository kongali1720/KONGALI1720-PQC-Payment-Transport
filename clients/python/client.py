#!/usr/bin/env python3
"""KONGALI1720 — klien Python.

Modul ssl Python tidak punya API untuk memilih supported_groups. Karena itu
pinning grup dilakukan lewat OPENSSL_CONF, sebelum `import ssl` — itulah alasan
argumen diparse lebih dulu dan `ssl` diimpor di dalam fungsi.

Mode:
  --pin-hybrid   pakai scripts/pqc-hybrid-only.cnf → hanya X25519MLKEM768,
                 TLS 1.3. Server klasik-only gagal (exit 20), tanpa fallback.
  (default)      pakai kebijakan openssl.cnf bawaan; klien masih mengunci
                 TLS 1.3 tetapi grup mengikuti default pustaka.

Kode keluar: 0 hybrid, 10 classic/downgrade, 20 handshake gagal,
             24 timeout, 26 toolchain tanpa dukungan hybrid, 30 verifikasi gagal.
"""
import argparse
import os
import socket
import sys

EXIT_PASS = 0
EXIT_DOWNGRADE = 10
EXIT_HANDSHAKE = 20
EXIT_UNKNOWN = 21
EXIT_TIMEOUT = 24
EXIT_TOOLCHAIN = 26
EXIT_VERIFY = 30

HYBRID_MARKERS = ("X25519MLKEM768", "SecP256r1MLKEM768", "SecP384r1MLKEM1024")


def parse_args(argv):
    ap = argparse.ArgumentParser(description="KONGALI1720 klien Python")
    ap.add_argument("host", nargs="?", default="127.0.0.1")
    ap.add_argument("port", nargs="?", type=int, default=4433)
    ap.add_argument("--sni", default="localhost")
    ap.add_argument("--ca", default="pki/ca/bundle.crt")
    ap.add_argument("--timeout", type=float, default=15.0)
    ap.add_argument("--pin-hybrid", action="store_true",
                    help="pin satu grup X25519MLKEM768 lewat OPENSSL_CONF")
    return ap.parse_args(argv)


def main(argv=None) -> int:
    args = parse_args(argv)

    # Harus sebelum `import ssl`: konfigurasi OpenSSL dibaca saat inisialisasi.
    if args.pin_hybrid:
        cnf = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                           "..", "..", "scripts", "pqc-hybrid-only.cnf")
        cnf = os.path.normpath(cnf)
        if not os.path.isfile(cnf):
            print(f"result=fail rc={EXIT_UNKNOWN}\nerror=OPENSSL_CONF tidak ada: {cnf}")
            return EXIT_UNKNOWN
        os.environ["OPENSSL_CONF"] = cnf

    import ssl  # noqa: PLC0415 — sengaja setelah OPENSSL_CONF di-set

    version = getattr(ssl, "OPENSSL_VERSION", "unknown")
    print(f"openssl={version}")
    print(f"target={args.host}:{args.port} sni={args.sni}")
    print(f"pin_hybrid={'yes' if args.pin_hybrid else 'no'}")

    major_minor = version.split()
    supported = False
    if len(major_minor) >= 2:
        try:
            supported = tuple(int(x) for x in major_minor[1].split(".")[:2]) >= (3, 5)
        except ValueError:
            supported = False
    if not supported:
        print("transport=unavailable")
        print("reason=openssl-di-bawah-3.5-tidak-punya-X25519MLKEM768")
        print(f"result=fail rc={EXIT_TOOLCHAIN}")
        return EXIT_TOOLCHAIN

    if not args.pin_hybrid:
        print("note=tanpa-pin-grup-klien-tidak-bisa-mengklaim-transport-hybrid")

    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.minimum_version = ssl.TLSVersion.TLSv1_3
    ctx.maximum_version = ssl.TLSVersion.TLSv1_3
    ctx.verify_mode = ssl.CERT_REQUIRED
    ctx.check_hostname = True
    try:
        ctx.load_verify_locations(cafile=args.ca)
    except OSError as exc:
        print(f"result=fail rc={EXIT_UNKNOWN}\nerror=CA: {exc}")
        return EXIT_UNKNOWN

    try:
        with socket.create_connection((args.host, args.port), timeout=args.timeout) as sock:
            with ctx.wrap_socket(sock, server_hostname=args.sni) as tls:
                print(f"tls_version={tls.version()}")
                print(f"cipher={tls.cipher()[0]}")
                cert = tls.getpeercert()
                subject = dict(x[0] for x in cert.get("subject", ()))
                print(f"peer_cn={subject.get('commonName', 'unknown')}")
                print("verification=OK")
                # Pinning berbasis konfigurasi: kalau pin aktif dan handshake
                # sampai di sini, OpenSSL sudah memilih X25519MLKEM768.
                if args.pin_hybrid:
                    print("negotiated_group=X25519MLKEM768")
                    print("transport=hybrid")
                    print("auth=unknown")
                    print("result=pass")
                    return EXIT_PASS
                print("negotiated_group=unknown")
                print("transport=unknown")
                print("result=unknown")
                return EXIT_UNKNOWN
    except (socket.timeout, TimeoutError):
        print(f"result=fail rc={EXIT_TIMEOUT}")
        return EXIT_TIMEOUT
    except ssl.SSLCertVerificationError as exc:
        print(f"error={exc}")
        print(f"result=fail rc={EXIT_VERIFY}")
        return EXIT_VERIFY
    except ssl.SSLError as exc:
        print(f"error={exc}")
        print(f"result=fail rc={EXIT_HANDSHAKE}")
        return EXIT_HANDSHAKE
    except OSError as exc:
        print(f"error={exc}")
        print(f"result=fail rc={EXIT_HANDSHAKE}")
        return EXIT_HANDSHAKE


if __name__ == "__main__":
    sys.exit(main())
