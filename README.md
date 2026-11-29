# Jarkom-Modul-5-2026-K-62

| Nama | NRP |
|---|---|
| Daffa Ulhaq Fadhlurrahman | 5027251033 |
| Michiko Artika Satriyo | 5027251105|

Blok IP kelompok: `192.242.0.0/21`

## Soal1

> Markas tanpa peta: tengah malam alarm meraung, dan Ritsuko terdiam. Markas sebesar ini dibangun tanpa peta alamat. Gendo anti pemborosan, jadi tiap subnet memakai prefix terkecil yang muat. Bagi prefix IP kelompokmu dengan VLSM untuk 17 LAN dan 16 link antar-router, urut dari kebutuhan terbesar. Tunjukkan tabel berisi network, prefix, gateway, broadcast, IP terpakai, dan sisa. Tunjukkan juga gambar pohon IP, dengan subnet jalur Dummy-Plug ke Armisael dilingkari. Di laporan, jelaskan hitungan satu subnet.

### Asumsi dan Interpretasi

1. **Blok kelompok** adalah `192.242.0.0/21`. Total kebutuhan sebesar 1.196 alamat, `/21` (2.048 alamat) adalah blok terkecil yang cukup.
2. **Gateway menggunakan satu alamat usable.** Glosarium soal menyebut gateway adalah IP usable pertama subnet, sehingga satu alamat dari tiap LAN terpakai oleh gateway. Kebutuhan alamat usable sebuah LAN adalah `host + 1`.
3. **Kebutuhan** tiap LAN dihitung `Butuh = host + 1 (gateway) + 2 (network dan broadcast)`, lalu dibulatkan ke pangkat dua terdekat. Untuk link, `Butuh = 2 + 2 = 4` karena hanya dua interface router yang memakai alamat dan tidak ada gateway.
4. **"Urut dari kebutuhan terbesar"** dibaca sebagai nilai `Butuh` sebelum pembulatan. Subnet dengan `Butuh` yang sama baru memakai tie-break soal (LAN sebelum link, lalu urutan tabel).
5. Kolom **Host** untuk link bernilai 2 (dua interface router), dan kolom **Usage** untuk link bernilai 2.
6. **Konvensi IP link** (dipakai pada Soal 2): router induk memakai IP usable pertama dan router anak memakai IP usable kedua. Subnet link diberi nama sesuai router anaknya.

### Pembagian

1. Hitung `Butuh` setiap subnet, lalu bulatkan ke pangkat dua terdekat untuk mendapat ukuran blok dan prefix.
2. Urutkan subnet dari `Butuh` terbesar ke terkecil, dengan tie-break LAN dahulu, lalu urutan tabel soal.
3. Mulai dari alamat dasar `192.242.0.0`, alokasikan blok secara berurutan. Karena diurutkan dari blok terbesar, setiap blok otomatis sejajar (alamat awalnya kelipatan ukuran blok).
4. Untuk tiap subnet catat:
   - **Network ID** = alamat awal blok,
   - **Gateway** = Network ID + 1 (hanya LAN),
   - **Broadcast** = alamat awal + ukuran blok - 1,
   - **Range usable** = Network ID + 1 sampai Broadcast - 1,
   - **Usage** = host + 1 untuk LAN, atau 2 untuk link,
   - **Unused** = jumlah usable - Usage.
5. Gambar hasil alokasi sebagai pohon pembelahan blok.

Tabel yang sama tersedia di [Tabel VLSM](soal1-10/PKDJK-VLSM.xlsx).

#### Subnet LAN (17)

| Subnet | Host | Prefix | Network ID | Gateway | Broadcast | Range | Usage | Unused |
|---|---|---|---|---|---|---|---|---|
| Quarters | 500 | /23 | 192.242.0.0 | 192.242.0.1 | 192.242.1.255 | 192.242.0.1 - 192.242.1.254 | 501 | 9 |
| Comm-Net | 200 | /24 | 192.242.2.0 | 192.242.2.1 | 192.242.2.255 | 192.242.2.1 - 192.242.2.254 | 201 | 53 |
| Hangar-Crew | 100 | /25 | 192.242.3.0 | 192.242.3.1 | 192.242.3.127 | 192.242.3.1 - 192.242.3.126 | 101 | 25 |
| Sachiel | 55 | /26 | 192.242.3.128 | 192.242.3.129 | 192.242.3.191 | 192.242.3.129 - 192.242.3.190 | 56 | 6 |
| Medic | 26 | /27 | 192.242.3.192 | 192.242.3.193 | 192.242.3.223 | 192.242.3.193 - 192.242.3.222 | 27 | 3 |
| Relay-Node | 25 | /27 | 192.242.3.224 | 192.242.3.225 | 192.242.3.255 | 192.242.3.225 - 192.242.3.254 | 26 | 4 |
| Garden-Staff | 14 | /27 | 192.242.4.0 | 192.242.4.1 | 192.242.4.31 | 192.242.4.1 - 192.242.4.30 | 15 | 15 |
| Dock-Crew | 12 | /28 | 192.242.4.32 | 192.242.4.33 | 192.242.4.47 | 192.242.4.33 - 192.242.4.46 | 13 | 1 |
| Lab | 5 | /29 | 192.242.4.48 | 192.242.4.49 | 192.242.4.55 | 192.242.4.49 - 192.242.4.54 | 6 | 0 |
| Radar | 4 | /29 | 192.242.4.56 | 192.242.4.57 | 192.242.4.63 | 192.242.4.57 - 192.242.4.62 | 5 | 1 |
| Terminal | 3 | /29 | 192.242.4.64 | 192.242.4.65 | 192.242.4.71 | 192.242.4.65 - 192.242.4.70 | 4 | 2 |
| Cage | 3 | /29 | 192.242.4.72 | 192.242.4.73 | 192.242.4.79 | 192.242.4.73 - 192.242.4.78 | 4 | 2 |
| Dogma | 2 | /29 | 192.242.4.80 | 192.242.4.81 | 192.242.4.87 | 192.242.4.81 - 192.242.4.86 | 3 | 3 |
| Monolith | 2 | /29 | 192.242.4.88 | 192.242.4.89 | 192.242.4.95 | 192.242.4.89 - 192.242.4.94 | 3 | 3 |
| Archive | 1 | /30 | 192.242.4.96 | 192.242.4.97 | 192.242.4.99 | 192.242.4.97 - 192.242.4.98 | 2 | 0 |
| Intel | 1 | /30 | 192.242.4.100 | 192.242.4.101 | 192.242.4.103 | 192.242.4.101 - 192.242.4.102 | 2 | 0 |
| Cmd | 1 | /30 | 192.242.4.104 | 192.242.4.105 | 192.242.4.107 | 192.242.4.105 - 192.242.4.106 | 2 | 0 |

#### Subnet link router-ke-router (16)

