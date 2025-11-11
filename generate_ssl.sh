#!/bin/bash
# Generate SSL Certificate for HAProxy

mkdir -p /opt/haproxy-ssl/certs
cd /opt/haproxy-ssl/certs
openssl genrsa -out haproxy.key 2048
openssl req -new -key haproxy.key -out haproxy.csr
openssl x509 -req -days 365 -in haproxy.csr -signkey haproxy.key -out haproxy.crt
cat haproxy.key haproxy.crt > haproxy.pem
echo "✅ SSL Certificates Generated Successfully!"

