# Langkah Kerja Soal 11–20 — Operation Geofront

## 0. Asumsi penting

- IP address, gateway, dan routing **sudah aktif** dari script teman (`script.docx`). Script di folder ini **tidak mengubah IP/gateway**.
- Semua perintah dijalankan **di console node GNS3**, sebagai `root`, dan disimpan di direktori **`/root`**.
- Nilai IP di bawah mengikuti **`PKDJK5-VLSM .xlsx`**. Ada beberapa typo di `script.docx` yang **jangan dipakai**:

| Di script.docx | Pakai dari Excel | Catatan |
|---|---|---|
| `Shinji eth1 192.242.1.1/27` | `192.242.4.1/27` | Gateway Switch-Garden |
| `Archive-Vault 182.242.4.98` | `192.242.4.98` | typo oktet pertama |
| `Mago-Melchior` | `Magi-Melchior` | nama node |
| `Deck-Crew` | `Dock-Crew`/`Deck-Crew` | nama yang dipakai konsisten saja |
| urutan Pen-Pen/Medic-Bay di soal | Pen-Pen `192.242.3.195`, Medic-Bay `192.242.3.194` | **ikuti Excel**, karena konsol sudah dikonfigurasi darinya |

IP yang sering dipakai script ini:

| Node | IP |
|---|---|
| Magi-Casper | `192.242.4.66` |
| Magi-Balthasar | `192.242.4.67` |
| Magi-Melchior | `192.242.4.68` |
| Unit-01 / Unit-02 / Unit-00 | `192.242.4.74` / `.75` / `.76` |
| Sachiel | `192.242.3.130` |
| Lilith / Adam | `192.242.4.82` / `.83` |
| Zeruel / Armisael | `192.242.4.90` / `.91` |
| Radar-Array | `192.242.4.58` |
| Entry-Plug / Dummy-Plug / Spy | `192.242.4.50` / `.51` / `.102` |
| Pen-Pen | `192.242.3.195` |
| Tokyo3-Core | `192.242.4.106` |

Interface router penting (dari `script.docx`):

| Router | Interface |
|---|---|
| Fuyutsuki | `eth0` uplink ke Gendo (`192.242.4.146/30`), `eth2` ke Maya, `eth3` Switch-Terminal (`192.242.4.65/29`) |
| Shigeru | `eth0` uplink ke Gendo (`192.242.4.158/30`), `eth1` ke Makoto, `eth2` Switch-Monolith (`192.242.4.89/29`) |
| Gendou | `eth0` DHCP dari NAT1, `eth1` Cmd, `eth2` Fuyutsuki, `eth3` Shigeru, `eth4` Misato, `eth5` Kaji, `eth6` Asuka, `eth7` Hikari, `eth8` Yui |

---

## 1. Daftar file script

| File | Dijalankan di | Menjawab |
|---|---|---|
| `casper_hantu.sh` | **Magi-Casper** | Soal 11 |
| `fix_casper.sh` | **Magi-Casper** | Soal 12 (setelah `break_fw.sh`) |
| `balthasar_firewall.sh` | **Magi-Balthasar** | Soal 13 |
| `penpen_firewall.sh` | **Pen-Pen** | Soal 14 |
| `tokyo3_firewall.sh` | **Tokyo3-Core** | Soal 15 + 16 (digabung) |
| `fuyutsuki_dnat.sh` | **Fuyutsuki** | Soal 17 |
| `shigeru_firewall.sh` | **Shigeru** | Soal 18 + 19 (digabung) |
| `fire_drill.sh` | **Misato, Fuyutsuki, Shigeru** | Soal 20 |

Urutan aman: **11 → 12 → 13 → 14 → 15/16 → 17 → 18/19 → 20**.

---

## 2. Cara memasang script ke node

Di console node yang bersangkutan:

```bash
cat > /root/nama_script.sh <<'EOF'
# tempel seluruh isi file dari folder scripts-soal-11-20 di sini
EOF
chmod +x /root/nama_script.sh
bash /root/nama_script.sh
```

Atau salin file langsung ke `/root` pada container jika GNS3 mendukung *copy/paste* atau *file browser*. Pastikan path `/root`, bukan home biasa, sesuai aturan praktikum.