| Subnet | Host | Prefix | Network ID | Broadcast | Range |
|---|---|---|---|---|---|
| Link Rei | 2 | /30 | 192.242.4.108 | 192.242.4.111 | 192.242.4.109 - 192.242.4.110 |
| Link Hikari | 2 | /30 | 192.242.4.112 | 192.242.4.115 | 192.242.4.113 - 192.242.4.114 | 
| Link Yui | 2 | /30 | 192.242.4.116 | 192.242.4.119 | 192.242.4.117 - 192.242.4.118 | 
| Link Kensuke | 2 | /30 | 192.242.4.120 | 192.242.4.123 | 192.242.4.121 - 192.242.4.122 |
| Link Maya | 2 | /30 | 192.242.4.124 | 192.242.4.127 | 192.242.4.125 - 192.242.4.126 | 
| Link Kaworu | 2 | /30 | 192.242.4.128 | 192.242.4.131 | 192.242.4.129 - 192.242.4.130 | 
| Link Shinji | 2 | /30 | 192.242.4.132 | 192.242.4.135 | 192.242.4.133 - 192.242.4.134 | 
| Link Mari | 2 | /30 | 192.242.4.136 | 192.242.4.139 | 192.242.4.137 - 192.242.4.138 | 
| Link Ritsuko | 2 | /30 | 192.242.4.140 | 192.242.4.143 | 192.242.4.141 - 192.242.4.142 | 
| Link Fuyutsuki | 2 | /30 | 192.242.4.144 | 192.242.4.147 | 192.242.4.145 - 192.242.4.146 | 
| Link Misato | 2 | /30 | 192.242.4.148 | 192.242.4.151 | 192.242.4.149 - 192.242.4.150 | 
| Link Toji | 2 | /30 | 192.242.4.152 | 192.242.4.155 | 192.242.4.153 - 192.242.4.154 | 
| Link Shigeru | 2 | /30 | 192.242.4.156 | 192.242.4.159 | 192.242.4.157 - 192.242.4.158 | 
| Link Makoto | 2 | /30 | 192.242.4.160 | 192.242.4.163 | 192.242.4.161 - 192.242.4.162 | 
| Link Asuka | 2 | /30 | 192.242.4.164 |192.242.4.167 | 192.242.4.165 - 192.242.4.166 |
| Link Kaji | 2 | /30 | 192.242.4.168 | 192.242.4.171 | 192.242.4.169 - 192.242.4.170 | 

### Pohon IP

Pohon dibuat dengan membelah blok `/21` menjadi dua anak berukuran sama secara berulang sampai setiap subnet menempati satu blok yang pas.

```text
192.242.0.0/21
├─ 0.0/22
│  ├─ 0.0/23   Quarters
│  └─ 2.0/23
│     ├─ 2.0/24   Comm-Net
│     └─ 3.0/24
│        ├─ 3.0/25   Hangar-Crew
│        └─ 3.128/25
│           ├─ 3.128/26   Sachiel
│           └─ 3.192/26
│              ├─ 3.192/27   Medic
│              └─ 3.224/27   Relay-Node
└─ 4.0/22
   ├─ 4.0/23
   │  └─ 4.0/24
   │     ├─ 4.0/25
   │     │  ├─ 4.0/26
   │     │  │  ├─ 4.0/27   Garden-Staff
   │     │  │  └─ 4.32/27
   │     │  │     ├─ 4.32/28   Dock-Crew
   │     │  │     └─ 4.48/28
   │     │  │        ├─ 4.48/29   Lab
   │     │  │        └─ 4.56/29   Radar
   │     │  └─ 4.64/26
   │     │     ├─ 4.64/27
   │     │     │  ├─ 4.64/28
   │     │     │  │  ├─ 4.64/29   Terminal
   │     │     │  │  └─ 4.72/29   Cage
   │     │     │  └─ 4.80/28
   │     │     │     ├─ 4.80/29   Dogma
   │     │     │     └─ 4.88/29   Monolith
   │     │     └─ 4.96/27
   │     │        ├─ 4.96/28:  Archive 4.96/30, Intel 4.100/30,
   │     │        │            Cmd 4.104/30, link Rei 4.108/30
   │     │        └─ 4.112/28: link Hikari 4.112, Yui 4.116,
   │     │                     Kensuke 4.120, Maya 4.124 (/30)
   │     └─ 4.128/25
   │        ├─ 4.128/27: link Kaworu 4.128, Shinji 4.132, Mari 4.136,
   │        │            Ritsuko 4.140, Fuyutsuki 4.144, Misato 4.148,
   │        │            Toji 4.152, Shigeru 4.156 (/30)
   │        └─ 4.160/27: link Makoto 4.160, Asuka 4.164, Kaji 4.168 (/30)
   │                     + sisa bebas 4.172 sampai 4.191
   └─ sisa bebas: 4.192/26, 5.0/24, 6.0/23
```

### Subnet pada jalur Dummy-Plug ke Armisael

![pohon](soal1-10/pohon_vlsm.png)

Jalur paket: Dummy-Plug → Switch-Lab → Ritsuko → Asuka → Gendou → Shigeru → Switch-Monolith → Armisael.

| Segmen jalur | Subnet |
|---|---|
| Dummy-Plug ke Ritsuko | LAN Lab `192.242.4.48/29` |
| Ritsuko ke Asuka | Link Ritsuko `192.242.4.140/30` |
| Asuka ke Gendou | Link Asuka `192.242.4.164/30` |
| Gendou ke Shigeru | Link Shigeru `192.242.4.156/30` |
| Shigeru ke Armisael | LAN Monolith `192.242.4.88/29` |

### Contoh Hitungan Satu Subnet

Contoh: **Dock-Crew** (12 host, gateway Mari).

1. **Kebutuhan usable:** 12 host + 1 gateway = 13 alamat.
2. **Kebutuhan total:** 13 + 2 (network dan broadcast) = 15 alamat, sehingga `Butuh` = 15.
3. **Pembulatan:** pangkat dua terkecil yang ≥ 15 adalah 16 = 2⁴. Ada 4 bit host, jadi prefix = 32 - 4 = **/28**, netmask `255.255.255.240`.
4. **Alamat awal:** blok sebelumnya (Garden-Staff `/27`) berakhir di `192.242.4.31`, sehingga Dock-Crew mulai di `192.242.4.32`. Alamat ini kelipatan 16, jadi sejajar untuk `/28`.
5. **Network ID:** `192.242.4.32`.
6. **Gateway:** Network ID + 1 = `192.242.4.33` (IP usable pertama, sesuai glosarium).
7. **Broadcast:** alamat awal + ukuran blok - 1 = 32 + 16 - 1 = 47, yaitu `192.242.4.47`.
8. **Range usable:** `192.242.4.33` sampai `192.242.4.46` (14 alamat).
9. **Usage:** 13 alamat (12 host + 1 gateway).
10. **Unused:** 14 - 13 = **1**.

## Soal 2

> Geofront gelap gulita: kabel sudah ditarik, tapi saat Misato menekan tombol daya, Geofront tetap gelap. Tidak ada alamat dan tidak ada rute. Pasang semua node di GNS3 sesuai topologi. Beri IP ke tiap interface router sesuai soal 1, lalu aktifkan IP forwarding di semua router. Hanya Gendo yang terhubung ke NAT1 dan mendapat alamat lewat DHCP. Router lain baru bisa memasang paket setelah soal 4, karena internet baru ada saat itu. Tunjukkan ip -br di tiap router dan ping dua ujung tiap link router ke router.

### Tabel Interface dan IP Tiap Router
 
