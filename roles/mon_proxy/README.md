# mon_proxy

Diese Rolle stellt die Metriken eines Servers per HTTPS mit Basic-Auth bereit und wird von den Exporter-Rollen (mon_node_exporter, mon_bird_exporter) automatisch eingebunden.

Die Exporter lauschen nur auf 127.0.0.1. Caddy (Rolle caddy) legt eine Site `https://<fqdn>/` an, die alle Snippets aus `/etc/caddy/metrics.d/*.caddy` importiert. Jeder Exporter hängt sich dort unter einem eigenen Pfad ein, z.B. `/node/metrics` oder `/bird/metrics`. Alle anderen Pfade liefern 404.

Voraussetzungen:
- A/AAAA-Record für den FQDN, Caddy holt das Zertifikat per ACME.
- Port 80 und 443 sind erreichbar und nicht von einem anderen Dienst belegt.

## Konfiguration
Die Konfiguration erfolgt durch die Variable "mon_proxy", alle Keys mit Defaults stehen in `defaults/main.yml`.

- `fqdn`: Standard ist `inventory_hostname`. mon_victoriametrics scrapt ebenfalls diesen Wert.
- `user`: kommt aus `mon_scrape_user` in `group_vars/all` (Standard `prometheus`). Er steht bewusst nicht im Vault, weil Ansible Vault-Werte in jeder Ausgabe zensiert.
- `password_hash`: kommt aus der `passwords.yml`:
```
passwords:
  monitoring:
    scrape_password: "..."          # Klartext, für mon_victoriametrics
    scrape_password_hash: "$2b$..." # bcrypt-Hash desselben Passworts, für Caddy
```
Ein neuer Hash lässt sich mit `caddy hash-password` oder `mkpasswd -m bcrypt` erzeugen. Klartext und Hash müssen zusammenpassen.
