#!/bin/bash
# Generates a self-signed certificate covering app.localhost and api.localhost.
# Replace with real certs (e.g. from Let's Encrypt) for production.

set -e

CERTS_DIR="$(dirname "$0")/certs"
KEY="$CERTS_DIR/server.key"
CERT="$CERTS_DIR/server.crt"
COMBINED="$CERTS_DIR/combined.pem"

openssl req -x509 -newkey rsa:4096 -sha256 -days 365 -nodes \
  -keyout "$KEY" \
  -out "$CERT" \
  -subj "/CN=localhost" \
  -addext "subjectAltName=DNS:app.localhost,DNS:api.localhost,DNS:localhost"

cat "$CERT" "$KEY" > "$COMBINED"

echo "Certificates written to $CERTS_DIR"
echo "  $CERT"
echo "  $KEY"
echo "  $COMBINED (HAProxy combined format)"