| Router | Interface | IP/Prefix | Tersambung ke |
|---|---|---|---|
| **Gendou** | eth0 | DHCP | NAT1 |
| | eth1 | 192.242.4.105/30 | Switch-Cmd (LAN Cmd) |
| | eth2 | 192.242.4.145/30 | Fuyutsuki |
| | eth3 | 192.242.4.157/30 | Shigeru |
| | eth4 | 192.242.4.149/30 | Misato |
| | eth5 | 192.242.4.169/30 | Kaji |
| | eth6 | 192.242.4.165/30 | Asuka |
| | eth7 | 192.242.4.113/30 | Hikari |
| | eth8 | 192.242.4.117/30 | Yui |
| **Yui** | eth0 | 192.242.4.118/30 | Gendou (uplink) |
| | eth1 | 192.242.4.133/30 | Shinji |
| | eth2 | 192.242.4.109/30 | Rei |
| | eth3 | 192.242.4.137/30 | Mari |
| | eth4 | 192.242.3.1/25 | Switch-Hangar |
| **Rei** | eth0 | 192.242.4.110/30 | Yui (uplink) |
| | eth1 | 192.242.0.1/23 | Switch-Quarters |
| **Shinji** | eth0 | 192.242.4.134/30 | Yui (uplink) |
| | eth1 | 192.242.4.1/27 | Switch-Garden |
| **Mari** | eth0 | 192.242.4.138/30 | Yui (uplink) |
| | eth1 | 192.242.4.33/28 | Switch-Dock |
| **Hikari** | eth0 | 192.242.4.114/30 | Gendou (uplink) |
| | eth1 | 192.242.4.129/30 | Kaworu |
| | eth2 | 192.242.2.1/24 | Switch-Comm |
| **Kaworu** | eth0 | 192.242.4.130/30 | Hikari (uplink) |
| | eth1 | 192.242.3.225/27 | Switch-Relay |
| **Asuka** | eth0 | 192.242.4.166/30 | Gendou (uplink) |
| | eth1 | 192.242.4.121/30 | Kensuke |
| | eth2 | 192.242.4.141/30 | Ritsuko |
| | eth3 | 192.242.4.97/30 | Switch-Archive |
| **Kensuke** | eth0 | 192.242.4.122/30 | Asuka (uplink) |
| | eth1 | 192.242.3.129/26 | Switch-Bunker |
| **Ritsuko** | eth0 | 192.242.4.142/30 | Asuka (uplink) |
| | eth1 | 192.242.4.49/29 | Switch-Lab |
| **Kaji** | eth0 | 192.242.4.170/30 | Gendou (uplink) |
| | eth1 | 192.242.4.101/30 | Switch-Intel |
| **Misato** | eth0 | 192.242.4.150/30 | Gendou (uplink) |
| | eth1 | 192.242.4.73/29 | Switch-Cage |
| **Shigeru** | eth0 | 192.242.4.158/30 | Gendou (uplink) |
| | eth1 | 192.242.4.161/30 | Makoto |
| | eth2 | 192.242.4.89/29 | Switch-Monolith |
| **Makoto** | eth0 | 192.242.4.162/30 | Shigeru (uplink) |
| | eth1 | 192.242.4.57/29 | Switch-Radar |
| **Fuyutsuki** | eth0 | 192.242.4.146/30 | Gendou (uplink) |
| | eth1 | 192.242.4.153/30 | Toji |
| | eth2 | 192.242.4.125/30 | Maya |
| | eth3 | 192.242.4.65/29 | Switch-Terminal |
| **Toji** | eth0 | 192.242.4.154/30 | Fuyutsuki (uplink) |
| | eth1 | 192.242.4.81/29 | Switch-Dogma |
| **Maya** | eth0 | 192.242.4.126/30 | Fuyutsuki (uplink) |
| | eth1 | 192.242.3.193/27 | Switch-Medic |
 
### Konfigurasi
 
Script lengkap konfigurasi tiap nodes ada di [script konfigurasi](soal1-10/script-soal.md).
 
### Verifikasi
 
#### `ip -br a` di tiap router
 
Dijalankan di 17 router, hasilnya harus sesuai tabel `interface dan IP`, dengan status `UP`.
 
![soal2](soal1-10/2.a.ip-gendou.png)
 
### Ping dua ujung tiap link
 
Tiap router memakai `/root/cek.sh` yang memanggil `ping -c2 -W1` ke alamat tetangga langsungnya dan mencetak `OK` atau `GAGAL`. Karena tiap router menguji sisi tetangganya, setiap link teruji dari kedua ujung.
 
Contoh isi `cek.sh` (Yui), satu baris per target:
 
```bash
ping -c2 -W1 192.242.4.117 >/dev/null 2>&1 && echo 192.242.4.117 OK || echo 192.242.4.117 GAGAL
ping -c2 -W1 192.242.4.110 >/dev/null 2>&1 && echo 192.242.4.110 OK || echo 192.242.4.110 GAGAL
ping -c2 -W1 192.242.4.134 >/dev/null 2>&1 && echo 192.242.4.134 OK || echo 192.242.4.134 GAGAL
ping -c2 -W1 192.242.4.138 >/dev/null 2>&1 && echo 192.242.4.138 OK || echo 192.242.4.138 GAGAL
```
 
Target tiap router:
 
| Router | Alamat yang diping |
|---|---|
| Gendou | 192.242.4.146, 192.242.4.158, 192.242.4.150, 192.242.4.170, 192.242.4.166, 192.242.4.114, 192.242.4.118 |
| Yui | 192.242.4.117, 192.242.4.110, 192.242.4.134, 192.242.4.138 |
| Hikari | 192.242.4.113, 192.242.4.130 |
| Asuka | 192.242.4.165, 192.242.4.122, 192.242.4.142 |
| Shigeru | 192.242.4.157, 192.242.4.162 |
| Fuyutsuki | 192.242.4.145, 192.242.4.154, 192.242.4.126 |
| Rei | 192.242.4.109 |
| Shinji | 192.242.4.133 |
| Mari | 192.242.4.137 |
| Kaworu | 192.242.4.129 |
| Kensuke | 192.242.4.121 |
| Ritsuko | 192.242.4.141 |
| Makoto | 192.242.4.161 |
| Toji | 192.242.4.153 |
| Maya | 192.242.4.125 |
| Misato | 192.242.4.149 |
| Kaji | 192.242.4.169 |
 
![soal2](soal1-10/2.b.ping-gendou.png)
![soal2](soal1-10/2.b.ping-kaworu.png)
![soal2](soal1-10/2.b.ping-yui.png)
 
---
 
## Soal 3

> Pulau-pulau yang terpisah: lampu mulai menyala, tapi tiap segmen masih seperti pulau terpisah. Fuyutsuki mengingatkan: bangun jalur dari Gendo ke bawah, cabang demi cabang. Hubungkan semua subnet dengan routing statis dan jumlah rute sesedikit mungkin. Router selain Gendo cukup punya satu default route ke atas dan rute untuk subnet di bawahnya. Gendo memakai default route ke NAT1. Subnet satu cabang yang bisa digabung tepat menjadi satu CIDR harus diringkas. Untuk soal 3 sampai 5, beri IP dan gateway sementara pada node uji. IP permanen dibuat di soal 6. Buktikan Armisael bisa ping ke Lilith, Sachiel, dan Comm-Net.
 
### Gendou (25 rute statis, ditambah default route dari DHCP)
 
