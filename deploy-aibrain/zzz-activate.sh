#!/usr/bin/env bash
set -euo pipefail
site=/etc/nginx/sites-enabled/huiyilu-only
gateway=/etc/nginx/sites-enabled/zzz-new-api
backup=/opt/zzz-new-api/nginx-backup-$(date +%Y%m%d%H%M%S)
mkdir -m 0700 "$backup"
cp -a "$site" "$gateway" "$backup/"
restore() {
  cp -a "$backup/huiyilu-only" "$site"
  cp -a "$backup/zzz-new-api" "$gateway"
  nginx -t && systemctl reload nginx
}
trap restore ERR
python3 - "$site" <<'PY'
import pathlib, sys
path = pathlib.Path(sys.argv[1])
config = path.read_text()
marker = '    location = /huiyilu { return 301 /huiyilu/; }'
addition = '    location = /zzz { return 302 https://zzz.aibrain.wiki/; }\n    location = /zzz/ { return 302 https://zzz.aibrain.wiki/; }\n\n'
if config.count(marker) != 1 or 'location = /zzz' in config:
    raise SystemExit('Unexpected nginx configuration; refusing to modify')
path.write_text(config.replace(marker, addition + marker, 1))
PY
install -m 0644 /tmp/zzz-live-codex.conf "$gateway"
nginx -t
systemctl reload nginx
trap - ERR
echo "Nginx configuration backup: $backup"
