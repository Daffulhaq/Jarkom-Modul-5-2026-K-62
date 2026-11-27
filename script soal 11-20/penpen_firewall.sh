#!/bin/bash
set -u

PILOT_START="08:00"
PILOT_STOP="16:00"
PILOT_DAYS="Mon,Tue,Wed,Thu,Fri"
STAF_START="17:00"
STAF_STOP="23:00"

PILOT_SRC="192.242.4.74 192.242.4.75 192.242.4.76 192.242.3.130"
STAF_SRC="192.242.4.82 192.242.4.83"
DUMMY_SRC="192.242.4.50 192.242.4.51 192.242.4.102"

wib_to_utc() {
  t="$1"
  h="${t%%:*}"; m="${t##*:}"
  total=$((10#$h * 60 + 10#$m - 7 * 60))
  while [ "$total" -lt 0 ]; do total=$((total + 1440)); done
  printf '%02d:%02d' $((total / 60)) $((total % 60))
}

PILOT_START_UTC="$(wib_to_utc "$PILOT_START")"
PILOT_STOP_UTC="$(wib_to_utc "$PILOT_STOP")"
STAF_START_UTC="$(wib_to_utc "$STAF_START")"
STAF_STOP_UTC="$(wib_to_utc "$STAF_STOP")"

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
ensure_listener 80 /tmp/penpen80.txt

iptables -P INPUT ACCEPT
iptables -F INPUT

iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

for src in $DUMMY_SRC; do
  iptables -A INPUT -p tcp -s "$src" --dport 80 -j REJECT --reject-with tcp-reset
  iptables -A INPUT -p icmp -s "$src" --icmp-type echo-request \
    -j REJECT --reject-with icmp-port-unreachable
done

for src in $PILOT_SRC; do
  iptables -A INPUT -p icmp -s "$src" --icmp-type echo-request \
    -m time --timestart "$PILOT_START_UTC" --timestop "$PILOT_STOP_UTC" \
    --weekdays "$PILOT_DAYS" -j ACCEPT
  iptables -A INPUT -p tcp -s "$src" --dport 80 \
    -m time --timestart "$PILOT_START_UTC" --timestop "$PILOT_STOP_UTC" \
    --weekdays "$PILOT_DAYS" -j ACCEPT
  iptables -A INPUT -p icmp -s "$src" --icmp-type echo-request \
    -j REJECT --reject-with icmp-port-unreachable
  iptables -A INPUT -p tcp -s "$src" --dport 80 -j REJECT --reject-with tcp-reset
done

for src in $STAF_SRC; do
  iptables -A INPUT -p icmp -s "$src" --icmp-type echo-request \
    -m time --timestart "$STAF_START_UTC" --timestop "$STAF_STOP_UTC" -j ACCEPT
  iptables -A INPUT -p tcp -s "$src" --dport 80 \
    -m time --timestart "$STAF_START_UTC" --timestop "$STAF_STOP_UTC" -j ACCEPT
  iptables -A INPUT -p icmp -s "$src" --icmp-type echo-request \
    -j REJECT --reject-with icmp-port-unreachable
  iptables -A INPUT -p tcp -s "$src" --dport 80 -j REJECT --reject-with tcp-reset
done

iptables -A INPUT -p icmp --icmp-type echo-request -j ACCEPT
iptables -A INPUT -p tcp --dport 80 -j ACCEPT

echo "Pen-Pen schedule aktif."
echo "PILOT  WIB $PILOT_START-$PILOT_STOP ($PILOT_DAYS) -> UTC $PILOT_START_UTC-$PILOT_STOP_UTC"
echo "STAF   WIB $STAF_START-$STAF_STOP -> UTC $STAF_START_UTC-$STAF_STOP_UTC"
echo "Jam UTC node sekarang: $(date -u +%H:%M:%S)"
