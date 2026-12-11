#!/usr/bin/env bash
# One-time setup (safe to re-run): start containers, copy demo media,
# install plugins, point the database at WP_URL and set the admin login.
set -euo pipefail
export MSYS_NO_PATHCONV=1  # Git Bash on Windows: keep container paths as-is
cd "$(dirname "$0")/.."
[ -f .env ] || { echo "Create .env from .env.example first"; exit 1; }
set -a; . ./.env; set +a

mkdir -p wp-content/uploads
cp -rn seed/uploads/. wp-content/uploads/ 2>/dev/null || true

docker compose up -d
wp() { docker compose run --rm -T wpcli wp "$@"; }

echo "Waiting for WordPress files..."
for i in $(seq 1 60); do
  docker compose exec -T wordpress test -f /var/www/html/wp-includes/version.php && break
  sleep 2
done
docker compose exec -T wordpress chown -R www-data:www-data /var/www/html/wp-content/uploads

SEED_URL="http://localhost:8080"
if [ "$WP_URL" != "$SEED_URL" ]; then
  wp search-replace "$SEED_URL" "$WP_URL" --all-tables --skip-columns=guid --quiet
fi

wp plugin install svg-support --activate --quiet || true
if [ -n "${ACF_PRO_KEY:-}" ]; then
  wp plugin install "https://connect.advancedcustomfields.com/v2/plugins/download?p=pro&k=${ACF_PRO_KEY}" --activate --force --quiet
else
  echo "ACF_PRO_KEY is empty: ACF Pro not installed, theme blocks will be inactive."
fi

wp core update-db --quiet
wp theme activate elvinci --quiet
# The admin e-mail must be unique in WordPress: if another account (for example the seeded
# "admin", ID 1) already uses it, that account gets a placeholder address first.
email_owner="$(wp user get "$WP_ADMIN_EMAIL" --field=user_login 2>/dev/null || true)"
if [ -n "$email_owner" ] && [ "$email_owner" != "$WP_ADMIN_USER" ]; then
  echo "E-mail $WP_ADMIN_EMAIL belongs to '$email_owner': moving that account to ${email_owner}@example.invalid"
  wp user update "$email_owner" --user_email="${email_owner}@example.invalid" --skip-email --quiet
fi
if wp user get "$WP_ADMIN_USER" --field=ID >/dev/null 2>&1; then
  wp user update "$WP_ADMIN_USER" --user_pass="$WP_ADMIN_PASSWORD" --user_email="$WP_ADMIN_EMAIL" --skip-email --quiet
else
  wp user create "$WP_ADMIN_USER" "$WP_ADMIN_EMAIL" --role=administrator --user_pass="$WP_ADMIN_PASSWORD" --quiet
fi
wp option update admin_email "$WP_ADMIN_EMAIL" --quiet
# The seeded "admin" account (ID 1) must not keep its old password if you chose another admin name.
if [ "$WP_ADMIN_USER" != "admin" ] && wp user get 1 --field=ID >/dev/null 2>&1; then
  wp user update 1 --user_pass="$(head -c 24 /dev/urandom | base64)" --quiet
fi
# Rebuild thumbnail sizes for the demo images (only the originals are stored in seed/uploads).
wp media regenerate --yes --quiet || true
wp rewrite structure '/%postname%/' --hard --quiet || true
wp cache flush --quiet || true
echo "Done: $WP_URL  (admin: $WP_URL/wp-admin)"