| Next hop | Subnet tujuan |
|---|---|
| Fuyutsuki `192.242.4.146` | `192.242.3.192/27` (Medic), `192.242.4.64/29` (Terminal), `192.242.4.80/29` (Dogma), `192.242.4.124/30` (Link Maya), `192.242.4.152/30` (Link Toji) |
| Shigeru `192.242.4.158` | `192.242.4.56/29` (Radar), `192.242.4.88/29` (Monolith), `192.242.4.160/30` (Link Makoto) |
| Misato `192.242.4.150` | `192.242.4.72/29` (Cage) |
| Kaji `192.242.4.170` | `192.242.4.100/30` (Intel) |
| Asuka `192.242.4.166` | `192.242.3.128/26` (Sachiel), `192.242.4.48/29` (Lab), `192.242.4.96/30` (Archive), `192.242.4.120/30` (Link Kensuke), `192.242.4.140/30` (Link Ritsuko) |
| Hikari `192.242.4.114` | `192.242.2.0/24` (Comm-Net), `192.242.3.224/27` (Relay), `192.242.4.128/30` (Link Kaworu) |
| Yui `192.242.4.118` | `192.242.0.0/23` (Quarters), `192.242.3.0/25` (Hangar), `192.242.4.0/27` (Garden), `192.242.4.32/28` (Dock), `192.242.4.108/30` (Link Rei), `192.242.4.132/30` (Link Shinji), `192.242.4.136/30` (Link Mari) |
 
### Router dengan anak
 
| Router | Default route | Rute subnet di bawahnya |
|---|---|---|
| Yui | via `192.242.4.117` | `192.242.0.0/23` via `192.242.4.110` (Rei), `192.242.4.0/27` via `192.242.4.134` (Shinji), `192.242.4.32/28` via `192.242.4.138` (Mari) |
| Hikari | via `192.242.4.113` | `192.242.3.224/27` via `192.242.4.130` (Kaworu) |
| Asuka | via `192.242.4.165` | `192.242.3.128/26` via `192.242.4.122` (Kensuke), `192.242.4.48/29` via `192.242.4.142` (Ritsuko) |
| Shigeru | via `192.242.4.157` | `192.242.4.56/29` via `192.242.4.162` (Makoto) |
| Fuyutsuki | via `192.242.4.145` | `192.242.4.80/29` via `192.242.4.154` (Toji), `192.242.3.192/27` via `192.242.4.126` (Maya) |
 
### Router ujung (hanya default route)
 
| Router | Default route via |
|---|---|
| Rei | 192.242.4.109 |
| Shinji | 192.242.4.133 |
| Mari | 192.242.4.137 |
| Kaworu | 192.242.4.129 |
| Kensuke | 192.242.4.121 |
| Ritsuko | 192.242.4.141 |
| Makoto | 192.242.4.161 |
| Toji | 192.242.4.153 |
| Maya | 192.242.4.125 |
| Misato | 192.242.4.149 |
| Kaji | 192.242.4.169 |
 
Rute-rute ini ditulis dengan `ip route replace` (versi lengkap tersedia di file [script konfigurasi](soal1-10/script-soal.md)) dan dimasukkan ke script konfigurasi masing-masing router (di bawah baris IP), supaya tetap ada setiap kali script dijalankan. Contoh:
 
```bash
# Yui
ip route replace default via 192.242.4.117
ip route replace 192.242.0.0/23  via 192.242.4.110   # Quarters (Rei)
ip route replace 192.242.4.0/27  via 192.242.4.134   # Garden (Shinji)
ip route replace 192.242.4.32/28 via 192.242.4.138   # Dock (Mari)
```
 
### Peringkasan Rute (Route Summarization)
 
Syarat dua subnet atau lebih dapat digabung tepat menjadi satu CIDR: (1) berurutan tanpa celah, (2) blok gabungannya sejajar pada kelipatan ukurannya, dan (3) total alamatnya persis pangkat dua. Dengan alokasi VLSM pada Soal 1, tidak ada kelompok subnet di bawah satu next hop yang memenuhi ketiganya.
 
### Node Uji Sementara
 
IP dan gateway sementara, dipakai hanya untuk bukti Soal 3:
 
| Node | IP sementara | Gateway |
|---|---|---|
| Armisael | 192.242.4.94/29 | 192.242.4.89 |
| Lilith | 192.242.4.86/29 | 192.242.4.81 |
| Sachiel | 192.242.3.190/26 | 192.242.3.129 |
| Comm-Net | 192.242.2.254/24 | 192.242.2.1 |
 
```bash
# contoh: Armisael
ip addr flush dev eth0
ip addr add 192.242.4.94/29 dev eth0
ip link set eth0 up
ip route replace default via 192.242.4.89
```
 
Verifikasi
 
```bash
# dari Armisael
ping -c3 192.242.4.86      # Lilith
ping -c3 192.242.3.190     # Sachiel
ping -c3 192.242.2.254     # Comm-Net
```
 
![soal3](soal1-10/3.br-route1.png)
![soal3](soal1-10/3.br-route2.png)
![soal3](soal1-10/3.br-route3.png)
![soal3](soal1-10/3.br-route4.png)

![soal3](soal1-10/3.ping-armisael.png)
 
---

## Soal 4

> Haus kabar dari dunia luar: Maya melapor bahwa semua sistem butuh update dari luar, padahal pintu keluarnya hanya Gendo. IP dari NAT1 juga bisa berganti kapan saja. Beri seluruh jaringan akses internet lewat Gendo. Konfigurasinya tidak boleh perlu diubah saat IP NAT1 berganti. Hanya traffic dari prefix internal yang keluar lewat NAT1 yang boleh diterjemahkan alamatnya, sedangkan traffic antar-LAN harus tetap membawa alamat asli pengirimnya. Node yang nanti memasang paket juga harus bisa me-resolve nama domain. Selesaikan sebelum node lain memasang paket. Buktikan ping 8.8.8.8 dan ping deb.debian.org dari Armisael dan Lilith berhasil, dan tunjukkan counter rule NAT.

### Pendekatan
 
**NAT.** Gendou memakai `MASQUERADE` pada chain `POSTROUTING` tabel `nat`:
 
```bash
iptables -t nat -C POSTROUTING -s 192.242.0.0/21 -o eth0 -j MASQUERADE 2>/dev/null || iptables -t nat -A POSTROUTING -s 192.242.0.0/21 -o eth0 -j MASQUERADE
```

**DNS.** Hanya Gendou yang mendapat DNS dari DHCP. Seluruh router (dan nanti host) diberi DNS lewat script konfigurasinya:
 
```bash
echo "nameserver 8.8.8.8" > /etc/resolv.conf
echo "nameserver 1.1.1.1" >> /etc/resolv.conf
```
 
Dua baris ini ditambahkan di akhir script tiap router (16 router selain Gendou).
 
### Verifikasi
 
```bash
# di Gendou
iptables -t nat -S
iptables -t nat -L POSTROUTING -n -v
 
# dari Armisael dan Lilith (IP sementara pada tahap ini)
ping -c3 8.8.8.8
ping -c3 deb.debian.org
```

![soal4](soal1-10/4.ping-armisael-lilith.png)

Sebelum dan sesudah
![soal4](soal1-10/4.nat-gendou.png)

---

## Soal 5

