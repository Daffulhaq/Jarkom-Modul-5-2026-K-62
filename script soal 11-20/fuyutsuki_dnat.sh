#!/bin/bash
set -u

CASPER_IP="192.242.4.66"
ZERUEL_IP="192.242.4.90"
PENPEN_IP="192.242.3.195"
SERVICE_PORT="9000"

install_core() {
  if ! command -v iptables >/dev/null 2>&1; then
    if command -v apt-get >/dev/null 2>&1; then
      apt-get update
      DEBIAN_FRONTEND=noninteractive apt-get install -y iptables
    else
      apk add --no-cache iptables
    fi
  fi
  if ! command -v conntrack >/dev/null 2>&1; then
    if command -v apt-get >/dev/null 2>&1; then
      DEBIAN_FRONTEND=noninteractive apt-get install -y conntrack || true
    else
      apk add --no-cache conntrack-tools || true
    fi
  fi
}

install_core
sysctl -w net.ipv4.ip_forward=1 >/dev/null 2>&1 || true

RULE="-i eth3 -p tcp -s $CASPER_IP -d $ZERUEL_IP --dport $SERVICE_PORT -j DNAT --to-destination $PENPEN_IP:$SERVICE_PORT"
iptables -t nat -C PREROUTING $RULE 2>/dev/null || iptables -t nat -A PREROUTING $RULE

iptables -C FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT 2>/dev/null || \
  iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
FRULE="-i eth3 -o eth2 -p tcp -s $CASPER_IP -d $PENPEN_IP --dport $SERVICE_PORT -j ACCEPT"
iptables -C FORWARD $FRULE 2>/dev/null || iptables -A FORWARD $FRULE

echo "DNAT Fuyutsuki aktif."
echo "TCP  $CASPER_IP -> $ZERUEL_IP:$SERVICE_PORT  akan sampai ke $PENPEN_IP:$SERVICE_PORT"
echo "ICMP tidak dialihkan."
iptables -t nat -L PREROUTING -n -v --line-numbers
