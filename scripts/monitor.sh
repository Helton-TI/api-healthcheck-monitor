#!/usr/bin/env bash
# Monitora APIs REST e sites: status HTTP, tempo de resposta, DNS e validade do certificado TLS.
set -uo pipefail
ARQUIVO="${1:-urls.txt}"; LOG="${LOG:-monitor.log}"; falhas=0
while IFS= read -r url; do
  [ -z "$url" ] && continue
  host=$(echo "$url" | sed -E 's#https?://([^/]+).*#\1#')
  read -r code tempo <<<"$(curl -s -o /dev/null -w '%{http_code} %{time_total}' --max-time 10 "$url" || echo '000 0')"
  dns=$(getent hosts "$host" >/dev/null && echo ok || echo FALHA)
  cert="-"
  if [[ "$url" == https://* ]]; then
    fim=$(curl -sv --max-time 10 "$url" -o /dev/null 2>&1 | sed -n 's/.*expire date: //p' | head -1)
    [ -n "$fim" ] && cert=$(( ( $(date -d "$fim" +%s) - $(date +%s) ) / 86400 ))"d"
  fi
  linha="$(date '+%F %T') $url HTTP=$code tempo=${tempo}s DNS=$dns cert_expira_em=$cert"
  echo "$linha" | tee -a "$LOG"
  { [ "$code" -ge 200 ] && [ "$code" -lt 400 ]; } || falhas=$((falhas+1))
done < "$ARQUIVO"
exit "$falhas"