Semua script bersifat **idempoten**: boleh dijalankan ulang. Script firewall membangun ulang chain yang bersangkutan, sehingga rule tidak menumpuk.

---

## 3. Pengerjaan per soal

### Soal 11 — Casper jadi hantu

**Tempat:** console **Magi-Casper** (`192.242.4.66`).

```bash
bash /root/casper_hantu.sh
```

Yang dilakukan:
- `INPUT` akhirnya tetap `DROP`.
- `echo-request` yang masuk dibuang → tidak ada yang bisa mem-ping Casper.
- `ESTABLISHED,RELATED` di atasnya membuat **echo-reply untuk ping keluar Casper** tetap diterima.
- TCP `5000` tetap `ACCEPT`.
- `OUTPUT` tetap `ACCEPT` supaya Casper boleh `ping`/`apt`.

Bukti:

```bash
# di Balthasar
ping -c 2 192.242.4.66        # GAGAL

# di Lilith
ping -c 2 192.242.4.66        # GAGAL

# di Casper
ping -c 2 192.242.4.67        # BERHASIL
ping -c 2 192.242.4.82        # BERHASIL

# di Unit-00, pastikan listener Casper port 5000 hidup
echo "halo-casper" | nc -w 3 192.242.4.66 5000; echo "exit=$?"
# di Casper: cat /tmp/casper5000.txt -> harus berisi halo-casper
```

---

### Soal 12 — Perbaikan teknisi (break_fw)

**Tempat:** console **Magi-Casper**.

1. Salin `break_fw.sh` dari asisten ke `/root/break_fw.sh`.
2. **Jalankan tanpa membaca isinya:**

   ```bash
   bash /root/break_fw.sh
   ```

3. Amati gejala: Casper gagal `ping 8.8.8.8`, `apt-get update` gagal, Unit-00 gagal `nc` ke port `5000`, tetapi ping ke Casper tetap ditolak (memang sesuai hardening).
4. Perbaiki:

   ```bash
   bash /root/fix_casper.sh
   ```

Script perbaikan **tidak mengintip isi `break_fw.sh`**; ia membangun ulang kondisi final Casper dari nol.

Bukti:

```bash
# di Casper
iptables -S INPUT | head -n 1     # -P INPUT DROP
apt-get update                    # BERHASIL
ping -c 2 8.8.8.8                 # BERHASIL

# di Unit-00
echo "halo-setelah-fix" | nc -w 3 192.242.4.66 5000; echo "exit=$?"

# di Balthasar / Lilith
ping -c 2 192.242.4.66            # tetap GAGAL
```

**Penjelasan singkat:** penyebab umumnya bukan satu rule saja—policy/rule `INPUT`, rule `ESTABLISHED,RELATED`, dan rule TCP `5000` bisa ikut rusak. Karena itu rebuild penuh lebih aman daripada menambal satu baris.

---

### Soal 13 — Brankas Balthasar

**Tempat:** console **Magi-Balthasar** (`192.242.4.67`).

```bash
bash /root/balthasar_firewall.sh
```

Bukti:

```bash
# di Unit-01 -> BERHASIL
echo "pilot-5000" | nc -w 3 192.242.4.67 5000; echo "exit=$?"
echo "pilot-5001" | nc -w 3 192.242.4.67 5001; echo "exit=$?"

# di Lilith -> LANGSUT ditolak (tidak timeout)
echo "staf-5000" | nc -w 3 192.242.4.67 5000; echo "exit=$?"
echo "staf-5001" | nc -w 3 192.242.4.67 5001; echo "exit=$?"

# di Melchior -> LANGSUT ditolak
echo "magi-5000" | nc -w 3 192.242.4.67 5000; echo "exit=$?"

# di Balthasar tetap bisa internet
ping -c 2 8.8.8.8
```

Cek counter:

```bash
iptables -L INPUT -n -v --line-numbers
```

Rule `REJECT` pada port `5000,5001` harus naik saat Lilith/Melchior mencoba.

---

### Soal 14 — Jam kunjungan Pen-Pen

**Tempat:** console **Pen-Pen** (`192.242.3.195`).

```bash
bash /root/penpen_firewall.sh
```

Variabel wajib ada di awal script:

