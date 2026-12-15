<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/wordmark-dark.svg">
    <img src="assets/wordmark.svg" alt="UR AI BOX" width="500">
  </picture>
</p>

<p align="center"><b>An AI studio in your browser for text, video and presentations — one HTML file, no install.</b></p>

<p align="center">English · <a href="README.md">Bahasa Indonesia</a></p>

---

**UR AI BOX** puts three tools on one page: **💬 Chat**, **🎬 Video** and **📊 Slide**.
Everything runs in the browser and connects to the AI platform of your choice (OpenAI, Google Gemini, Anthropic Claude, OpenRouter, Groq, DeepSeek, Mistral, Ollama/LM Studio running locally, or any OpenAI-compatible gateway) using your own API key.


## Why

Most AI tools are paid containers: one subscription per tool, locked to one provider, with your work stored on their servers. The same models are available through APIs, billed per use, from many providers. UR AI BOX is the studio in between — **bring your own key, mix providers, pay only for what you use, keep your data in your browser.**

## ✨ Features

### 💬 Chat
- Clean Markdown answers, math (KaTeX), tables, code blocks
- Presets: general assistant, math & statistics, Excel/Google Sheets formulas, SQL, business math
- Calculator tool for the AI (accurate numbers), PDF/DOCX/CSV/image attachments, image generation
- **Make a PowerPoint right in the chat**: *"make a presentation about …"* or `/ppt …` → preview, pick a theme, download .pptx
- Import/export conversations as Markdown

### 🎬 Video
- **Describe it → get a video.** Two styles:
  - **Text & graphics** — the AI writes a scene script, the video is rendered in the browser (no video API needed): titles, bullet points, tables, motion
  - **Cinematic AI** — realistic video through a video API (OpenAI `/videos` format, Seedance/BytePlus Ark, or generic)
- **Any length** — up to 1 hour for text & graphics; AI videos longer than one model clip are generated as several clips and **stitched automatically**
- **📁 Assets** — upload images and clips as scene backgrounds, a **logo** in the corner, a reference image for AI video
- **🎵 Background music** (4 built-in royalty-free styles, or upload your own), **🔊 sound effects** and **AI narration**
- **✨ Edit with AI** — "make it shorter, upbeat music, switch to portrait" → a new version, the old one is kept
- Landscape 16:9, portrait 9:16, square 1:1 · download as MP4

### 📊 Slide
- Brief, document or CSV → a **PowerPoint (.pptx)** deck with speaker notes
- **Native PowerPoint charts** you can edit: column, bar, line, pie, doughnut
- Layouts: title, section, bullets, image + text, two columns, key numbers, steps, cards, table, quote, closing
- AI image per slide, 9 themes, icons, KPI/timeline/pricing/FAQ layouts, revise through chat, Markdown import/export, export chart data to Excel

### More
- **🧠 Memory** — personal context the AI can use
- **📊 AI usage** — tokens and estimated cost per model, CSV export
- Several AI platforms at once

## 🚀 Quick start

**Option 1 — just open it:** download `index.html` and open it in Chrome, Edge or Brave.

**Option 2 — local server (recommended):** requires Python 3.

```bash
# Windows
jalankan-lokal.bat

# Linux / macOS
./jalankan-lokal.sh
```

Open <http://127.0.0.1:8770/>, click **⚙ Pengaturan AI** (AI settings), add your AI platform and API key, and you're ready.

> The interface is currently in Indonesian. The [user guide](docs/en/USER-GUIDE.md) gives the English meaning of every button.

## 🖥 Self-host on a VPS

```bash
git clone https://github.com/uraibox/ur-ai-box.git
cd ur-ai-box/deploy
docker compose up -d        # → http://<server-ip>:8080
```

Full guide (Docker + Nginx, Caddy with automatic HTTPS, access control): **[docs/en/DEPLOY.md](docs/en/DEPLOY.md)**

## 📚 Documentation

| Document | Contents |
|---|---|
| [docs/en/USER-GUIDE.md](docs/en/USER-GUIDE.md) | Using Chat, Video, Slide and the API settings |
| [docs/en/DEPLOY.md](docs/en/DEPLOY.md) | Hosting on a VPS or a local server |
| [docs/en/ARCHITECTURE.md](docs/en/ARCHITECTURE.md) | How it works, where data is stored, backend roadmap |
| [CHANGELOG.md](CHANGELOG.md) | Release history |

## 🔒 Privacy & security — where is my data?

| What | Where |
|---|---|
| API keys & settings | Your browser (`localStorage`) |
| Chat history, decks, video list, usage | Your browser (`localStorage`) |
| Video files & uploaded assets | Your browser (`IndexedDB`) |
| Prompts | Sent directly from your browser to the AI platform you chose |

- API keys are **never sent to the server that hosts UR AI BOX.**
- No external fonts, trackers or analytics: the page makes no requests except to the AI platforms you configure.
- Clearing your browser's site data deletes everything — export first (Markdown, MP4, PPTX).
- Anyone with access to your browser profile can read the stored keys. Use a personal browser profile and, when hosting for a team, restrict access (password/VPN) — see the deploy guide.

## 🧰 Requirements

- A modern browser: latest Chrome, Edge or Brave (needed for MP4 recording).
- An API key from at least one AI platform. Non-AI features (import/export, text & graphics video from a hand-written script) work without a key.

## 📦 Third-party libraries (embedded in `index.html`)

[marked](https://github.com/markedjs/marked) (MIT) · [DOMPurify](https://github.com/cure53/DOMPurify) (Apache-2.0 / MPL-2.0) · [KaTeX](https://github.com/KaTeX/KaTeX) (MIT) · [PptxGenJS](https://github.com/gitbrent/PptxGenJS) (MIT) · [JSZip](https://github.com/Stuk/jszip) (MIT / GPLv3)

## 📄 License

[MIT](LICENSE) — free to use, modify and share, including commercially, as long as the copyright notice is kept. Third-party libraries keep their own licenses.
