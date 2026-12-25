OSSL := /opt/ossl35/bin/openssl
export LD_LIBRARY_PATH := /opt/ossl35/lib

.PHONY: build verify certs matrix clean

build:
	bash scripts/00-build-ossl35.sh

verify:
	$(OSSL) version | grep -q '^OpenSSL 3\.5' || { echo "OpenSSL != 3.5"; exit 1; }
	$(OSSL) list -tls-groups | grep -q X25519MLKEM768 || { echo "X25519MLKEM768 tidak ada"; exit 1; }
	@echo "OK"

certs:
	bash scripts/10-gen-certs.sh

matrix:
	bash scripts/20-run-matrix.sh

clean:
	rm -rf logs/*.log pki