```bash
PILOT_START="08:00"
PILOT_STOP="16:00"
PILOT_DAYS="Mon,Tue,Wed,Thu,Fri"
STAF_START="17:00"
STAF_STOP="23:00"
```

Script otomatis mengubahnya ke UTC: Pilot `01:00–09:00`, Staf `10:00–16:00`. Jam sistem **tidak diubah**.

#### Uji kondisi cocok

Lihat UTC sekarang, lalu hitung WIB = UTC + 7. Misalnya UTC `06:30` → WIB `13:30`.

```bash
# edit variabel di /root/penpen_firewall.sh, misalnya:
PILOT_START="13:00"; PILOT_STOP="14:00"
STAF_START="13:00"; STAF_STOP="14:00"
bash /root/penpen_firewall.sh
```

Uji:

```bash
# di Unit-01
ping -c 2 192.242.3.195
echo "pilot" | nc -w 3 192.242.3.195 80; echo "exit=$?"

# di Lilith
ping -c 2 192.242.3.195
echo "staf" | nc -w 3 192.242.3.195 80; echo "exit=$?"

# di Spy -> tetap ditolak
ping -c 2 192.242.3.195
echo "spy" | nc -w 3 192.242.3.195 80; echo "exit=$?"
```

#### Uji kondisi tidak cocok

Ganti jendela waktu yang tidak memuat WIB sekarang, misalnya `01:00–02:00`, lalu jalankan ulang script. Ulangi ping/nc dari Unit-01 dan Lilith → harus ditolak. Spy tetap ditolak.

Setelah uji, **kembalikan variabel ke jadwal asli** (`08:00–16:00` dan `17:00–23:00`) lalu jalankan ulang.

> Jika mengubah jam yang melintang tengah malam, ingat `--weekdays` juga dibaca iptables dalam UTC. Untuk jadwal asli tidak ada masalah karena 08.00–16.00 WIB = 01.00–09.00 UTC (hari sama).

---

### Soal 15 + 16 — Tokyo3-Core

**Tempat:** console **Tokyo3-Core** (`192.242.4.106`).

```bash
bash /root/tokyo3_firewall.sh
```

Satu script mencakup dua soal:
- `echo-request` ke Tokyo3-Core dibatasi `5/second`, `burst 5`, sisanya `DROP`.
- TCP dari Dummy-Plug (`192.242.4.51`) ke `22,23,3306` di-`LOG` dengan prefix **`SCAN-NERV: `** lalu `REJECT --reject-with tcp-reset`.
- Port `80`/`8080` tidak tersentuh; ping keluar Tokyo3-Core tidak dibatasi karena tidak lewat `INPUT`.

Bukti soal 15:

```bash
# di Lilith -> sebagian paket hilang
ping -i 0.1 -c 50 192.242.4.106

# di Tokyo3-Core
iptables -L INPUT -n -v --line-numbers    # counter rule DROP epoch naik

# di Lilith -> semuanya berhasil
for i in 1 2 3; do ping -c 1 192.242.4.106; sleep 3; done

# di Tokyo3-Core -> ping keluar normal
ping -c 3 8.8.8.8
```

Bukti soal 16:

```bash
# di Dummy-Plug -> langsung ditolak
for p in 22 23 3306; do echo "scan" | nc -w 3 192.242.4.106 $p; echo "port=$p exit=$?"; done

# tetap berhasil
echo "web" | nc -w 3 192.242.4.106 80; echo "exit=$?"
echo "alt" | nc -w 3 192.242.4.106 8080; echo "exit=$?"

# di Tokyo3-Core
iptables -L INPUT -n -v --line-numbers
# baris LOG --log-prefix SCAN-NERV: harus naik
cat /tmp/tokyo80.txt /tmp/tokyo8080.txt
```

Catatan: log kernel sering tidak tampak di dalam container, sehingga bukti utamanya adalah **counter rule LOG**, bukan `dmesg`.

---

### Soal 17 — DNAT Casper → Zeruel menjadi Pen-Pen

**Tempat:** router **Fuyutsuki**.

```bash
bash /root/fuyutsuki_dnat.sh
```

**Tempat listener:**

```bash
# di Pen-Pen
while true; do nc -l -p 9000 >> /tmp/penpen9000.txt; done &

# di Zeruel
while true; do nc -l -p 9000 >> /tmp/zeruel9000.txt; done &
```

