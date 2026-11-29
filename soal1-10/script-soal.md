# Script config router

| Templet 16 router (\<nama ruter\>.sh) |
| :---- |
| `#!/bin/bash sysctl -w net.ipv4.ip_forward=1 set_if() { ip addr replace "$2" dev "$1" && ip link set "$1" up; }  set_if ethX …..(tambahkan sesuai di tabel soal1) ip route replace default via 192.242.x.x ip route replace 192.242.x.x … (tabel soal3) #soal4 echo "nameserver 8.8.8.8" > /etc/resolv.conf echo "nameserver 1.1.1.1" >> /etc/resolv.conf` |

| gendou.sh |
| :---- |
``` sh
#!/bin/bash
sysctl -w net.ipv4.ip_forward=1
set_if() { ip addr replace "$2" dev "$1" && ip link set "$1" up; } 
ip link set eth0 up
dhclient -v eth0                 # alamat dari NAT1
set_if eth1 192.242.4.105/30
set_if eth2 192.242.4.145/30
set_if eth3 192.242.4.157/30
set_if eth4 192.242.4.149/30
set_if eth5 192.242.4.169/30
set_if eth6 192.242.4.165/30
set_if eth7 192.242.4.113/30
set_if eth8 192.242.4.117/30

#soal3
for n in 192.242.3.192/27 192.242.4.64/29 192.242.4.80/29 192.242.4.124/30 192.242.4.152/30; do
  ip route replace $n via 192.242.4.146; done      # via Fuyutsuki
for n in 192.242.4.56/29 192.242.4.88/29 192.242.4.160/30; do
  ip route replace $n via 192.242.4.158; done      # via Shigeru
ip route replace 192.242.4.72/29  via 192.242.4.150   # via Misato
ip route replace 192.242.4.100/30 via 192.242.4.170   # via Kaji
for n in 192.242.3.128/26 192.242.4.48/29 192.242.4.96/30 192.242.4.120/30 192.242.4.140/30; do
  ip route replace $n via 192.242.4.166; done      # via Asuka
for n in 192.242.2.0/24 192.242.3.224/27 192.242.4.128/30; do
  ip route replace $n via 192.242.4.114; done      # via Hikari
for n in 192.242.0.0/23 192.242.3.0/25 192.242.4.0/27 192.242.4.32/28 192.242.4.108/30 192.242.4.132/30 192.242.4.136/30; do
  ip route replace $n via 192.242.4.118; done      # via Yui

#soal4
iptables -t nat -C POSTROUTING -s 192.242.0.0/21 -o eth0 -j MASQUERADE 2>/dev/null || iptables -t nat -A POSTROUTING -s 192.242.0.0/21 -o eth0 -j MASQUERADE
```

# Tabel soal1

| Router | `interface` |
| :---- | :---- |
| Yui | `set_if eth0 192.242.4.118/30   # uplink Gendou set_if eth1 192.242.4.133/30   # ke Shinji set_if eth2 192.242.4.109/30   # ke Rei set_if eth3 192.242.4.137/30   # ke Mari set_if eth4 192.242.3.1/25     # Switch-Hangar` |
| Rei | `set_if eth0 192.242.4.110/30   # uplink Yui set_if eth1 192.242.0.1/23     # Switch-Quarters` |
| Shinji | `set_if eth0 192.242.4.134/30   # uplink Yui set_if eth1 192.242.1.1/27     # Switch-Garden` |
| Mari | `set_if eth0 192.242.4.138/30   # uplink Yui set_if eth1 192.242.4.33/28    # Switch-Dock` |
| Hikari | `set_if eth0 192.242.4.114/30   # uplink Gendou set_if eth1 192.242.4.129/30   # ke Kaworu set_if eth2 192.242.2.1/24     # Switch-Comm` |
| Kaworu | `set_if eth0 192.242.4.130/30   # uplink Hikari set_if eth1 192.242.3.225/27   # Switch-Relay` |
| Asuka | `set_if eth0 192.242.4.166/30   # uplink Gendou set_if eth1 192.242.4.121/30   # ke Kensuke set_if eth2 192.242.4.141/30   # ke Ritsuko set_if eth3 192.242.4.97/30    # Switch-Archive` |
| Kensuke | `set_if eth0 192.242.4.122/30   # uplink Asuka set_if eth1 192.242.3.129/26   # Switch-Bunker` |
| Ritsuko | `set_if eth0 192.242.4.142/30   # uplink Asuka set_if eth1 192.242.4.49/29    # Switch-Lab` |
| Kaji | `set_if eth0 192.242.4.170/30   # uplink Gendou set_if eth1 192.242.4.101/30   # Switch-Intel` |
| Misato | `set_if eth0 192.242.4.150/30   # uplink Gendou set_if eth1 192.242.4.73/29    # Switch-Cage` |
| Shigeru | `set_if eth0 192.242.4.158/30   # uplink Gendou set_if eth1 192.242.4.161/30   # ke Makoto set_if eth2 192.242.4.89/29    # Switch-Monolith` |
| Makoto | `set_if eth0 192.242.4.162/30   # uplink Shigeru set_if eth1 192.242.4.57/29    # Switch-Radar` |
| Fuyutsuki | `set_if eth0 192.242.4.146/30   # uplink Gendou set_if eth1 192.242.4.153/30   # ke Toji set_if eth2 192.242.4.125/30   # ke Maya set_if eth3 192.242.4.65/29    # Switch-Terminal` |
| Toji | `set_if eth0 192.242.4.154/30   # uplink Fuyutsuki set_if eth1 192.242.4.81/29    # Switch-Dogma` |
| Maya | `set_if eth0 192.242.4.126/30   # uplink Fuyutsuki set_if eth1 192.242.3.193/27   # Switch-Medic` |