> Pintu depan dikunci rapat: Kaji memperingatkan Kaworu bahwa SEELE cukup mengetuk pintu depan. Gendo mengunci NAT1: boleh keluar, tidak boleh dimasuki. Di Gendo, ubah policy INPUT dan FORWARD menjadi DROP. Lalu izinkan empat hal: (a) balasan koneksi yang sudah ada, (b) traffic dari jaringan internal ke internet, (c) traffic antar-LAN, dan (d) traffic dari jaringan internal ke Gendo sendiri. Loopback dan DHCP dari NAT1 juga harus tetap jalan. Koneksi baru dari sisi NAT1 tidak boleh masuk. Soal 2 sampai 4 harus tetap jalan, dan semuanya ditulis di gendo.sh. Tunjukkan iptables -S di Gendo, dan buktikan ping 8.8.8.8 dari Armisael masih berhasil.
 
### Konfigurasi
 
script firewall untuk Gendou:
 
```bash
iptables -P INPUT ACCEPT
iptables -P FORWARD ACCEPT
iptables -F
iptables -X
 
iptables -A INPUT -i lo -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -s 192.242.0.0/21 -j ACCEPT
iptables -A INPUT -i eth0 -p udp --sport 67 --dport 68 -j ACCEPT
 
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -s 192.242.0.0/21 -o eth0 -j ACCEPT
iptables -A FORWARD -s 192.242.0.0/21 -d 192.242.0.0/21 -j ACCEPT
 
iptables -P INPUT DROP
iptables -P FORWARD DROP
```
 
### Verifikasi
 
```bash
# di Gendou
iptables -S
iptables -t nat -S
 
# dari Armisael (bukti wajib Soal 5)
ping -c3 8.8.8.8
ping -c3 deb.debian.org
ping -c3 192.242.4.86          # Lilith, antar-LAN
ping -c2 192.242.4.157         # internal ke Gendou (butir d)
 
# dari Gendou
ping -c2 8.8.8.8               # Gendou sendiri tetap bisa keluar
```
 

![soal5](soal1-10/5.iptables-gendou.png)

![soal5](soal1-10/5.ping-gugel-gendou.png)

![soal5](soal1-10/5.ping-gugel-armisael.png)

![soal5](soal1-10/5.ping-lan-armisael.png)
 
---

## Soal 6

> Alamat para pilot: jaringan sudah hidup, tapi para pilot dan staf tidak tahu alamat mereka sendiri. Unit-01 bahkan tidak tahu siapa gateway-nya. Beri IP statis dan gateway ke semua node non-router, sesuai aturan alamat di glosarium. Simpan agar bertahan setelah restart. Tunjukkan ip -br dan ping ke gateway di Unit-01.

### Tabel IP Node
 
Interface semua host adalah `eth0`.
 
| Node | IP | Prefix | Netmask | Gateway |
|---|---|---|---|---|
| Quarters | 192.242.0.2 | /23 | 255.255.254.0 | 192.242.0.1 |
| Comm-Net | 192.242.2.2 | /24 | 255.255.255.0 | 192.242.2.1 |
| Hangar-Crew | 192.242.3.2 | /25 | 255.255.255.128 | 192.242.3.1 |
| Sachiel | 192.242.3.130 | /26 | 255.255.255.192 | 192.242.3.129 |
| Medic-Bay | 192.242.3.194 | /27 | 255.255.255.224 | 192.242.3.193 |
| Pen-Pen | 192.242.3.195 | /27 | 255.255.255.224 | 192.242.3.193 |
| Relay-Node | 192.242.3.226 | /27 | 255.255.255.224 | 192.242.3.225 |
| Garden-Staff | 192.242.4.2 | /27 | 255.255.255.224 | 192.242.4.1 |
| Dock-Crew | 192.242.4.34 | /28 | 255.255.255.240 | 192.242.4.33 |
| Entry-Plug | 192.242.4.50 | /29 | 255.255.255.248 | 192.242.4.49 |
| Dummy-Plug | 192.242.4.51 | /29 | 255.255.255.248 | 192.242.4.49 |
| Radar-Array | 192.242.4.58 | /29 | 255.255.255.248 | 192.242.4.57 |
| Magi-Casper | 192.242.4.66 | /29 | 255.255.255.248 | 192.242.4.65 |
| Magi-Balthasar | 192.242.4.67 | /29 | 255.255.255.248 | 192.242.4.65 |
| Magi-Melchior | 192.242.4.68 | /29 | 255.255.255.248 | 192.242.4.65 |
| Unit-01 | 192.242.4.74 | /29 | 255.255.255.248 | 192.242.4.73 |
| Unit-02 | 192.242.4.75 | /29 | 255.255.255.248 | 192.242.4.73 |
| Unit-00 | 192.242.4.76 | /29 | 255.255.255.248 | 192.242.4.73 |
| Lilith | 192.242.4.82 | /29 | 255.255.255.248 | 192.242.4.81 |
| Adam | 192.242.4.83 | /29 | 255.255.255.248 | 192.242.4.81 |
| Zeruel | 192.242.4.90 | /29 | 255.255.255.248 | 192.242.4.89 |
| Armisael | 192.242.4.91 | /29 | 255.255.255.248 | 192.242.4.89 |
| Archive-Vault | 192.242.4.98 | /30 | 255.255.255.252 | 192.242.4.97 |
| Spy | 192.242.4.102 | /30 | 255.255.255.252 | 192.242.4.101 |
| Tokyo3-Core | 192.242.4.106 | /30 | 255.255.255.252 | 192.242.4.105 |
 
Setiap IP adalah IP usable pertama setelah gateway, lalu bertambah satu per node sesuai urutan. Seluruh alamat berada dalam range usable subnet masing-masing pada tabel Soal 1.
 
### Konfigurasi
 
Setiap node memakai dua file dengan fungsi berbeda. Versi lengkap ada di file [script konfigurasi](soal1-10/script-soal.md). Contoh untuk Unit-01:
 
**1. Script di `/root`**:
 
```bash
cat > /root/unit01.sh <<'EOF'
ip addr flush dev eth0
ip addr add 192.242.4.74/29 dev eth0
ip link set eth0 up
ip route replace default via 192.242.4.73
echo "nameserver 8.8.8.8" > /etc/resolv.conf
echo "nameserver 1.1.1.1" >> /etc/resolv.conf
EOF
```
 
**2. `/etc/network/interfaces`** (membuat IP muncul otomatis saat node dijalankan):
 
```bash
cat > /etc/network/interfaces <<'EOF'
auto eth0
iface eth0 inet static
    address 192.242.4.74
    netmask 255.255.255.248
    gateway 192.242.4.73
    post-up echo "nameserver 8.8.8.8" > /etc/resolv.conf
    post-up echo "nameserver 1.1.1.1" >> /etc/resolv.conf
EOF
```
 
### Verifikasi
 
#### Pembuktian pada Unit-01
 
```bash
ip -br a
ip route
ping -c3 192.242.4.73
```
![soal6](soal1-10/6.conf-unit01-before.png)
 
#### Pembuktian persistensi (setelah restart)
 
Node Unit-01 dihentikan (Stop) lalu dijalankan lagi (Start) di GNS3. Tanpa menjalankan script apa pun, hasilnya diperiksa:
 
```bash
ip -br a
ip route
cat /etc/resolv.conf
ls /root
```
 
![soal6](soal1-10/6.conf-unit01-after.png)
 
---

## Soal 7

> Membangunkan MAGI: Casper, Balthasar, dan Melchior di Switch-Terminal menunggu diaktifkan. Ritsuko ingin ketiganya melayani dulu, urusan keamanan dibahas nanti. Pasang iptables dan netcat-traditional lewat /root/<nama>.sh, lalu nyalakan listener sesuai port di glosarium. Dari Lilith, kirim pesan ke ketiganya dan ke port 5001 Balthasar. Tampilkan pesan yang diterima di tiap node.