**Uji dari Casper:**

```bash
echo "pesan-rahasia-magi" | nc -w 3 192.242.4.90 9000; echo "exit=$?"
ping -c 2 192.242.4.90     # ping tetap ke Zeruel, tidak dialihkan
```

**Bukti:**

```bash
# di Pen-Pen -> pesan muncul
cat /tmp/penpen9000.txt

# di Zeruel -> tetap kosong untuk pesan Casper
cat /tmp/zeruel9000.txt

# di Fuyutsuki
conntrack -L 2>/dev/null | grep 9000
```

Contoh makna conntrack: tuple pertama masih menunjukkan `dst=192.242.4.90` (yang diketik Casper), tuple balasan menunjukkan `src=192.242.3.195` (Pen-Pen yang menjawab). Kernel menerjemahkan balasan kembali sehingga **Casper tetap melihat jawaban seolah dari Zeruel**.

> Hindari `pkill nc` sembarangan karena akan mematikan listener Casper/Balthasar. Gunakan listener per port seperti di atas.

---

### Soal 18 + 19 — Shigeru: zona sensitif + isolasi Armisael

**Tempat:** router **Shigeru**.

```bash
bash /root/shigeru_firewall.sh
```

Isi ringkas:
1. Balasan `ESTABLISHED,RELATED` dilewati.
2. Armisael (`192.242.4.91`) diblokir lebih dulu, baik sebagai sumber maupun tujuan.
3. Zona Monolith (`192.242.4.88/29`) dan Radar (`192.242.4.56/29`) boleh memulai koneksi ke mana saja.
4. Ping dari Terminal (`192.242.4.64/29`) dikecualikan boleh masuk ke zona.
5. Semua koneksi baru lain yang datang dari `eth0` (arah Gendo) ke zona di-`DROP`.
6. Zeruel (`192.242.4.90`) **tidak** ikut diblokir.

Bukti soal 18:

```bash
# di Casper -> BERHASIL karena Terminal dikecualikan
ping -c 2 192.242.4.90

# di Lilith -> GAGAL
ping -c 2 192.242.4.90

# di Zeruel -> boleh keluar
ping -c 2 8.8.8.8
```

Bukti soal 19 — siapkan listener:

```bash
# di Armisael
while true; do nc -l -p 9000 >> /tmp/armisael9000.txt; done &

# di Zeruel
while true; do nc -l -p 9000 >> /tmp/zeruel9000.txt; done &

# di Lilith
while true; do nc -l -p 9000 >> /tmp/lilith9000.txt; done &
```

Dari **Armisael**, semuanya harus gagal:

```bash
ping -c 2 8.8.8.8
echo x | nc -w 3 8.8.8.8 53; echo "exit=$?"
ping -c 2 192.242.4.90
echo x | nc -w 3 192.242.4.90 9000; echo "exit=$?"
ping -c 2 192.242.4.82
echo x | nc -w 3 192.242.4.82 9000; echo "exit=$?"
```

Dari **Zeruel**, semuanya harus berhasil:

```bash
ping -c 2 8.8.8.8
echo x | nc -w 3 8.8.8.8 53; echo "exit=$?"
ping -c 2 192.242.4.82
echo x | nc -w 3 192.242.4.82 9000; echo "exit=$?"
# di Lilith: /tmp/lilith9000.txt harus berisi 'x'
```

Cek rule:

```bash
iptables -L FORWARD -n -v --line-numbers
iptables -L INPUT -n -v --line-numbers
```

> **Catatan topologi:** iptables di router hanya melihat paket yang lewat router. Trafik Armisael → gateway/internet sudah diputus oleh script ini. Untuk trafik Armisael → Zeruel yang benar-benar satu switch, pastikan mediumnya tidak melakukan *switching* langsung di luar Shigeru (misalnya memakai hub/bridge yang lewat router). Praktikum biasanya menganggap seluruh trafik melewati gateway; script ini sudah menyiapkan aturan yang diminta tanpa menyentuh konfigurasi di dalam Armisael.

---

### Soal 20 — Uji kebakaran

