# Self-hosting UR AI BOX on a VPS or local server

UR AI BOX is **one static file** (`index.html`). The server only has to deliver that file — all AI work happens in the user's browser. No database, no backend runtime, no API keys on the server.

## Option A — Docker + Nginx (recommended)

Requires Docker and Docker Compose.

```bash
git clone https://github.com/RStudio-AI/ur-ai-box.git
cd ur-ai-box/deploy
docker compose up -d
```

Open `http://<server-ip>:8080`. Configuration: `deploy/docker-compose.yml` and `deploy/nginx.conf` (gzip, caching, security headers).

Update to the latest version:

```bash
cd ur-ai-box && git pull
docker compose -f deploy/docker-compose.yml restart
```

## Option B — Caddy (automatic HTTPS with a domain)

1. Point a domain (e.g. `studio.yourdomain.com`) at the server's IP.
2. Copy the repository to the server, e.g. `/opt/ur-ai-box`.
3. Use `deploy/Caddyfile`, replacing the domain and path.
4. `sudo systemctl reload caddy` — the HTTPS certificate is issued automatically.

## Option C — A computer on your local network (testing)

```bash
python3 -m http.server 8770 --bind 0.0.0.0
```

Open from another device: `http://<computer-ip>:8770/`. For regular use, prefer option A or B.

## Use HTTPS

Some browser features only work on **HTTPS** or `localhost`: rich clipboard copy, notifications, and saving Memory to a local file. Use option B, or put an HTTPS reverse proxy in front of option A.

## Restrict access

API keys live in each user's browser, so the server holds no secrets. It is still wise to limit who can open the app:

- **Nginx basic auth**: `htpasswd -c deploy/.htpasswd username`, then enable the `auth_basic` block in `deploy/nginx.conf` and the `.htpasswd` volume line in `docker-compose.yml`.
- **Caddy**: enable the `basicauth` block in `deploy/Caddyfile` (`caddy hash-password` creates the hash).
- Or keep it behind a VPN or internal network.

## Reaching AI platforms (CORS)

The browser calls the AI platform's API directly. Some platforms allow this, some do not. A *"Failed to fetch"* error means the platform refuses direct browser access — use another platform or gateway, or wait for the optional backend proxy (see [ARCHITECTURE.md](ARCHITECTURE.md)).

## Post-install checklist

- [ ] The page opens with no errors in the browser console (a 404 for `api/config` is expected in the static version)
- [ ] ⚙ Pengaturan AI → Tes koneksi succeeds
- [ ] 🎬 Video → Text & graphics style produces an MP4
- [ ] 📊 Slide → ⬇ .pptx downloads and opens in PowerPoint / LibreOffice / Google Slides
- [ ] HTTPS is on and access is restricted
