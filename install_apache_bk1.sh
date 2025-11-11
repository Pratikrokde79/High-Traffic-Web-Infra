#!/bin/bash
# Apache Backend 1 Setup Script

sudo yum install -y apr* gcc wget net-tools pcre pcre-devel zlib zlib-devel openssl-devel redhat-rpm-config
wget https://archive.apache.org/dist/httpd/httpd-2.4.58.tar.gz
tar -zxvf httpd-2.4.58.tar.gz
cd httpd-2.4.58
./configure --prefix=/opt/apache81_bk1 --enable-mods-shared=all --enable-so --enable-cgi --enable-proxy --enable-headers --enable-expires --enable-vhost-alias --enable-info --enable-rewrite --enable-speling --enable-usertrack --enable-deflate --enable-ssl --enable-mime-magic --enable-unique-id --with-apr=/usr/bin/apr-1-config
make && make install
echo "✅ Apache Backend 1 Installed Successfully!"

