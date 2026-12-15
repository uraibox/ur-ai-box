# Changelog

## 1.0.0 — rilis publik pertama (Desember 2026)

### 💬 Chat
- Markdown, rumus KaTeX, tabel; preset matematika, Excel, SQL, bisnis
- Alat kalkulator untuk AI, lampiran file & gambar, mode buat gambar, impor/ekspor Markdown

### 🎬 Video
- Deskripsi → video, gaya **Teks & grafis** (render di browser) atau **AI sinematik** (API video)
- Durasi bebas; klip AI yang lebih panjang dari batas model digabung otomatis
- 📁 Asset: gambar & klip sebagai latar adegan, logo di pojok, gambar referensi AI
- 🎵 Musik latar (4 gaya buatan sendiri atau unggah), 🔊 efek suara & narasi AI
- ✨ Edit video dengan AI (versi lama disimpan)
- ⚙ API video & suara terpisah: format OpenAI `/videos`, Seedance/BytePlus Ark, generik; Tes koneksi memeriksa model & endpoint
- Validasi Base URL (mendeteksi API key yang salah tempat, merapikan akhiran `/videos`)

### 📊 Slide
- Brief/dokumen/CSV → PowerPoint dengan grafik asli (column, bar, line, pie, doughnut), stats, langkah, kartu, tabel, gambar AI
- Format angka grafik rapi; grafik garis menyesuaikan rentang sumbu Y
- Impor/ekspor Markdown, ekspor data ke Excel, 4 tema

### Umum
- Multi-platform AI (OpenAI-compatible & Anthropic), 🧠 Memori, 📊 Pemakaian AI dengan estimasi biaya
- Satu file HTML, siap di-host di Nginx/Caddy/Docker

### Rencana
- Layout diagram Slide: timeline, flowchart bercabang, funnel, siklus, org chart, matriks 2×2
- Backend opsional: proxy AI, render video dengan ffmpeg, otomasi terjadwal