Pilih tiga node: **Misato, Fuyutsuki, Shigeru** (semuanya router, syarat minimal satu router terpenuhi).

Salin `fire_drill.sh` ke `/root/fire_drill.sh` pada ketiga node, lalu jalankan satu per satu:

```bash
# di console Misato
bash /root/fire_drill.sh misato

# di console Fuyutsuki
bash /root/fire_drill.sh fuyutsuki

# di console Shigeru
bash /root/fire_drill.sh shigeru
```

Nama file sesuai `script.docx` adalah `misato.sh`, jadi argumennya cukup `misato`. Kalau nama file kamu berbeda, gunakan nama file tanpa akhiran `.sh` sebagai argumen.

> Jika setelah perbaikan soal 10 Misato tidak punya rule iptables tersisa, `iptables-save` akan berisi policy saja. Itu tetap sah untuk soal 20; yang penting hasil restore pertama dan kedua identik.

Yang terjadi pada tiap node:
1. `iptables-save > /root/<nama>.rules`.
2. Semua rule dihapus, termasuk `nat` dan `mangle`; policy dikembalikan `ACCEPT`.
3. Rute statis (yang memakai `via`) dihapus; rute *connected* dari kernel dibiarkan.
4. `/root/<nama>.sh` dijalankan untuk memulihkan rute.
5. `iptables-restore < /root/<nama>.rules` memulihkan rule. Karena `restore` **mengganti** seluruh rule, tidak ada duplikasi.
6. Langkah 2–5 diulang **dua kali**, lalu hasilnya di-`diff`.

Bukti yang harus muncul di layar:

```text
[misato] restore ke-1 -> filter=... baris, nat=... baris, route=... baris
[misato] restore ke-2 -> filter=... baris, nat=... baris, route=... baris
IDENTIK: filter, nat, dan route tidak dobel.
```

Uji fungsional setelah restore:

```bash
# dari Unit-01 / Unit-02 / Lilith (jalur Misato masih normal)
ping -c 2 8.8.8.8

# Casper -> Zeruel:9000 tetap sampai Pen-Pen (Fuyutsuki)
echo x | nc -w 3 192.242.4.90 9000

# Shigeru
ping -c 2 192.242.4.90     # dari Casper: BERHASIL
ping -c 2 192.242.4.90     # dari Lilith: GAGAL
ping -c 2 192.242.4.82     # dari Zeruel: BERHASIL
```

Simpan output `iptables -S`, `iptables -t nat -S`, dan `ip route` sebelum/sesudah ke dalam laporan.

---

## 4. Troubleshooting cepat

| Gejala | Cek |
|---|---|
| Rule tidak berpengaruh | Salah chain. Host → `INPUT`; router antar-LAN → `FORWARD`; DNAT → `nat/PREROUTING`. |
| Counter tidak naik | Paket tidak lewat node itu, atau kena rule yang lebih atas. Lihat `iptables -L ... -n -v --line-numbers`. |
| Koneksi menggantung | Kena `DROP`. Untuk soal 13/16 harusnya `REJECT` → langsung gagal. |
| `apt-get update` gagal di Casper | `OUTPUT` harus `ACCEPT` dan `INPUT` harus punya `ESTABLISHED,RELATED`. Jalankan ulang `fix_casper.sh`. |
| Ping Casper masih berhasil dari dalam satu switch | Pastikan rule `echo-request DROP` ada di `INPUT` Casper, bukan di router. |
| Jadwal Pen-Pen salah | Cek `date -u`, lalu pastikan variabel WIB dikurangi 7 jam oleh script. Jangan mengubah jam sistem. |
| DNAT tidak jalan | `sysctl net.ipv4.ip_forward=1`, rule `nat/PREROUTING`, dan `FORWARD` melihat tujuan **setelah** DNAT (`192.242.3.195`). |
| Restore dobel | Pastikan route script memakai `ip route replace`, dan `iptables-restore` dipakai (bukan `iptables-restore --noflush`). |
| `nc -l -p` error | Varian `netcat-openbsd` memakai `nc -l PORT`. Sesuaikan listener; script mengasumsikan `netcat-traditional`/busybox. |

Semua script sudah dicek sintaksnya dengan `bash -n`. Jangan lupa backup rule ke luar GNS3 seperti saran di soal.
