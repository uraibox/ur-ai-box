# Panduan Pengguna UR AI BOX

## 1. Hubungkan platform AI

1. Klik **⚙ Pengaturan AI** di sidebar kiri.
2. **Tambah platform** → pilih penyedia: OpenAI, Google Gemini, Anthropic Claude, OpenRouter, Groq, DeepSeek, Mistral, Ollama/LM Studio (lokal), atau *Gateway OpenAI-compatible* untuk platform lain.
3. Isi **Base URL API** (biasanya diakhiri `/v1`) dan **API key**.
4. Klik **↻ Muat model**, pilih **Model teks** (dan model gambar bila perlu), **Tes koneksi**, lalu **Simpan**.

Kamu bisa menambahkan beberapa platform sekaligus dan memilih model dari mana saja.

> Tanpa API key, fitur non-AI tetap jalan: impor/ekspor Markdown, video Teks & grafis dengan naskah yang kamu tulis sendiri, unduh PowerPoint dari Markdown.

## 2. 💬 Chat

- Pilih **Preset**: Asisten umum, Matematika & statistik, Rumus Excel & Google Sheets, SQL, Hitung bisnis & keuangan, atau instruksi sendiri.
- **🖼 Mode gambar**: membuat gambar dari teks (butuh model gambar).
- **📊 PPT langsung di chat**: tulis *"buatkan PPT 8 slide tentang …"* atau `/ppt …`. Preview slide muncul di chat; pilih **Tema**, klik slide untuk memperbesar, lalu **⬇ Unduh .pptx**. Minta revisi seperti *"ubah slide 3 jadi tabel"*. Jawaban AI yang panjang punya tombol **📊 Jadikan PPT**. **↗ Edit detail di Slide** bersifat opsional.
- **⋯ Lainnya**: alat kalkulator untuk AI, pakai Memori, instruksi AI, impor/ekspor Markdown.
- Lampirkan file (PDF/DOCX/CSV/TXT) dengan ikon klip, atau tempel gambar dengan Ctrl+V.

## 3. 🎬 Video

### Cara cepat
1. Tulis deskripsi di **"Mau bikin video apa?"**, atau klik contoh (Ucapan, Ringkasan laporan, Promo produk, Tutorial singkat, Pengumuman).
2. Pilih **Gaya video**:
   - **🅰 Teks & grafis** — AI menulis naskah adegan, lalu video dibuat di browser. Tidak butuh API video.
   - **🤖 AI sinematik** — video realistis dari model AI video (butuh API video).
3. Pilih **Ukuran** (Lanskap 16:9, Potret 9:16, Persegi 1:1) dan **Durasi**.
4. Klik **🎬 Buat video**. Hasil muncul di kanan; putar atau unduh sebagai MP4.

### Durasi
- **Teks & grafis**: ±10 detik hingga ±5 menit, atau **Kustom** (hingga 1 jam). Perekaman berjalan *real-time* — video 5 menit butuh ±5 menit; biarkan tab tetap terbuka.
- **AI sinematik**: satu klip model AI biasanya 4–12 detik. Durasi yang lebih panjang dibuat **beberapa klip lalu digabung otomatis**, dengan adegan bersambung yang disusun AI. Biaya dihitung per klip — ada konfirmasi sebelum mulai.

### 🎵 Musik & 🔊 suara (Teks & grafis)
- **Musik latar**: Ceria, Korporat, Semangat, Santai — dibuat oleh aplikasi, bebas hak cipta — atau **unggah musik sendiri**. **▶ Dengar musik** untuk pratinjau 8 detik.
- **Suara teks**: efek *whoosh* tiap adegan, atau **Narasi AI** (teks dibacakan; butuh API suara `/audio/speech`). Durasi adegan otomatis menyesuaikan panjang narasi.

### 📁 Asset
- **⬆ Upload asset**: gambar (PNG/JPG/WebP) dan klip video (MP4/WebM), maks 300 MB per file. Disimpan di browser.
- Gaya **Teks & grafis**: klik asset → disisipkan ke naskah sebagai **latar adegan**:
  - gambar: `![keterangan](asset:nama.jpg)`
  - klip: `[video: nama.mp4]` — klip pendek diulang, klip panjang diputar utuh
- **Logo di pojok video**: pilih gambar logo; tampil di semua adegan.
- **Gambar referensi AI** (gaya AI sinematik): gambar dikirim sebagai acuan klip pertama, bila platform mendukung.

### Naskah adegan (⚙ Atur lanjutan)
Adegan dipisah baris `---`. Format per adegan:

```markdown
# Judul besar
Subjudul satu baris
---
## Subjudul
- poin pertama
- poin kedua
---
## Tabel
| Produk | Terjual |
|---|---:|
| A | 120 |
```

Naskah bisa diedit sebelum dibuat. Tombol **✨ Tulis ulang naskah** meminta AI menulis ulang dari deskripsi.

### ✨ Edit dengan AI
Klik **✨ Edit** pada kartu video → tulis perubahan (mis. *"lebih singkat, musik semangat, ubah ke potret 9:16"*) → **Terapkan & buat ulang**. Video lama tetap ada; hasil edit menjadi video baru berlabel *hasil edit*.

### ⚙ API video & suara
Dipakai untuk AI sinematik dan narasi. Kosongkan untuk memakai platform AI utama.

| Kolom | Isi |
|---|---|
| Base URL API | Alamat API saja, mis. `https://api.openai.com/v1`. **Jangan** tambahkan `/videos`. |
| API key | Kunci platform tersebut |
| Model video | Nama lengkap model, mis. `sora-2` atau `seedance-…` (salin persis, termasuk akhiran tanggal) |
| Model suara | mis. `gpt-4o-mini-tts` |
| Format API video | Biarkan **Otomatis**. Didukung: OpenAI `/videos`, Seedance/BytePlus Ark `/contents/generations/tasks`, generik `/video/generations` |

**Tes koneksi** memeriksa model dan endpoint video/suara tanpa membuat video (tanpa biaya).

## 4. 📊 Slide

1. Tulis brief (atau lampirkan dokumen/CSV sebagai sumber data) → AI menyusun deck.
2. Preview di kanan; klik slide untuk memperbesar, membuat gambar, dan melihat catatan pembicara.
3. **⬇ .pptx** untuk mengunduh PowerPoint. Menu **⋯**: impor/ekspor Markdown, ekspor data grafik & tabel ke Excel.
4. Minta revisi lewat chat, mis. *"ubah slide 3 jadi grafik batang"*.

**Layout tersedia:** judul, bagian, poin, gambar+teks, dua kolom, angka kunci (stats), langkah/alur, kartu, tabel, grafik (column/bar/line/pie/doughnut — grafik asli PowerPoint yang bisa diedit), kutipan, penutup.

**Belum tersedia:** diagram bebas seperti flowchart bercabang, timeline, org chart, siklus, dan funnel (masuk rencana pengembangan).

## 5. Lain-lain

- **🧠 Memori**: catatan tentang kamu/pekerjaanmu yang ikut menjadi konteks AI. Jangan simpan data rahasia.
- **📊 Pemakaian AI** (sidebar): jumlah token & permintaan per hari/model. Isi **tarif** (per 1 juta token) untuk estimasi biaya. Estimasi bukan tagihan resmi.
- Semua data tersimpan di browser yang dipakai. Pindah browser/komputer berarti data tidak ikut — gunakan ekspor (Markdown, MP4, PPTX) untuk memindahkan.
