#! /bin/bash

set -e  # Stop script on error

# The client root CA is valid for 10 years, much longer than the client SAE certificates that it
# signs (1 year, see generate-client-sae-certificate-and-key.sh). So you can issue new SAE
# certificates for years without generating and uploading a new client root CA certificate.

# The extensions are listed explicitly instead of relying on the defaults of openssl, which differ
# between OpenSSL and LibreSSL (the openssl of macOS). basicConstraints, the keyCertSign key usage,
# and the subject key identifier are required of a CA by RFC 5280, and are checked by TLS
# implementations that verify certificates strictly.
cat > client-root-ca.conf <<EOF
[req]
prompt = no
distinguished_name = dn
x509_extensions = v3_ca
[dn]
CN = client-root-ca
[v3_ca]
basicConstraints = critical, CA:TRUE
keyUsage = critical, keyCertSign, cRLSign
subjectKeyIdentifier = hash
EOF

openssl req -x509 \
            -sha256 \
            -days 3650 \
            -nodes \
            -newkey rsa:2048 \
            -config client-root-ca.conf \
            -keyout client-root-ca.key \
            -out client-root-ca.crt \
            >/dev/null \
            2>/dev/null

rm client-root-ca.conf
