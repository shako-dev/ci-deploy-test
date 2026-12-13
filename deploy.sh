#!/usr/bin/env bash
# The deploy of ci-deploy-test (a test of Shako's CI/CD): a page that shows the commit of this deploy, served on port
# 8080 by a systemd service of the user shako. The job of the deploy ends after this script; the service stays.
set -euo pipefail
site="$HOME/site"
mkdir -p "$site"
printf '<h1>ci-deploy-test</h1>\n<p>commit %s: %s</p>\n<p>deployed %s on %s</p>\n' \
  "$(git rev-parse --short HEAD)" "$(git log -1 --format=%s)" "$(date -u +%FT%TZ)" "$(hostname)" > "$site/index.html"
systemctl --user stop site 2>/dev/null || true
systemd-run --user --unit=site --collect python3 -m http.server 8080 --directory "$site"
echo "deployed $(git rev-parse --short HEAD) to $(hostname)"