### Konfigurasi
 
Pemasangan paket dilakukan hanya jika belum terpasang (`dpkg -s ... ||`), sehingga script aman dijalankan berulang. Paket `procps` ikut dipasang agar `pkill` tersedia.
 
**Magi-Casper** (`/root/casper-nc.sh`):
 
```bash
export DEBIAN_FRONTEND=noninteractive
dpkg -s netcat-traditional >/dev/null 2>&1 || { apt-get update; apt-get install -y iptables netcat-traditional procps; }
pkill -f 'nc.traditional -l' 2>/dev/null
nohup sh -c 'while true; do /bin/nc.traditional -l -p 5000 >> /root/nc5000.log 2>> /root/nc5000.err || sleep 1; done' >/dev/null 2>&1 &
```
 
**Magi-Balthasar** (`/root/balthasar-nc.sh`), dua port:
 
```bash
export DEBIAN_FRONTEND=noninteractive
dpkg -s netcat-traditional >/dev/null 2>&1 || { apt-get update; apt-get install -y iptables netcat-traditional procps; }
pkill -f 'nc.traditional -l' 2>/dev/null
nohup sh -c 'while true; do /bin/nc.traditional -l -p 5000 >> /root/nc5000.log 2>> /root/nc5000.err || sleep 1; done' >/dev/null 2>&1 &
nohup sh -c 'while true; do /bin/nc.traditional -l -p 5001 >> /root/nc5001.log 2>> /root/nc5001.err || sleep 1; done' >/dev/null 2>&1 &
```
 
**Magi-Melchior** (`/root/melchior-nc.sh`):
 
```bash
export DEBIAN_FRONTEND=noninteractive
dpkg -s netcat-traditional >/dev/null 2>&1 || { apt-get update; apt-get install -y iptables netcat-traditional procps; }
pkill -f 'nc.traditional -l' 2>/dev/null
nohup sh -c 'while true; do /bin/nc.traditional -l -p 5000 >> /root/nc5000.log 2>> /root/nc5000.err || sleep 1; done' >/dev/null 2>&1 &
```
 
Script dijalankan dengan `bash /root/<nama>-nc.sh`. Listener tidak otomatis hidup lagi setelah node di-restart, sehingga script perlu dijalankan ulang bila node dimulai ulang.
 
### Verifikasi
 
#### Listener aktif di tiap node MAGI
 
```bash
ss -tln
```
 
Port `5000` muncul pada ketiga node, dan port `5001` hanya pada Balthasar, semuanya berstatus `LISTEN`.
 
#### Kirim pesan dari Lilith
 
```bash
echo "halo casper dari lilith" | nc -q 1 -w 3 192.242.4.66 5000
echo "halo balthasar port 5000" | nc -q 1 -w 3 192.242.4.67 5000
echo "halo balthasar port 5001" | nc -q 1 -w 3 192.242.4.67 5001
echo "halo melchior dari lilith" | nc -q 1 -w 3 192.242.4.68 5000
```
 
#### Pesan yang diterima di tiap node
 
```bash
cat /root/nc5000.log          # Casper, Balthasar, Melchior
cat /root/nc5001.log          # Balthasar
```
 
| Node | File | Isi |
|---|---|---|
| Casper | `nc5000.log` | halo casper dari lilith |
| Balthasar | `nc5000.log` | halo balthasar port 5000 |
| Balthasar | `nc5001.log` | halo balthasar port 5001 |
| Melchior | `nc5000.log` | halo melchior dari lilith |
 
![soal7](soal1-10/7.listener-log.png)
 
---

## Soal 8

> Mengenali kondisi normal: Pen-Pen dan Tokyo3-Core sudah ditandai sebagai calon sasaran pertama SEELE. Sebelum dilindungi, keduanya harus melayani dulu agar kamu tahu kondisi normalnya. Koneksi ke port 80 dijawab Welcome to {hostname}. Koneksi ke port 8080 di Tokyo3-Core dijawab syifa imutz. Tunjukkan nc dari Lilith ke ketiga port itu. Tunjukkan juga bahwa port yang tidak dilayani, misalnya 22, langsung gagal, bukan menggantung.

### Konfigurasi
 
**Pen-Pen** (`192.242.3.195`), port 80 (`/root/penpen-nc.sh`):
 
```bash
export DEBIAN_FRONTEND=noninteractive
dpkg -s netcat-traditional >/dev/null 2>&1 || { apt-get update; apt-get install -y iptables netcat-traditional procps; }
pkill -f 'nc.traditional -l' 2>/dev/null
nohup sh -c 'while true; do echo "Welcome to $(hostname)" | /bin/nc.traditional -l -p 80 -q 1 || sleep 1; done' >/dev/null 2>&1 &
```
 
**Tokyo3-Core** (`192.242.4.106`), port 80 dan 8080 (`/root/tokyo3-nc.sh`):
 
```bash
export DEBIAN_FRONTEND=noninteractive
dpkg -s netcat-traditional >/dev/null 2>&1 || { apt-get update; apt-get install -y iptables netcat-traditional procps; }
pkill -f 'nc.traditional -l' 2>/dev/null
nohup sh -c 'while true; do echo "Welcome to $(hostname)" | /bin/nc.traditional -l -p 80 -q 1 || sleep 1; done' >/dev/null 2>&1 &
nohup sh -c 'while true; do echo "syifa imutz" | /bin/nc.traditional -l -p 8080 -q 1 || sleep 1; done' >/dev/null 2>&1 &
```
 
Seperti pada Soal 7, firewall untuk node ini (Soal 14 sampai 16) tidak dicampur dengan script listener.
 
### Verifikasi
 
#### Listener aktif
 
```bash
ss -tln
```
 
Pen-Pen memiliki `:80`, dan Tokyo3-Core memiliki `:80` dan `:8080`, semuanya `LISTEN`.

![soal8](soal1-10/8.listener-tokyo3-pen.png)
 
#### `nc` dari Lilith ke tiga port
 
```bash
nc -w 3 192.242.3.195 80 < /dev/null     # Pen-Pen port 80
nc -w 3 192.242.4.106 80 < /dev/null     # Tokyo3-Core port 80
nc -w 3 192.242.4.106 8080 < /dev/null   # Tokyo3-Core port 8080
```
 
#### Port yang tidak dilayani langsung gagal
 
```bash
time nc -zv -w 5 192.242.4.106 22 ; echo "exit=$?"
time nc -zv -w 5 192.242.3.195 22 ; echo "exit=$?"
```
 
Hasil yang menunjukkan penolakan seketika: pesan `Connection refused`, `exit=1`, dan waktu `real` sekitar `0m0.0xx s`. Jika koneksi diam sampai lima detik lalu timeout, berarti paketnya dijatuhkan (`DROP`) dan bukan ditolak.
 
![soal8](soal1-10/8.nc-lilith.png)
 
---

## Soal 9

> Jalur belakang diutak-atik: tengah malam masuk laporan bahwa ada yang mengutak-atik jalur belakang di sekitar Shigeru. Lilith tidak mendapat jawaban dari Armisael, padahal Armisael masih bisa ping gateway-nya sendiri. Jalankan break_routing.sh di Shigeru. Buktikan Lilith bisa ping Armisael kembali setelah perbaikan.


