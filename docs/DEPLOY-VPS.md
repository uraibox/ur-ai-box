# Memasang UR AI BOX di VPS / server sendiri

UR AI BOX adalah **satu file statis** (`index.html`). Server cukup menyajikan file itu — semua proses AI berjalan di browser pengguna. Tidak butuh database, runtime backend, atau API key di server.

## Pilihan A — Docker + Nginx (disarankan)

Butuh Docker dan Docker Compose.

```bash
git clone https://github.com/RStudio-AI/ur-ai-box.git
cd ur-ai-box/deploy
docker compose up -d
```

Buka `http://<ip-server>:8080`. Konfigurasi: `deploy/docker-compose.yml` dan `deploy/nginx.conf` (gzip, cache, header keamanan).

Memperbarui ke versi terbaru:

```bash
cd ur-ai-box && git pull
docker compose -f deploy/docker-compose.yml restart
```

## Pilihan B — Caddy (HTTPS otomatis dengan domain)

1. Arahkan domain (mis. `studio.domainmu.com`) ke IP server.
2. Salin isi repo ke server, mis. `/opt/ur-ai-box`.
3. Gunakan `deploy/Caddyfile`, ganti domain dan path.
4. `sudo systemctl reload caddy` — sertifikat HTTPS dibuat otomatis.

## Pilihan C — Komputer di jaringan lokal (uji coba)

```bash
python3 -m http.server 8770 --bind 0.0.0.0
```

Akses dari perangkat lain: `http://<ip-komputer>:8770/`. Untuk pemakaian rutin, gunakan Pilihan A atau B.

## Gunakan HTTPS

Beberapa fitur browser hanya aktif di **HTTPS** atau `localhost`: salin ke clipboard dengan format, notifikasi, dan penyimpanan file lokal untuk Memori. Gunakan Pilihan B, atau pasang reverse proxy HTTPS di depan Pilihan A.

## Membatasi akses

API key tersimpan di browser tiap pengguna, jadi server tidak menyimpan rahasia. Tetap disarankan membatasi siapa yang bisa membuka aplikasi:

- **Nginx basic auth**: `htpasswd -c deploy/.htpasswd namapengguna`, aktifkan blok `auth_basic` di `deploy/nginx.conf` dan baris volume `.htpasswd` di `docker-compose.yml`.
- **Caddy**: aktifkan blok `basicauth` di `deploy/Caddyfile` (`caddy hash-password` untuk membuat hash).
- Atau letakkan di balik VPN / jaringan internal.

## Akses ke platform AI (CORS)

Browser memanggil API platform AI secara langsung. Sebagian platform mengizinkan ini, sebagian tidak. Bila muncul error *"Failed to fetch"*, platform tersebut menolak akses langsung dari browser — gunakan platform/gateway lain, atau tunggu fitur proxy backend (lihat [ARSITEKTUR.md](ARSITEKTUR.md)).

## Checklist setelah pemasangan

- [ ] Halaman terbuka tanpa error di konsol browser (respons 404 untuk `api/config` itu normal pada versi statis)
- [ ] ⚙ Pengaturan AI → Tes koneksi berhasil
- [ ] 🎬 Video → gaya Teks & grafis menghasilkan MP4
- [ ] 📊 Slide → ⬇ .pptx terunduh dan terbuka di PowerPoint / LibreOffice / Google Slides
- [ ] HTTPS aktif dan akses dibatasi
