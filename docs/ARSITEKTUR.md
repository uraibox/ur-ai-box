# Arsitektur UR AI BOX

## Gambaran umum

```
┌──────────────────────── Browser pengguna ────────────────────────┐
│  index.html (satu file)                                          │
│   ├─ 💬 Chat   ─┐                                                │
│   ├─ 🎬 Video  ─┼─► pemanggil AI ──────────────► Platform AI     │
│   └─ 📊 Slide  ─┘   (OpenAI-compatible / Anthropic)  (API key    │
│                                                     pengguna)    │
│   Render lokal: Canvas + MediaRecorder (video MP4),              │
│                 Web Audio (musik & efek), PptxGenJS (.pptx),     │
│                 JSZip (.xlsx), marked + KaTeX (Markdown & rumus) │
│   Penyimpanan:  localStorage (pengaturan, riwayat)               │
│                 IndexedDB (file video & asset)                   │
└──────────────────────────────────────────────────────────────────┘
        ▲
        │ hanya menyajikan file statis
┌───────┴───────┐
│ Server (Nginx │
│ /Caddy/Python)│
└───────────────┘
```

- **Tidak ada backend.** Server hanya mengirim `index.html`.
- **Pekerjaan berat dilakukan platform AI** (menulis naskah, membuat gambar/video, suara). Waktu tunggu didominasi jaringan dan model AI.
- **Video Teks & grafis** digambar di Canvas dan direkam *real-time* memakai encoder bawaan browser (umumnya dengan akselerasi hardware).

## Penyimpanan data (di browser)

| Data | Tempat |
|---|---|
| Pengaturan platform AI & API key | localStorage |
| Riwayat chat, deck slide, daftar video, pemakaian | localStorage |
| File video hasil & asset (gambar/klip) | IndexedDB |

Menghapus data situs di browser akan menghapus semuanya — ekspor dulu bila perlu.

## Keterbatasan versi statis

1. Platform AI yang menolak akses langsung dari browser (CORS) tidak bisa dipakai.
2. API key dikelola per pengguna, bukan terpusat.
3. Video panjang direkam real-time dan butuh tab tetap terbuka.
4. Tidak ada otomasi terjadwal yang berjalan saat browser tertutup.

## Rencana: backend opsional

Backend kecil di server akan menambah: proxy ke platform AI (bebas CORS), penyimpanan key terpusat, render & penggabungan video dengan **ffmpeg** (lebih cepat dari real-time, tanpa tab terbuka), serta otomasi terjadwal.

### Pilihan bahasa backend

| Kriteria | Rust (Axum) | Node.js | Python (FastAPI) |
|---|---|---|---|
| Performa & memori | ⭐ Sangat baik, satu binary | Baik | Cukup |
| Deploy | ⭐ Satu file binary | Butuh Node | Butuh Python + venv |
| Pakai ulang kode JavaScript yang ada | ✗ Perlu tulis ulang | ⭐ Bisa langsung | ✗ Perlu tulis ulang |
| Kecepatan pengembangan | Lebih lambat | ⭐ Cepat | Cepat |
| Render video (ffmpeg) | Setara — ffmpeg yang bekerja | Setara | Setara |

**Catatan:** frontend tetap JavaScript di browser. Memindahkan frontend ke Rust/WebAssembly tidak mempercepat aplikasi, karena pekerjaan beratnya ada di platform AI dan encoder video bawaan browser.
