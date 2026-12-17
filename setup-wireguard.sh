#!/usr/bin/env bash
# প্রতিটা দেশের VPS-এ (Ubuntu 22/24, root) চালান:  bash setup-wireguard.sh <COUNTRY>
set -e
COUNTRY=${1:-server}
apt-get update -y && apt-get install -y wireguard qrencode curl
IFACE=$(ip route | awk '/default/{print $5; exit}')
PUBIP=$(curl -s https://api.ipify.org)
cd /etc/wireguard; umask 077
wg genkey | tee srv.key | wg pubkey > srv.pub
wg genkey | tee cli.key | wg pubkey > cli.pub
cat > wg0.conf <<CFG
[Interface]
Address = 10.8.0.1/24
ListenPort = 51820
PrivateKey = $(cat srv.key)
PostUp = iptables -A FORWARD -i wg0 -j ACCEPT; iptables -t nat -A POSTROUTING -o $IFACE -j MASQUERADE
PostDown = iptables -D FORWARD -i wg0 -j ACCEPT; iptables -t nat -D POSTROUTING -o $IFACE -j MASQUERADE
[Peer]
PublicKey = $(cat cli.pub)
AllowedIPs = 10.8.0.2/32
CFG
echo "net.ipv4.ip_forward=1" > /etc/sysctl.d/99-wg.conf; sysctl --system >/dev/null
systemctl enable --now wg-quick@wg0
cat > /root/$COUNTRY.conf <<CFG
[Interface]
PrivateKey = $(cat cli.key)
Address = 10.8.0.2/32
DNS = 1.1.1.1
MTU = 1280
[Peer]
PublicKey = $(cat srv.pub)
Endpoint = $PUBIP:51820
AllowedIPs = 0.0.0.0/0, ::/0
PersistentKeepalive = 25
CFG
echo "=== /root/$COUNTRY.conf ==="; cat /root/$COUNTRY.conf
qrencode -t ansiutf8 < /root/$COUNTRY.conf
echo "এই .conf ফাইল বা QR অ্যাপে Import করুন। ফাইলের নাম = দেশ।"
