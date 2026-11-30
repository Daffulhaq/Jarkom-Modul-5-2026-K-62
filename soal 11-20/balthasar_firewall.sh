#!/bin/bash
set -u

BALTHASAR_IP="192.242.4.67"
CASPER_IP="192.242.4.66"
PILOT_SRC="192.242.4.74 192.242.4.75 192.242.4.76 192.242.3.130"
ALLOW_SRC="$CASPER_IP $PILOT_SRC"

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
ensure_listener 5000 /tmp/balthasar5000.txt
ensure_listener 5001 /tmp/balthasar5001.txt

iptables -P INPUT ACCEPT
iptables -F INPUT

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

for src in $ALLOW_SRC; do
  iptables -A INPUT -p tcp -s "$src" -m multiport --dports 5000,5001 -j ACCEPT
done

iptables -A INPUT -p tcp -m multiport --dports 5000,5001 \
  -j REJECT --reject-with tcp-reset

echo "Balthasar aktif (IP=$BALTHASAR_IP)."
echo "Diizinkan: $ALLOW_SRC"
iptables -L INPUT -n -v --line-numbers
