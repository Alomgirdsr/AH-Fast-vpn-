#!/usr/bin/env bash
# V2 এর জন্য সার্ভার: bash setup-shadowsocks.sh
set -e
apt-get update -y && apt-get install -y shadowsocks-libev curl
PASS=$(openssl rand -base64 16); IP=$(curl -s https://api.ipify.org)
cat > /etc/shadowsocks-libev/config.json <<CFG
{"server":"0.0.0.0","server_port":8388,"password":"$PASS","method":"chacha20-ietf-poly1305","mode":"tcp_and_udp"}
CFG
systemctl enable --now shadowsocks-libev
echo "ss://$(echo -n "chacha20-ietf-poly1305:$PASS" | base64 -w0)@$IP:8388#MyVPN"
