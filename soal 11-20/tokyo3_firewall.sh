#!/bin/bash
set -u

TOKYO_IP="192.242.4.106"
DUMMY_IP="192.242.4.51"
PING_LIMIT="5/second"
PING_BURST="5"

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
ensure_listener 80 /tmp/tokyo80.txt
ensure_listener 8080 /tmp/tokyo8080.txt

iptables -P INPUT ACCEPT
iptables -F INPUT

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

iptables -A INPUT -p tcp -s "$DUMMY_IP" -m multiport --dports 22,23,3306 \
  -j LOG --log-prefix "SCAN-NERV: " --log-level 4
iptables -A INPUT -p tcp -s "$DUMMY_IP" -m multiport --dports 22,23,3306 \
  -j REJECT --reject-with tcp-reset

iptables -A INPUT -p icmp --icmp-type echo-request \
  -m limit --limit "$PING_LIMIT" --limit-burst "$PING_BURST" -j ACCEPT
iptables -A INPUT -p icmp --icmp-type echo-request -j DROP

echo "Tokyo3-Core firewall aktif (IP=$TOKYO_IP)."
echo "Counter LOG/REJECT/DROP bisa dilihat dengan: iptables -L INPUT -n -v --line-numbers"
iptables -L INPUT -n -v --line-numbers
