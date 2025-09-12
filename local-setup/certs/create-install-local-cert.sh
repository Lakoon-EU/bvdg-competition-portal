#!/bin/bash

echo "Create and Install certificate globally.."
#mkcert -install
#mkcert localhost

# Genesis Connector needs the pair to create JWT token
# Create Private key
openssl genpkey -algorithm RSA -out private.pem -pkeyopt rsa_keygen_bits:4096

# Create Public key
openssl rsa -pubout -in private.pem -out public.pem
