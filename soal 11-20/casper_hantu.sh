#!/bin/bash
set -u

CASPER_IP="192.242.4.66"
CASPER_PORT="5000"

install_core() {
  if ! command -v iptables >/dev/null 2>&1; then
    if command -v apt-get >/dev/null 2>&1; then
      apt-get update
      DEBIAN_FRONTEND=noninteractive apt-get install -y iptables
    else
      apk add --no-cache iptables
    fi
  fi
  if ! command -v nc >/dev/null 2>&1; then
    if command -v apt-get >/dev/null 2>&1; then
      DEBIAN_FRONTEND=noninteractive apt-get install -y netcat-traditional || \
      DEBIAN_FRONTEND=noninteractive apt-get install -y netcat-openbsd
    else
      apk add --no-cache netcat-openbsd
    fi
  fi
}

ensure_listener() {
  port="$1"; file="$2"
  if ! ps | grep "[n]c -l -p $port" >/dev/null 2>&1; then
    nohup sh -c "while true; do nc -l -p $port >> $file; done" >/dev/null 2>&1 &
  fi
}

install_core
ensure_listener "$CASPER_PORT" /tmp/casper5000.txt

iptables -P INPUT ACCEPT
iptables -P OUTPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -F INPUT
iptables -F OUTPUT
iptables -F FORWARD
iptables -X 2>/dev/null || true

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

iptables -A INPUT -p tcp --dport "$CASPER_PORT" -j ACCEPT

iptables -P INPUT DROP

echo "Casper ghost aktif (IP=$CASPER_IP)."
echo "Policy INPUT sekarang: $(iptables -S INPUT | head -n 1)"
