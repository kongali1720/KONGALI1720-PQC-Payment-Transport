#!/usr/bin/env python3
"""KONGALI1720 — klien Python.

Modul ssl Python tidak punya API untuk memilih grup TLS (X25519MLKEM768);
pilihan grup mengikuti pustaka OpenSSL yang ditautkan ke interpreter. Klien
ini karena itu:

  * memverifikasi sertifikat (load CA bundle, hostname check),
  * mengunci TLS 1.3,
  * melaporkan grup yang dinegosiasikan kalau API-nya tersedia,
  * keluar 26 (toolchain tidak mendukung hybrid) kalau OpenSSL < 3.5.

Kode keluar: 0 hybrid, 10 classic/downgrade, 20 handshake gagal,
             24 timeout, 26 toolchain tanpa dukungan hybrid, 30 verifikasi gagal.
"""
import argparse
import socket
import ssl
import sys

EXIT = {"pass": 0, "classic": 10, "handshake": 20, "timeout": 24, "toolchain": 26, "verify": 30}

HYBRID_MARKERS = ("X25519MLKEM768", "SecP256r1MLKEM768", "MLKEM")


def openssl_version() -> str:
    return getattr(ssl, "OPENSSL_VERSION", "unknown")


def supports_hybrid() -> bool:
    """Hybrid group ada di OpenSSL >= 3.5; modul ssl tidak membuka daftar grup."""
    v = openssl_version()
    parts = v.split()
    if len(parts) >= 2:
        try:
            return tuple(int(x) for x in parts[1].split(".")[:2]) >= (3, 5)
        except ValueError:
            return False
    return False


def main() -> int:
    ap = argparse.ArgumentParser(description="KONGALI1720 klien Python")
    ap.add_argument("host", nargs="?", default="127.0.0.1")
    ap.add_argument("port", nargs="?", type=int, default=4433)
    ap.add_argument("--sni", default="localhost")
    ap.add_argument("--ca", default="pki/ca/bundle.crt")
    ap.add_argument("--timeout", type=float, default=15.0)
    args = ap.parse_args()

    version = openssl_version()
    if not supports_hybrid():
        print(f"openssl={version}")
        print("transport=unavailable")
        print("reason=python-ssl-tidak-bisa-memilih-grup-dan-openssl-masih-di-bawah-3.5")
        print("result=fail rc=26")
        return EXIT["toolchain"]

    ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
    ctx.minimum_version = ssl.TLSVersion.TLSv1_3
    ctx.maximum_version = ssl.TLSVersion.TLSv1_3
    ctx.verify_mode = ssl.CERT_REQUIRED
    ctx.check_hostname = True
    try:
        ctx.load_verify_locations(cafile=args.ca)
    except OSError as exc:
        print(f"result=fail rc=21\nerror=CA: {exc}")
        return 21

    try:
        with socket.create_connection((args.host, args.port), timeout=args.timeout) as sock:
            with ctx.wrap_socket(sock, server_hostname=args.sni) as tls:
                print(f"openssl={version}")
                print(f"target={args.host}:{args.port} sni={args.sni}")
                print(f"tls_version={tls.version()}")
                print(f"cipher={tls.cipher()[0]}")
                print("negotiated_group=unknown")
                print("transport=unknown")
                print("result=unknown")
                return 21
    except (socket.timeout, TimeoutError):
        print(f"target={args.host}:{args.port} sni={args.sni}")
        print("result=fail rc=24")
        return EXIT["timeout"]
    except ssl.SSLCertVerificationError as exc:
        print(f"target={args.host}:{args.port} sni={args.sni}")
        print(f"error={exc}")
        print("result=fail rc=30")
        return EXIT["verify"]
    except (ssl.SSLError, OSError) as exc:
        print(f"target={args.host}:{args.port} sni={args.sni}")
        print(f"error={exc}")
        print("result=fail rc=20")
        return EXIT["handshake"]


if __name__ == "__main__":
    sys.exit(main())
