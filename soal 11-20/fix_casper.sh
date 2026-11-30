#!/bin/bash
set -u

DIR="$(cd -- "$(dirname -- "$0")" && pwd)"

if [ -f "$DIR/casper_hantu.sh" ]; then
  bash "$DIR/casper_hantu.sh"
elif [ -f /root/casper_hantu.sh ]; then
  bash /root/casper_hantu.sh
else
  echo "ERROR: casper_hantu.sh tidak ditemukan. Salin dua script ini ke /root." >&2
  exit 1
fi

echo "Perbaikan soal 12 selesai."
echo "Cek: iptables -S | head; iptables -L INPUT -n -v --line-numbers"
echo "Cek: echo kirim | nc -w 3 192.242.4.66 5000  (dari Unit-00)"
echo "Cek: apt-get update  (dari Casper)"
