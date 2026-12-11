# Elvinci: WordPress blog theme

Custom WordPress theme **Elvinci**: a news/blog site with a hero slider and a posts grid built as ACF Pro blocks, SCSS + webpack build.

**Stack:** WordPress 6.9, PHP 8.3, ACF Pro blocks, SCSS (Dart Sass), webpack 5, Swiper, Docker Compose.

The repository holds only my code (the theme) plus everything needed to run it: Docker Compose, a demo database and demo media. WordPress core and plugins are installed at setup time.

## Run locally or on a server

Requirements: Docker with Compose.

```bash
cp .env.example .env      # set passwords, WP_URL and ACF_PRO_KEY
./scripts/setup.sh        # starts containers, imports demo data, installs plugins
```

Open `WP_URL` (default http://localhost:8080). Admin: `WP_URL/wp-admin` with `WP_ADMIN_USER` / `WP_ADMIN_PASSWORD` from `.env`.

- **ACF Pro** is a paid plugin and is not stored here. Put your license key in `ACF_PRO_KEY`; `setup.sh` downloads it from ACF's official endpoint. Without a key the site still runs: the home page builds the same layout (featured slider, latest posts, topics) from the latest posts, and only the ACF options page is missing.
- `seed/database.sql` is a sanitized demo database (no real users or emails). It is imported automatically the first time the database volume is created. To start over: `docker compose down -v && ./scripts/setup.sh`.
- On a server, put a reverse proxy with HTTPS (Caddy, Nginx, Traefik) in front of `WP_PORT` and set `WP_URL` to the public address before running `setup.sh`.

## Theme development

```bash
cd wp-content/themes/elvinci
npm install
npm run start   # watch
npm run build   # production assets into assets/
npm run lint:css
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

## Design and admin pass (December 2026)

- **Home page** gets three more sections after the latest posts: an editor's pick (the newest sticky post, otherwise the longest recent story not already in the hero), one column per topic with a lead story and two more, and an "About the journal" band with live counts and an RSS link. They are built from native WordPress data, so they appear with or without ACF Pro.
- **Posts**: a reading progress bar, previous / next links, cards and sections that fade in once on scroll (off with reduced motion). The 404 page lists recent stories. The footer has an RSS link and the three newest posts.
- **wp-admin**: an "Editorial desk" dashboard widget (published, drafts, scheduled, words live, stories per topic, latest posts with covers, posts missing a cover, excerpt or tags), the welcome panel, news feed, Quick Draft and empty Site Health box removed, cover and reading-time columns in the posts list, a login screen in the journal's colours and a custom admin footer. All in `inc/admin.php`.

## Redesign (December 2026)

A magazine look: off-white page, bold uppercase Spartan headlines, cobalt category labels.

- Home: full-width featured slider (category, title, excerpt, author, date, reading time), "Latest posts" cards with square thumbnails, and a topics strip with categories and tags.
- The home page works without ACF Pro: it uses the ACF blocks when they are available and otherwise builds the same layout from the latest posts.
- New templates for single posts (wide cover, readable text column, tags, "More stories"), pages, archives and search with pagination, plus a custom search form.
- New header with the menu, search and a mobile panel (Escape closes it, `aria-expanded` is kept in sync). New footer with categories, an optional footer menu and the ACF socials.
- Swiper is bundled with the theme from npm instead of being loaded from a CDN. The slider changes only when the reader asks (arrows, dots, keyboard), so there is no moving content to pause.
- New demo photos for the posts, generated with Nano Banana 3 (Gemini) for this demo, and real English articles instead of lorem ipsum and German placeholders. The blog name, authors and stories are fictional.

## What was improved (December 2026)

- **Security:** all template output is escaped (`esc_html`, `esc_url`, `esc_attr`); SVG icons from the media library are sanitized with `wp_kses` and an SVG allowlist instead of being printed raw; theme icons are read from disk, not over HTTP.
- **Options page** now needs `manage_options` instead of a weaker capability.
- **Menu walker** rewritten: escaped titles and URLs, `aria-current` on the active item, removed code that read a menu item by index without checks.
- **Accessibility:** the burger and slider arrows are real `<button>` elements with labels; the 404 page has text and a link home; external social links use `rel="noopener"`.
- **Build:** moved from the deprecated `node-sass` to Dart Sass, updated webpack and loaders, modern Stylelint config; BrowserSync only runs in watch mode. The compiled CSS was compared rule by rule with the old one: same rules, only modern shorthands.
- **Cleanup:** removed debug helpers, the unused jQuery `noConflict` snippet and a stray `fonts.rar`; functions and classes use the `elvinci_` prefix; text domain loaded.
- **CI:** GitHub Actions runs `php -l`, Stylelint and a production build.

### QA pass (December 2026)

- **ACF:** the theme no longer declares `get_field()` stand-ins (installing ACF later would have crashed the site); it uses an `elvinci_field()` wrapper instead. The block layout is used only for a static front page that has blocks.
- **Accessibility:** one `h1` on every page (hidden site name on the home page); the mobile menu moves focus into the panel, makes the page behind it inert and closes after a link is chosen; the slider has keyboard support and no autoplay; the old smooth-scroll script that broke the skip link was removed.
- **Images:** thumbnails come from `get_the_post_thumbnail()` with `srcset`, the right size per place and `fetchpriority` on the first hero image; `setup.sh` regenerates the image sizes.
- **Content and SEO:** site title and tagline, English menu with real category links (links were `/#`), category archives titled with the name only, a theme favicon; comments are closed because the theme has no comment template.
- **Security:** `setup.sh` gives the seeded `admin` account a random password when you pick another admin name; the proxy headers in `docker-compose.yml` are meant for a reverse proxy on the same host (keep `WP_PORT` bound to `127.0.0.1` on a server).
- **Cleanup:** removed unused fonts (Poppins, `.ttf` files), images, helper functions and the theme's own `.env.example`; reading time counts words in any language. Theme version 2.0.0.

### Finishing pass (December 2026)

- **Content:** the seven demo articles are longer (about 220 to 370 words each) with headings, lists and quotes, and dated September to December 2026 so the blog does not look abandoned.
- **Images:** three more Nano Banana 3 photos (lake, writing desk, reading room), so every post has its own picture; all images have alt text.
- **Author box:** single posts end with a short author card (initials, name, bio) for the fictional author Mira Holm.
- **Cleanup:** the old logo, favicon and social icon files were removed from the seed uploads; the theme favicon is used instead.

Tested in Docker (WordPress 6.9, PHP 8.3, `display_errors` on): home, search and 404 pages render with no PHP notices. ACF blocks were not render-tested because ACF Pro needs a license key.
