# Monitor de APIs REST e Certificados

Script Shell que verifica uma lista de URLs/APIs REST e registra em log:
- status HTTP e tempo de resposta;
- resolução DNS do host;
- dias restantes até o certificado TLS expirar.

## Uso
```bash
bash scripts/monitor.sh urls.txt
```
Saída de exemplo:
```
2026-12-24 21:30:00 https://api.github.com HTTP=200 tempo=0.42s DNS=ok cert_expira_em=180d
```
O código de saída é o número de falhas — serve para agendar no cron e alertar quando algo cair.

## Tecnologias
Shell Script, curl, OpenSSL, DNS, HTTP/HTTPS, análise de logs.
