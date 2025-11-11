#!/bin/bash
# HAProxy SSL Frontend Installation Script

sudo yum install -y gcc zlib-devel openssl-devel pcre-devel apr-devel libxml2-devel libcurl-devel expat-devel
cd /softwares
wget https://www.haproxy.org/download/2.8/src/haproxy-2.8.7.tar.gz
tar -zxvf haproxy-2.8.7.tar.gz
cd haproxy-2.8.7
make TARGET=linux-glibc USE_OPENSSL=1 USE_PCRE2=1
make PREFIX=/opt/haproxy-ssl install
echo "✅ HAProxy Installed Successfully!"

