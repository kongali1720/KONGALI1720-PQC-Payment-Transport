SHELL := /bin/bash

.PHONY: build verify certs matrix clean

# Prefix OpenSSL 3.5 diresolusi oleh scripts/env.sh: /opt/ossl35 lalu $HOME/ossl35.
ENV := . scripts/env.sh

build:
	bash scripts/00-build-ossl35.sh

verify:
	$(ENV) && "$$OSSL" version | grep -q '^OpenSSL 3\.5' || { echo "OpenSSL != 3.5"; exit 1; }
	$(ENV) && "$$OSSL" list -tls-groups | grep -q X25519MLKEM768 || { echo "X25519MLKEM768 tidak ada"; exit 1; }
	@echo "OK"

certs:
	bash scripts/10-gen-certs.sh

matrix:
	bash scripts/20-run-matrix.sh

clean:
	rm -rf logs/*.log pki clients/go/kongali1720-client
