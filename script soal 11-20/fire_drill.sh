#!/bin/bash
set -u

NODE="${1:-}"
if [ -z "$NODE" ]; then
  echo "Usage: bash /root/fire_drill.sh <nama_node>" >&2
  exit 1
fi

RULES="/root/${NODE}.rules"
ROUTE="/root/${NODE}.sh"

if [ ! -f "$ROUTE" ]; then
  echo "ERROR: $ROUTE tidak ditemukan." >&2
  exit 1
fi

clear_rules() {
  iptables -P INPUT ACCEPT
  iptables -P OUTPUT ACCEPT
  iptables -P FORWARD ACCEPT
  iptables -F
  iptables -X 2>/dev/null || true
  iptables -Z 2>/dev/null || true

  iptables -t nat -F 2>/dev/null || true
  iptables -t nat -X 2>/dev/null || true
  iptables -t nat -Z 2>/dev/null || true

  iptables -t mangle -F 2>/dev/null || true
  iptables -t mangle -X 2>/dev/null || true
  iptables -t mangle -Z 2>/dev/null || true
}

clear_routes() {
  ip route show table main | grep ' via ' | while read -r line; do
    ip route del $line 2>/dev/null || true
  done
}

snapshot() {
  n="$1"
  iptables -S > "/tmp/${NODE}.filter.${n}"
  iptables -t nat -S > "/tmp/${NODE}.nat.${n}"
  ip route > "/tmp/${NODE}.route.${n}"
  echo "[$NODE] restore ke-$n -> filter=$(wc -l < /tmp/${NODE}.filter.${n}) baris, nat=$(wc -l < /tmp/${NODE}.nat.${n}) baris, route=$(wc -l < /tmp/${NODE}.route.${n}) baris"
}

iptables-save > "$RULES"
echo "Rules tersimpan di $RULES"

restore_once() {
  n="$1"
  clear_rules
  clear_routes

  bash "$ROUTE" > "/tmp/${NODE}.route-script.${n}.log" 2>&1 || true

  iptables-restore < "$RULES"

  snapshot "$n"
}

restore_once 1
restore_once 2

echo "--- Perbandingan restore 1 vs 2 ---"
if diff -u "/tmp/${NODE}.filter.1" "/tmp/${NODE}.filter.2" && \
   diff -u "/tmp/${NODE}.nat.1" "/tmp/${NODE}.nat.2" && \
   diff -u "/tmp/${NODE}.route.1" "/tmp/${NODE}.route.2"; then
  echo "IDENTIK: filter, nat, dan route tidak dobel."
else
  echo "TIDAK IDENTIK: cek /tmp/${NODE}.*.1 dan /tmp/${NODE}.*.2" >&2
fi
