#!/bin/bash
yum update -y

amazon-linux-extras install -y epel
yum install -y wireguard-tools

mkdir -p /etc/wireguard
umask 077

cat <<EOF >/etc/wireguard/wg0.conf
[Interface]
Address = 10.8.0.1/24
ListenPort = 51820
PrivateKey = REPLACE_WITH_SERVER_PRIVATE_KEY

# Add peer configs here or manage them via your pipeline
EOF

systemctl enable wg-quick@wg0
systemctl start wg-quick@wg0

