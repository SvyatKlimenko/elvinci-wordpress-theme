# wp-simple-blog-app

Custom WordPress theme **elvinci**: a news/blog site with a hero slider and a posts grid built as ACF Pro blocks, SCSS + webpack build.

The repository holds only my code (the theme) plus everything needed to run it: Docker Compose, a demo database and demo media. WordPress core and plugins are installed at setup time.

## Run locally or on a server

Requirements: Docker with Compose.

```bash
cp .env.example .env      # set passwords, WP_URL and ACF_PRO_KEY
./scripts/setup.sh        # starts containers, imports demo data, installs plugins
```

Open `WP_URL` (default http://localhost:8080). Admin: `WP_URL/wp-admin` with `WP_ADMIN_USER` / `WP_ADMIN_PASSWORD` from `.env`.

- **ACF Pro** is a paid plugin and is not stored here. Put your license key in `ACF_PRO_KEY`; `setup.sh` downloads it from ACF's official endpoint. Without a key the site still runs, but the ACF blocks and the options page are hidden.
- `seed/database.sql` is a sanitized demo database (no real users or emails). It is imported automatically the first time the database volume is created. To start over: `docker compose down -v && ./scripts/setup.sh`.
- On a server, put a reverse proxy with HTTPS (Caddy, Nginx, Traefik) in front of `WP_PORT` and set `WP_URL` to the public address before running `setup.sh`.

## Theme development

```bash
cd wp-content/themes/elvinci
npm install
npm run start   # watch
npm run build   # production assets into assets/
```

Compiled assets are committed in `assets/`, so the site works without a Node build.

## Structure

```
docker-compose.yml        WordPress + MariaDB + WP-CLI
.env.example              settings (copy to .env, never commit .env)
scripts/setup.sh          one-command setup, safe to re-run
seed/database.sql         demo content
seed/uploads/             demo images
wp-content/themes/elvinci theme source
```
