#!/bin/bash
# Muteny for a small box, such as a Raspberry Pi. Run it again at any time to repair or update.
#   curl -fsSL https://raw.githubusercontent.com/muteny/muteny/main/install-box.sh | sudo bash
set -euo pipefail
FEED=${MUTENY_FEED:-https://raw.githubusercontent.com/muteny/muteny/main/latest.json}
TO=/opt/muteny; DATA=/var/lib/muteny
say() { printf '\n\033[1m%s\033[0m\n' "$*"; }
[ "$(id -u)" = 0 ] || { echo "Run this with sudo."; exit 1; }
case "$(uname -m)" in aarch64|x86_64) ;; *) echo "This needs a 64-bit system. In Raspberry Pi Imager, choose Raspberry Pi OS Lite (64-bit)."; exit 1;; esac

say "1 of 4  Getting the basics (a few minutes)"
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq python3 python3-venv ca-certificates curl avahi-daemon alsa-utils ffmpeg >/dev/null

say "2 of 4  Getting Muteny"
id muteny >/dev/null 2>&1 || useradd --system --home-dir "$DATA" --shell /usr/sbin/nologin muteny
usermod -aG audio muteny                  # to hear the TV through a USB sound adapter, if there is one
mkdir -p "$TO/app" "$DATA"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$FEED" -o "$T/latest.json"
read -r URL SUM < <(python3 -c 'import json,sys; b=json.load(open(sys.argv[1]))["box"]; print(b["url"], b["sha256"])' "$T/latest.json")
curl -fsSL "$URL" -o "$T/box.zip"
echo "$SUM  $T/box.zip" | sha256sum -c --quiet || { echo "The download was damaged. Try again."; exit 1; }
python3 -c 'import sys,zipfile; zipfile.ZipFile(sys.argv[1]).extractall(sys.argv[2])' "$T/box.zip" "$T/app"
cp "$T"/app/* "$TO/app/"
rm -rf "$TO/app/trying" "$TO/app/before" "$TO/app/skipped-update"

say "3 of 4  Setting it up"
[ -x "$TO/venv/bin/python" ] || python3 -m venv "$TO/venv"
"$TO/venv/bin/pip" install -q --disable-pip-version-check --no-cache-dir aiohttp "aiowebostv==2.1.0" numpy pillow segno
# reads ad labels in apps other than YouTube TV. Muteny works without it.
"$TO/venv/bin/pip" install -q --disable-pip-version-check --no-cache-dir rapidocr onnxruntime || echo "Skipped the word reader. YouTube TV still works."
chown -R muteny: "$TO/app" "$TO/venv" "$DATA"
cat > /etc/systemd/system/muteny.service <<'S'
[Unit]
Description=Muteny
After=network-online.target
Wants=network-online.target
[Service]
User=muteny
Environment=MUTENY_HEADLESS=1 MUTENY_HOME=/var/lib/muteny PYTHONUNBUFFERED=1
ExecStart=/opt/muteny/venv/bin/python /opt/muteny/app/start.py
Restart=always
RestartSec=3
TimeoutStopSec=20
NoNewPrivileges=true
ProtectSystem=strict
ReadWritePaths=/var/lib/muteny /opt/muteny
ProtectHome=true
PrivateTmp=true
[Install]
WantedBy=multi-user.target
S

say "4 of 4  Starting"
systemctl daemon-reload
systemctl enable -q muteny
systemctl restart muteny
for _ in $(seq 40); do curl -fsS http://127.0.0.1:8791/api/hello >/dev/null 2>&1 && UP=1 && break; sleep 1; done
[ "${UP:-}" ] || { echo "It didn't start. This may say why:"; journalctl -u muteny -n 20 --no-pager; exit 1; }
say "Muteny is running and will start by itself from now on."
echo "On your phone, open Muteny, then Settings, then \"Runs on\", and choose this box."
echo "From a browser: http://$(hostname).local:8791 or http://$(hostname -I | cut -d' ' -f1):8791"
