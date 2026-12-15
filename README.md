<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/wordmark-dark.svg">
    <img src="assets/wordmark.svg" alt="UR AI BOX" width="500">
  </picture>
</p>

<p align="center"><b>Studio AI di browser untuk membuat teks, video, dan presentasi — satu file HTML, tanpa instalasi.</b></p>

<p align="center"><a href="README.en.md">English</a> · Bahasa Indonesia</p>

---

**UR AI BOX** menggabungkan tiga alat kerja dalam satu halaman: **💬 Chat**, **🎬 Video**, dan **📊 Slide**.
Semua berjalan di browser dan terhubung ke platform AI pilihanmu (OpenAI, Google Gemini, Anthropic Claude, OpenRouter, Groq, DeepSeek, Mistral, Ollama/LM Studio lokal, atau gateway OpenAI-compatible lain) memakai API key milikmu sendiri.


## Kenapa

Kebanyakan alat AI adalah "kontainer" berbayar: satu langganan per alat, terkunci di satu penyedia, dan pekerjaanmu tersimpan di server mereka. Padahal model yang sama tersedia lewat API, dibayar sesuai pemakaian, dari banyak penyedia. UR AI BOX adalah studio di tengahnya — **pakai API key sendiri, campur penyedia, bayar sesuai pemakaian, data tetap di browser-mu.**

## ✨ Fitur

### 💬 Chat
- Jawaban Markdown rapi, rumus matematika (KaTeX), tabel, blok kode
- Preset: asisten umum, matematika & statistik, rumus Excel/Google Sheets, SQL, hitung bisnis
- Alat kalkulator untuk AI (angka akurat), lampiran PDF/DOCX/CSV/gambar, mode buat gambar
- **Buat PowerPoint langsung dari chat**: *"buatkan PPT tentang …"* atau `/ppt …` → preview, pilih tema, unduh .pptx
- Impor/ekspor percakapan sebagai Markdown

### 🎬 Video
- **Tulis deskripsi → jadi video.** Dua gaya:
  - **Teks & grafis** — AI menulis naskah adegan, video dirender di browser (tanpa API video): judul, poin, tabel, animasi
  - **AI sinematik** — video realistis lewat API video (format OpenAI `/videos`, Seedance/BytePlus Ark, atau generik)
- **Durasi bebas** — hingga 1 jam untuk Teks & grafis; klip AI yang lebih panjang dari batas model dibuat beberapa klip lalu **digabung otomatis**
- **📁 Asset** — upload gambar & klip sebagai latar adegan, **logo** di pojok video, gambar referensi untuk AI video
- **🎵 Musik latar** (4 gaya buatan sendiri, bebas hak cipta, atau unggah sendiri), **🔊 efek suara** & **narasi AI**
- **✨ Edit dengan AI** — "buat lebih singkat, musik semangat, ubah ke potret" → versi baru, versi lama tetap ada
- Ukuran lanskap 16:9, potret 9:16, persegi 1:1 · unduh MP4

### 📊 Slide
- Brief atau dokumen/CSV → deck **PowerPoint (.pptx)** lengkap dengan catatan pembicara
- **Grafik asli PowerPoint** yang bisa diedit: column, bar, line, pie, doughnut
- Layout: judul, bagian, poin, gambar+teks, dua kolom, angka kunci, langkah/alur, kartu, tabel, kutipan, penutup
- Gambar AI per slide, 9 tema, ikon, layout KPI/timeline/harga/FAQ, revisi lewat chat, impor/ekspor Markdown, ekspor data grafik ke Excel

### Lainnya
- **🧠 Memori** — konteks pribadi yang ikut dipakai AI
- **📊 Pemakaian AI** — token & estimasi biaya per model, ekspor CSV
- Multi-platform AI sekaligus; semua data tersimpan di browser pengguna

## 🚀 Mulai cepat

**Cara 1 — langsung buka:** unduh `index.html`, buka di Chrome / Edge / Brave.

**Cara 2 — server lokal (disarankan):** butuh Python 3.

```bash
# Windows
jalankan-lokal.bat

# Linux / macOS
./jalankan-lokal.sh
```

Buka <http://127.0.0.1:8770/>, klik **⚙ Pengaturan AI**, tambahkan platform AI dan API key-mu, lalu mulai.

## 🖥 Pasang di server sendiri (VPS)

```bash
git clone https://github.com/uraibox/ur-ai-box.git
cd ur-ai-box/deploy
docker compose up -d        # → http://<ip-server>:8080
```

Panduan lengkap (Docker + Nginx, Caddy + HTTPS otomatis, membatasi akses): **[docs/DEPLOY-VPS.md](docs/DEPLOY-VPS.md)**

## 📚 Dokumentasi

| Dokumen | Isi |
|---|---|
| [docs/PANDUAN-PENGGUNA.md](docs/PANDUAN-PENGGUNA.md) | Cara pakai Chat, Video, Slide, pengaturan API |
| [docs/en/](docs/en/USER-GUIDE.md) | Dokumentasi bahasa Inggris (User guide, Deploy, Architecture) |
| [docs/DEPLOY-VPS.md](docs/DEPLOY-VPS.md) | Memasang di VPS / server lokal |
| [docs/ARSITEKTUR.md](docs/ARSITEKTUR.md) | Cara kerja, penyimpanan data, dan rencana backend |
| [CHANGELOG.md](CHANGELOG.md) | Riwayat perubahan |

## 🔒 Privasi & keamanan

- **API key disimpan di browser pengguna** (localStorage) — tidak pernah dikirim ke server tempat UR AI BOX di-host.
- Tanpa font eksternal, pelacak, atau analitik: halaman hanya menghubungi platform AI yang kamu atur.
- Permintaan AI dikirim langsung dari browser ke platform AI yang kamu pilih.
- Riwayat chat, deck, video, dan asset tersimpan lokal di browser (localStorage & IndexedDB).
- Saat di-host untuk banyak orang, batasi akses (sandi/VPN) — lihat panduan deploy.

## 🧰 Kebutuhan

- Browser modern: Chrome, Edge, atau Brave terbaru (dibutuhkan untuk perekaman video MP4).
- API key dari salah satu platform AI. Fitur non-AI (impor/ekspor, video Teks & grafis dengan naskah manual) tetap jalan tanpa API key.

## 📦 Pustaka pihak ketiga (tertanam di `index.html`)

[marked](https://github.com/markedjs/marked) (MIT) · [DOMPurify](https://github.com/cure53/DOMPurify) (Apache-2.0 / MPL-2.0) · [KaTeX](https://github.com/KaTeX/KaTeX) (MIT) · [PptxGenJS](https://github.com/gitbrent/PptxGenJS) (MIT) · [JSZip](https://github.com/Stuk/jszip) (MIT / GPLv3)

## 📄 Lisensi

[MIT](LICENSE) — bebas dipakai, diubah, dan dibagikan, termasuk untuk keperluan komersial, selama menyertakan pemberitahuan hak cipta. Pustaka pihak ketiga tetap memakai lisensinya masing-masing.
