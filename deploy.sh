#!/usr/bin/env bash
# The deploy of ci-deploy-test (a test of Shako's CI/CD): a page that shows the commit of this deploy, served on port
# 8080 by the systemd service site. The job of the deploy ends after this script; the service stays.
set -euo pipefail
site="$HOME/site"
mkdir -p "$site"
printf '<h1>ci-deploy-test</h1>\n<p>commit %s: %s</p>\n<p>deployed %s on %s</p>\n' \
  "$(git rev-parse --short HEAD)" "$(git log -1 --format=%s)" "$(date -u +%FT%TZ)" "$(hostname)" > "$site/index.html"
sudo tee /etc/systemd/system/site.service > /dev/null <<UNIT
[Unit]
Description=The page of ci-deploy-test
[Service]
User=shako
ExecStart=/usr/bin/python3 -m http.server 8080 --directory $site
Restart=always
[Install]
WantedBy=multi-user.target
UNIT
sudo systemctl daemon-reload
sudo systemctl enable --quiet site
sudo systemctl restart site
echo "deployed $(git rev-parse --short HEAD) to $(hostname)"
