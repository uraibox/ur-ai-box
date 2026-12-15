# Changelog

## 1.3.0 — Model slide bisnis modern (Desember 2026)

- 📊 **Layout baru**: *spotlight* (panel gelap + kartu berikon), *timeline*, *pricing* (paket/harga), *faq*
- **Kartu angka (KPI)** dengan ikon dan kartu pertama berwarna aksen; **fitur** dengan ikon di kotak warna-warni; **langkah** dengan panah di antara kartu
- **Kepala slide**: label kecil (kicker), sebagian judul diberi warna aksen, dan pita **Intinya/Takeaway** di bawah slide; sumber data di kaki slide
- **60+ ikon garis** buatan sendiri, ikut tersemat di .pptx
- **Tema baru**: Navy Bold (navy, merah, amber) dan Biru Cerah (biru bergradasi), keduanya dengan font Poppins; sampul dan penutup bergradasi
- Preview di aplikasi memakai bentuk yang sama dengan file .pptx
- Tema bawaan sekarang **Navy Bold**; AI diarahkan ke layout visual, slide pembatas kosong di deck pendek dibuang, ikon diisi otomatis

## 1.2.0 — PPT langsung dari Chat (Desember 2026)

- 💬 **Chat bisa langsung membuat PowerPoint**: tulis *"buatkan PPT tentang …"* atau `/ppt …`. Preview slide tampil di chat, ganti tema, lalu ⬇ unduh .pptx tanpa pindah ke tab Slide
- Revisi lewat chat (*"ubah slide 3 jadi tabel"*), tombol **📊 Jadikan PPT** di jawaban AI, dan **🖼 Buat gambar** untuk slide yang punya ide gambar
- 📊 **Tema baru**: Ivory Hangat, Modern Indigo, Teal Profesional, Editorial Mono, Arang Hangat, plus Minimal Biru dan Gelap Elegan. Judul memakai font serif (Georgia) pada tema Ivory, Editorial, dan Arang
- Deck lama yang memakai tema yang sudah dihapus otomatis memakai Ivory Hangat

## 1.1.0 — UR AI BOX (Desember 2026)

- Nama baru: **UR AI BOX** — logo, ikon, judul, dan dokumentasi
- Aksesibilitas: kontras teks petunjuk dinaikkan ke standar WCAG AA; tab Chat/Video/Slide bisa dipakai dengan panah keyboard dan terbaca pembaca layar
- Privasi & offline: tidak lagi memuat font dari Google Fonts (memakai font sistem)
- Video di HP: form tidak lagi tertimpa daftar hasil, tombol **Buat video** menempel di bawah layar
- Tombol "+ baru" memakai warna brand
- Dokumentasi bahasa Inggris (`README.en.md`, `docs/en/`)
- Catatan: data lama di browser (versi 1.0.0) tidak terbawa karena nama penyimpanan berubah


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
