#! /bin/bash

set -e  # Stop script on error

# The client root CA is valid for 10 years, much longer than the client SAE certificates that it
# signs (1 year, see generate-client-sae-certificate-and-key.sh). So you can issue new SAE
# certificates for years without generating and uploading a new client root CA certificate.

openssl req -x509 \
            -sha256 \
            -days 3650 \
            -nodes \
            -newkey rsa:2048 \
            -subj "/CN=client-root-ca" \
            -keyout client-root-ca.key \
            -out client-root-ca.crt \
            >/dev/null \
            2>/dev/null
