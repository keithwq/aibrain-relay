#!/usr/bin/env bash
set -euo pipefail
umask 077
root=/opt/zzz-new-api
if [ -e "$root" ] || docker container inspect zzz-new-api >/dev/null 2>&1; then
  echo 'Existing zzz deployment found; refusing to overwrite.' >&2
  exit 1
fi
install -d -m 0700 "$root" "$root/data" "$root/logs"
{
  printf 'SESSION_SECRET=%s\n' "$(openssl rand -hex 32)"
  printf '%s\n' 'SESSION_COOKIE_SECURE=true' 'SESSION_COOKIE_TRUSTED_URL=https://zzz.aibrain.wiki' 'TZ=Asia/Shanghai' 'DEFAULT_LANGUAGE=zh-CN'
} > "$root/runtime.env"
chmod 0600 "$root/runtime.env"
docker run -d --name zzz-new-api --restart unless-stopped \
  --memory 768m --cpus 1 \
  -p 127.0.0.1:13031:3000 \
  --env-file "$root/runtime.env" \
  -v "$root/data:/data" -v "$root/logs:/app/logs" \
  'calciumion/new-api@sha256:23e75ce025da34f2cbb9e5f232fb5ee8db511e01d9ccc600771cf9e2e53cec3f' \
  --log-dir /app/logs
