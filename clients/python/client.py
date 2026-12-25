#!/usr/bin/env python3
import socket
import ssl
import sys

host = sys.argv[1] if len(sys.argv) > 1 else "127.0.0.1"
port = int(sys.argv[2]) if len(sys.argv) > 2 else 4433

ctx = ssl.SSLContext(ssl.PROTOCOL_TLS_CLIENT)
ctx.minimum_version = ssl.TLSVersion.TLSv1_3
ctx.maximum_version = ssl.TLSVersion.TLSv1_3
ctx.check_hostname = False
ctx.verify_mode = ssl.CERT_NONE

try:
    with socket.create_connection((host, port), timeout=5) as sock:
        with ctx.wrap_socket(sock, server_hostname=host) as tls_sock:
            print(f"RESULT=PASS cipher={tls_sock.cipher()} version={tls_sock.version()}")
except Exception as exc:
    print(f"RESULT=FAIL err={exc}")
    sys.exit(1)
