# UR AI BOX Architecture

## Overview

```
┌────────────────────────── User's browser ────────────────────────┐
│  index.html (single file)                                        │
│   ├─ 💬 Chat   ─┐                                                │
│   ├─ 🎬 Video  ─┼─► AI caller ─────────────────► AI platform     │
│   └─ 📊 Slide  ─┘   (OpenAI-compatible / Anthropic)  (user's     │
│                                                       API key)   │
│   Local rendering: Canvas + MediaRecorder (MP4 video),           │
│                    Web Audio (music & effects), PptxGenJS (.pptx)│
│                    JSZip (.xlsx), marked + KaTeX (Markdown, math)│
│   Storage:         localStorage (settings, history)              │
│                    IndexedDB (video files & assets)              │
└──────────────────────────────────────────────────────────────────┘
        ▲
        │ serves one static file only
┌───────┴────────┐
│ Server (Nginx/ │
│ Caddy/Python)  │
└────────────────┘
```

- **No backend.** The server only delivers `index.html`.
- **The heavy lifting is done by the AI platform** (writing scripts, generating images/video, speech). Waiting time is dominated by the network and the model.
- **Text & graphics video** is drawn on a Canvas and recorded in *real time* with the browser's built-in encoder (usually hardware-accelerated).

## Where data is stored (in the browser)

| Data | Location |
|---|---|
| AI platform settings & API keys | localStorage |
| Chat history, slide decks, video list, usage | localStorage |
| Rendered video files & assets (images/clips) | IndexedDB |

Clearing the site's data in the browser removes everything — export first if needed.

## Limits of the static version

1. AI platforms that block direct browser access (CORS) cannot be used.
2. API keys are managed per user, not centrally.
3. Long videos record in real time and need the tab to stay open.
4. No scheduled automation runs while the browser is closed.

## Roadmap: optional backend

A small server-side backend would add: a proxy to AI platforms (no CORS issues), central key storage, video rendering and stitching with **ffmpeg** (faster than real time, no open tab), and scheduled automation.

### Backend language options

| Criterion | Rust (Axum) | Node.js | Python (FastAPI) |
|---|---|---|---|
| Performance & memory | ⭐ Excellent, single binary | Good | Fair |
| Deployment | ⭐ One binary file | Needs Node | Needs Python + venv |
| Reuse existing JavaScript | ✗ Rewrite needed | ⭐ Directly | ✗ Rewrite needed |
| Development speed | Slower | ⭐ Fast | Fast |
| Video rendering (ffmpeg) | Same — ffmpeg does the work | Same | Same |

**Note:** the frontend stays JavaScript in the browser. Moving the frontend to Rust/WebAssembly would not make the app faster, because the heavy work happens on the AI platform and in the browser's built-in video encoder.