### Metode
 
Karena isi script tidak boleh dibaca, penyebab dicari dengan membandingkan **snapshot** kondisi Shigeru sebelum dan sesudah sabotase. Snapshot dibuat dengan `/root/snap.sh` yang mencatat alamat, link, seluruh tabel rute (`table all`), `ip rule`, tetangga ARP, parameter `sysctl` penting, semua tabel iptables, dan `tc`.
 
```bash
cat > /root/snap.sh <<'EOF'
echo "== addr"; ip -br a
echo "== link"; ip -br link
echo "== route"; ip route show table all
echo "== rule"; ip rule
echo "== neigh"; ip neigh
echo "== sysctl"; sysctl net.ipv4.ip_forward net.ipv4.conf.all.rp_filter net.ipv4.conf.default.rp_filter net.ipv4.conf.eth0.rp_filter net.ipv4.conf.eth2.rp_filter net.ipv4.conf.all.arp_ignore net.ipv4.icmp_echo_ignore_all
echo "== filter"; iptables -S
echo "== nat"; iptables -t nat -S
echo "== mangle"; iptables -t mangle -S
echo "== raw"; iptables -t raw -S
echo "== tc"; tc qdisc show
EOF
```
 
Urutan kerja:
 
```bash
bash /root/snap.sh > /root/sehat.txt 2>&1       # sebelum sabotase
bash /root/break_routing.sh                     # sabotase (isi tidak dibaca)
bash /root/snap.sh > /root/rusak.txt 2>&1       # sesudah sabotase
diff /root/sehat.txt /root/rusak.txt
```
 
Setiap baris selisih adalah kandidat penyebab. Sebelum sabotase, ping Lilith ke Armisael berhasil, dan sesudah sabotase gagal, sedangkan Armisael tetap dapat mem-ping gateway-nya (`192.242.4.89`).
 
### Temuan: Lima Penyebab
 
Hasil `diff sehat.txt rusak.txt` di Shigeru:
 
```diff
14c14,15
< default via 192.242.4.157 dev eth0
---
> unreachable default table 100
> default via 192.242.4.162 dev eth1
15a17
> blackhole 192.242.4.72/29
42a45
> 90:   from all iif eth2 lookup 100
47c50
< net.ipv4.ip_forward = 1
---
> net.ipv4.ip_forward = 0
```
![soal9](soal1-10/9.diff-shigeru.png)
 
| # | Temuan | Kondisi sehat |
|---|---|---|
| 1 | `net.ipv4.ip_forward = 0` | `1` |
| 2 | Default route berpindah ke `via 192.242.4.162 dev eth1` (Makoto) | `via 192.242.4.157 dev eth0` (Gendou) |
| 3 | `blackhole 192.242.4.72/29` | Tidak ada |
| 4 | `ip rule` prioritas 90: `from all iif eth2 lookup 100` | Hanya tiga rule bawaan (prioritas 0, 32766, 32767) |
| 5 | `unreachable default` pada table 100 | Table 100 kosong |
 
Penyebab 4 dan 5 merupakan satu paket (policy routing): rule 90 mengarahkan paket yang masuk dari `eth2` ke table 100, dan table itu hanya berisi `unreachable default`.
 
### Penjelasan Gejala
 
| Penyebab | Efek |
|---|---|
| `ip_forward = 0` | Shigeru berhenti meneruskan paket antar-interface. Hanya lalu lintas yang ditujukan ke Shigeru sendiri yang masih lolos |
| Default route pindah ke Makoto | Tujuan yang tidak memiliki rute spesifik di Shigeru (subnet Lilith dan semua yang berada di atas Gendou) dikirim ke Makoto. Makoto mengembalikannya lewat default route-nya sendiri sehingga terjadi routing loop sampai TTL habis |
| `blackhole 192.242.4.72/29` | Paket ke subnet Cage dibuang diam-diam di Shigeru. Bukan penyebab langsung gejala Lilith dan Armisael, tetapi memutus Monolith ke Cage |
| `ip rule` 90 dan table 100 | Setiap paket yang masuk dari `eth2` (sisi Monolith) dicari rutenya di table 100 yang hanya berisi `unreachable`, sehingga paket dari Armisael dan Zeruel yang harus diteruskan langsung ditolak |
 
**Kenapa Armisael tetap bisa ping gateway-nya.** Paket ke `192.242.4.89` ditujukan ke Shigeru sendiri, sehingga dicocokkan dengan tabel `local` (prioritas 0) yang dievaluasi sebelum rule prioritas 90. Balasan Shigeru adalah paket yang dibuat secara lokal tanpa interface masuk `eth2`, jadi rule 90 tidak mengenainya. Komunikasi dalam satu segmen juga tidak membutuhkan forwarding.
 
**Kenapa Lilith ke Armisael gagal.** Paket dari Lilith harus diteruskan Shigeru dari `eth0` ke `eth2`, yang membutuhkan `ip_forward = 1`. Balasan Armisael masuk lewat `eth2`, terkena rule 90, dan ditolak sebagai `unreachable`. Dua penyebab itu menutup kedua arah komunikasi sekaligus.
 
### Perbaikan
 
```bash
sysctl -w net.ipv4.ip_forward=1
ip route replace default via 192.242.4.157
ip route del 192.242.4.72/29
ip rule del priority 90
ip route flush table 100
```
 
Perintah-perintah itu disimpan di `/root/fix9.sh`:
 
```bash
cat > /root/fix9.sh <<'EOF'
sysctl -w net.ipv4.ip_forward=1
ip route replace default via 192.242.4.157
ip route del 192.242.4.72/29
ip rule del priority 90
ip route flush table 100
EOF
```
 
Perbaikan dilakukan bertahap dan diperiksa ulang dengan diff setelah tiap langkah, karena soal menyebut penyebab bisa lebih dari satu.
 
### Verifikasi
 
```bash
ip rule
ip route show table all | grep -E "table 100|blackhole|unreachable"
bash /root/snap.sh > /root/pulih.txt 2>&1
diff /root/sehat.txt /root/pulih.txt
```
 
Hasilnya: `ip rule` tinggal tiga baris bawaan (prioritas 0, 32766, 32767), perintah `grep` tidak menampilkan apa pun, dan diff hanya menyisakan selisih kosmetik yang dijelaskan di J.6.

![soal9](soal1-10/9.pemulihan-shigeru.png)
 
Bukti utama Soal 9, ping dari Lilith ke Armisael setelah perbaikan:
 
```bash
# dari Lilith
ping -c3 192.242.4.91
```
 
Untuk memastikan semua penyebab hilang, Armisael juga mengetes:
 
```bash
# dari Armisael
ping -c3 192.242.4.82      # Lilith
ping -c3 192.242.3.130     # Sachiel
ping -c3 192.242.4.74      # Unit-01 (memastikan blackhole ke Cage hilang)
ping -c3 8.8.8.8
```

![soal9](soal1-10/9.pemulihan-armisael.png)
![soal9](soal1-10/9.pemulihan-lilith.png)
![soal9](soal1-10/9.before-after-sabotage.png)
 
---

## Soal 10

