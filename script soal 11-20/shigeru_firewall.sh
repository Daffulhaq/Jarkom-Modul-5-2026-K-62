#!/bin/bash
set -u

UPLINK_IF="eth0"
ZONE_MONO="192.242.4.88/29"
ZONE_RADAR="192.242.4.56/29"
TERMINAL="192.242.4.64/29"
ARMISAEL="192.242.4.91"

install_core() {
  if ! command -v iptables >/dev/null 2>&1; then
    if command -v apt-get >/dev/null 2>&1; then
      apt-get update
      DEBIAN_FRONTEND=noninteractive apt-get install -y iptables
    else
      apk add --no-cache iptables
    fi
  fi
}

install_core
sysctl -w net.ipv4.ip_forward=1 >/dev/null 2>&1 || true

iptables -P INPUT ACCEPT
iptables -F INPUT
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -s "$ARMISAEL/32" -j DROP

iptables -P OUTPUT ACCEPT
iptables -C OUTPUT -d "$ARMISAEL/32" -j DROP 2>/dev/null || \
iptables -A OUTPUT -d "$ARMISAEL/32" -j DROP

iptables -P FORWARD ACCEPT
iptables -F FORWARD

iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

iptables -A FORWARD -s "$ARMISAEL/32" -j DROP
iptables -A FORWARD -d "$ARMISAEL/32" -j DROP

iptables -A FORWARD -s "$ZONE_MONO" -j ACCEPT
iptables -A FORWARD -s "$ZONE_RADAR" -j ACCEPT

iptables -A FORWARD -i "$UPLINK_IF" -p icmp --icmp-type echo-request \
  -s "$TERMINAL" -d "$ZONE_MONO" -j ACCEPT
iptables -A FORWARD -i "$UPLINK_IF" -p icmp --icmp-type echo-request \
  -s "$TERMINAL" -d "$ZONE_RADAR" -j ACCEPT

iptables -A FORWARD -i "$UPLINK_IF" -d "$ZONE_MONO" -j DROP
iptables -A FORWARD -i "$UPLINK_IF" -d "$ZONE_RADAR" -j DROP

echo "Shigeru firewall aktif (uplink=$UPLINK_IF)."
echo "Terminal boleh ping zona; sumber lain dari uplink ditolak."
echo "Armisael terisolasi; Zeruel tetap normal."
iptables -L FORWARD -n -v --line-numbers