# Tabel soal3

| Router |  |
| :---- | :---- |
| Yui | `ip route replace default via 192.242.4.117 ip route replace 192.242.0.0/23  via 192.242.4.110   # Quarters (Rei) ip route replace 192.242.4.0/27  via 192.242.4.134   # Garden (Shinji) ip route replace 192.242.4.32/28 via 192.242.4.138   # Dock (Mari)` |
| Rei | `ip route replace default via 192.242.4.109` |
| Shinji | `ip route replace default via 192.242.4.133` |
| Mari | `ip route replace default via 192.242.4.137` |
| Hikari | `ip route replace default via 192.242.4.113 ip route replace 192.242.3.224/27 via 192.242.4.130  # Relay (Kaworu)` |
| Kaworu | `ip route replace default via 192.242.4.129` |
| Asuka | `ip route replace default via 192.242.4.165 ip route replace 192.242.3.128/26 via 192.242.4.122  # Sachiel (Kensuke) ip route replace 192.242.4.48/29  via 192.242.4.142  # Lab (Ritsuko)` |
| Kensuke | `ip route replace default via 192.242.4.121` |
| Ritsuko | `ip route replace default via 192.242.4.141` |
| Kaji | `ip route replace default via 192.242.4.169` |
| Misato | `ip route replace default via 192.242.4.149` |
| Shigeru | `ip route replace default via 192.242.4.157 ip route replace 192.242.4.56/29 via 192.242.4.162   # Radar (Makoto)` |
| Makoto | `ip route replace default via 192.242.4.161` |
| Fuyutsuki | `ip route replace default via 192.242.4.145 ip route replace 192.242.4.80/29  via 192.242.4.154  # Dogma (Toji) ip route replace 192.242.3.192/27 via 192.242.4.126  # Medic (Maya)` |
| Toji | `ip route replace default via 192.242.4.153` |
| Maya | `ip route replace default via 192.242.4.125` |

# Membuat script untuk mengecek ping