> Para pilot terkunci di dalam: paginya giliran para pilot mengeluh. Unit-01, Unit-02, dan Unit-00 di Cage tidak bisa ping 8.8.8.8. Padahal Spy di Intel baik-baik saja, dan ping dari Cage ke Lilith normal. Jalankan break_nat.sh di Misato dan di Gendo. Filenya sama, dijalankan di masing-masing node. Jelaskan kenapa Cage terdampak tapi Intel tidak. Buktikan Unit-01 bisa ping 8.8.8.8, dan sebutkan di router mana alamat sumber diterjemahkan.

### Analisis Gejala
 
| Gejala | Artinya |
|---|---|
| Cage ke Lilith normal | Forwarding dan routing internal di Misato sehat. Bukan masalah `ip_forward` atau rute seperti pada Soal 9 |
| Cage ke `8.8.8.8` gagal | Hanya jalur keluar ke internet yang rusak, sehingga kemungkinan terkait NAT atau alamat sumber |
| Spy (Intel) normal | NAT di Gendou tidak rusak total. Kerusakan khusus pada traffic dari Cage atau yang melewati Misato |
 
### Metode
 
Sabotase dijalankan di kedua node (isi script tidak dibaca):
 
```bash
# di Misato, lalu di Gendou
bash /root/break_nat.sh
```
 
Perbandingan langsung dengan snapshot sebelumnya tidak dapat dipakai, karena format `snap.sh` yang dipakai untuk kondisi normal berbeda dengan yang dipakai setelah sabotase. Penyebab karena itu diidentifikasi dengan membaca rule NAT pada kondisi rusak (`iptables -t nat -S` dan `nft list ruleset`) dan membandingkannya dengan kondisi normal yang sudah diketahui dari Soal 4: Gendou hanya memiliki satu rule `MASQUERADE`, sedangkan Misato tidak memiliki rule NAT sama sekali.
 
```bash
iptables -t nat -S
iptables -t nat -L POSTROUTING -n -v --line-numbers
```
 
### Temuan
 
| Node | Rule yang ditemukan di `POSTROUTING` (tabel `nat`) |
|---|---|
| Misato | `-s 192.242.4.72/29 ! -d 192.242.0.0/16 -o eth0 -j SNAT --to-source 172.31.99.1` |
| Gendou | `-s 192.242.4.64/29 -o eth0 -j RETURN`, terletak **di depan** rule `MASQUERADE` |
 
Gendou tetap memiliki rule `MASQUERADE` normal setelah rule `RETURN`:
 
```text
-A POSTROUTING -s 192.242.4.64/29 -o eth0 -j RETURN
-A POSTROUTING -s 192.242.0.0/21 -o eth0 -j MASQUERADE
```
![soal10](soal1-10/10.nat-before.png)
 
Kondisi node yang lain tetap diperiksa terhadap konfigurasi yang diketahui:
 
| Node | Perintah | Kondisi sehat |
|---|---|---|
| Misato | `iptables -S`, `iptables -t mangle -S` | Semua policy `ACCEPT`, tanpa rule `-A` |
| Misato | `ip rule`, `ip route` | Tiga rule bawaan, dan `default via 192.242.4.149` |
| Gendou | `iptables -S` | Sepuluh baris dari Soal 5 |
| Gendou | `iptables -t mangle -S`, `ip rule` | Tanpa rule `-A`, dan tiga rule bawaan |
| Keduanya | `sysctl net.ipv4.ip_forward` | `1` |
 
### Penjelasan Gejala
 
**Rule SNAT di Misato.** Rule ini hanya berlaku untuk subnet Cage (`192.242.4.72/29`) dan hanya untuk tujuan di luar `192.242.0.0/16`.
 
- **Cage ke Lilith tetap normal.** Tujuannya berada di dalam `192.242.0.0/16`, sehingga dikecualikan oleh `! -d` dan tidak terkena SNAT.
- **Cage ke `8.8.8.8` gagal.** Alamat sumber paket diubah menjadi `172.31.99.1`. Saat tiba di Gendou, alamat itu bukan bagian dari `192.242.0.0/21`, sehingga tidak cocok dengan rule `FORWARD -s 192.242.0.0/21 -o eth0` dari Soal 5 dan jatuh ke policy `DROP`. Seandainya lolos pun, `MASQUERADE` di Gendou tidak akan menerjemahkannya karena filter `-s` tidak cocok, dan internet tidak dapat membalas ke alamat itu.
**Kenapa Intel tidak terdampak.** Spy terhubung lewat Kaji, bukan Misato, sehingga jalurnya tidak melewati rule SNAT di Misato. Subnet Intel (`192.242.4.100/30`) juga bukan target rule mana pun di Gendou.
 
**Rule RETURN di Gendou.** Rule ini mengecualikan subnet `192.242.4.64/29` dari `MASQUERADE`: paket yang cocok dengan `RETURN` meninggalkan chain tanpa diterjemahkan. Pada alokasi VLSM kelompok ini, `192.242.4.64/29` adalah subnet **Terminal** (Magi-Casper, Balthasar, Melchior), bukan Cage. Dampaknya, node MAGI tidak bisa terhubung ke internet karena alamat sumbernya tidak diterjemahkan. Rule itu tetap dihapus karena merupakan bagian dari sabotase NAT.
 
**Di router mana alamat sumber diterjemahkan.** Pada kondisi normal, alamat sumber hanya diterjemahkan di **Gendou** lewat `MASQUERADE` pada `POSTROUTING`. Pada kondisi rusak, Misato ikut menerjemahkan lewat SNAT, dan inilah penyebab gejala Cage.
 
### Perbaikan
 
Rule dihapus berdasarkan nomor baris supaya tidak salah ketik. Nomor baris dilihat dulu:
 
```bash
iptables -t nat -L POSTROUTING -n -v --line-numbers
```
 
**Misato:**
 
```bash
iptables -t nat -D POSTROUTING 1
iptables -t nat -S
```
 
**Gendou** (hanya baris yang berisi `RETURN`, bukan `MASQUERADE`):
 
```bash
iptables -t nat -D POSTROUTING 1
iptables -t nat -S
```
 
Perintah `iptables -F` atau `iptables -t nat -F` sengaja tidak dipakai sebagai jalan pintas: di Gendou ia juga akan menghapus rule `MASQUERADE` dari Soal 4, dan soal ini meminta semua penyebab ditemukan dan dijelaskan satu per satu.

![soal10](soal1-10/10.nat-after.png)
 
### Verifikasi
 
```bash
# dari Unit-01 (bukti wajib Soal 10)
ping -c3 8.8.8.8
 
# dari Unit-02 dan Unit-00
ping -c3 8.8.8.8
 
# dari Spy (tetap berhasil)
ping -c3 8.8.8.8
 
# dari Casper (memastikan rule RETURN di Gendou tidak lagi merusak Terminal)
ping -c3 8.8.8.8
```
![soal10](soal1-10/10.ping-nodes.png)
 
#### Bukti letak penerjemahan alamat sumber
 
`tcpdump` dipakai untuk melihat alamat sumber paket di tiap titik jalur Unit-01 ke internet (paket `tcpdump` dipasang terlebih dahulu dengan `apt-get install -y tcpdump`):
 
```bash
# di Misato: sumber harus masih 192.242.4.74 (belum diterjemahkan)
tcpdump -ni eth0 icmp
 
# di Gendou: sumber harus 192.168.122.x (sudah diterjemahkan)
tcpdump -ni eth0 icmp
iptables -t nat -L POSTROUTING -n -v
```
![soal10](soal1-10/10.tcpdump.png)