| [cek.sh](http://cek.sh) di tiap router |
| :---- |
| `cat > /root/cek.sh <<'EOF' #!/bin/bash for ip in "$@"; do   if ping -c2 -W1 "$ip" >/dev/null 2>&1; then echo "$ip OK"; else echo "$ip GAGAL"; fi  done EOF chmod +x /root/cek.sh` |

# Soal 5
| [fw.sh](http://fw.sh) (script firewall di gendou soal5) |
| :---- |
```sh
#!/bin/bash iptables -P INPUT ACCEPT iptables -P FORWARD ACCEPT iptables -F iptables -X iptables -A INPUT -i lo -j ACCEPT iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT iptables -A INPUT -s 192.242.0.0/21 -j ACCEPT iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT iptables -A FORWARD -s 192.242.0.0/21 -o eth0 -j ACCEPT iptables -A FORWARD -s 192.242.0.0/21 -d 192.242.0.0/21 -j ACCEPT iptables -P INPUT DROP iptables -P FORWARD DROP
```

# Soal 6

`cat > /root/tokyo3core.sh <<'EOF'`  
`ip addr flush dev eth0`  
`ip addr add 192.242.4.106/30 dev eth0`   
`ip link set eth0 up`  
`ip route replace default via 192.242.4.105`  
`echo "nameserver 8.8.8.8" > /etc/resolv.conf`  
`echo "nameserver 1.1.1.1" >> /etc/resolv.conf`  
`EOF`

`cat > /etc/network/interfaces <<'EOF'`  
`auto eth0`  
`iface eth0 inet static`  
    `address 192.242.4.106`  
    `netmask 255.255.255.252`  
    `gateway 192.242.4.105`  
    `post-up echo "nameserver 8.8.8.8" > /etc/resolv.conf`  
    `post-up echo "nameserver 1.1.1.1" >> /etc/resolv.conf`  
`EOF`

# Soal 7

## Magi-Casper
`cat > /root/magicasper-nc.sh <<'EOF'`  
`dpkg -s netcat-traditional >/dev/null 2>&1 || (apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional)`  
`update-alternatives --set nc /bin/nc.traditional`  
`pkill -f "nc -l -p" 2>/dev/null`  
`nohup sh -c 'while true; do nc -l -p 5000 >> /root/nc5000.log; done' >/dev/null 2>&1 &`  
`EOF`  
`bash /root/magicasper-nc.sh`

## Magi-Balthasar
`cat > /root/magibalthasar-nc.sh <<'EOF'`  
`dpkg -s netcat-traditional >/dev/null 2>&1 || (apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional)`  
`update-alternatives --set nc /bin/nc.traditional`  
`pkill -f "nc -l -p" 2>/dev/null`  
`nohup sh -c 'while true; do nc -l -p 5000 >> /root/nc5000.log; done' >/dev/null 2>&1 &`  
`nohup sh -c 'while true; do nc -l -p 5001 >> /root/nc5001.log; done' >/dev/null 2>&1 &`  
`EOF`  
`bash /root/magibalthasar-nc.sh`

## Magi-Melchior
`cat > /root/magimelchior-nc.sh <<'EOF'`  
`dpkg -s netcat-traditional >/dev/null 2>&1 || (apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y iptables netcat-traditional)`  
`update-alternatives --set nc /bin/nc.traditional`  
`pkill -f "nc -l -p" 2>/dev/null`  
`nohup sh -c 'while true; do nc -l -p 5000 >> /root/nc5000.log; done' >/dev/null 2>&1 &`  
`EOF`  
`bash /root/magimelchior-nc.sh`

# Soal 8

## Pen-Pen
`cat > /root/penpen-nc.sh <<'EOF'`  
`export DEBIAN_FRONTEND=noninteractive`  
`dpkg -s netcat-traditional >/dev/null 2>&1 || { apt-get update; apt-get install -y iptables netcat-traditional procps; }`  
`pkill -f 'nc.traditional -l' 2>/dev/null`  
`nohup sh -c 'while true; do echo "Welcome to $(hostname)" | /bin/nc.traditional -l -p 80 -q 1 || sleep 1; done' >/dev/null 2>&1 &`  
`EOF`  
`bash /root/penpen-nc.sh`

## Tokyo3
`cat > /root/tokyo3-nc.sh <<'EOF'`  
`export DEBIAN_FRONTEND=noninteractive`  
`dpkg -s netcat-traditional >/dev/null 2>&1 || { apt-get update; apt-get install -y iptables netcat-traditional procps; }`  
`pkill -f 'nc.traditional -l' 2>/dev/null`  
`nohup sh -c 'while true; do echo "Welcome to $(hostname)" | /bin/nc.traditional -l -p 80 -q 1 || sleep 1; done' >/dev/null 2>&1 &`  
`nohup sh -c 'while true; do echo "syifa imutz" | /bin/nc.traditional -l -p 8080 -q 1 || sleep 1; done' >/dev/null 2>&1 &`  
`EOF`  
`bash /root/tokyo3-nc.sh`

# Soal 9

`cat > /root/snap.sh <<'EOF'`  
`echo "== addr"; ip -br a`  
`echo "== link"; ip -br link`  
`echo "== route"; ip route show table all`  
`echo "== rule"; ip rule`  
`echo "== neigh"; ip neigh`  
`echo "== sysctl"; sysctl net.ipv4.ip_forward net.ipv4.conf.all.rp_filter net.ipv4.conf.default.rp_filter net.ipv4.conf.eth0.rp_filter net.ipv4.conf.eth2.rp_filter net.ipv4.conf.all.arp_ignore net.ipv4.icmp_echo_ignore_all`  
`echo "== filter"; iptables -S`  
`echo "== nat"; iptables -t nat -S`  
`echo "== mangle"; iptables -t mangle -S`  
`echo "== raw"; iptables -t raw -S`  
`echo "== tc"; tc qdisc show`  
`EOF`  
`bash /root/snap.sh > /root/sehat.txt 2>&1`