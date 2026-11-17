# mon_victoriametrics

Diese Rolle installiert VictoriaMetrics (Single-Node) als zentralen Scraper und Metrik-Speicher. Ausgerollt wird sie über `monitoring.yml` auf die Hosts der Gruppe "monitoring".

Das Release wird von GitHub geladen und gegen die veröffentlichte SHA256-Checksumme geprüft. Danach wird es unter `/opt/victoriametrics/<version>` entpackt und nach `/usr/local/bin/victoria-metrics` verlinkt. VictoriaMetrics lauscht nur auf `127.0.0.1:8428`.

## Scrape-Ziele
Die Ziele werden aus dem Inventory erzeugt. Jeder Job in `scrape_jobs` nennt die Inventory-Gruppen, deren Hosts den passenden Exporter haben. Diese Gruppen sollten zu den Playbooks passen, in denen der Exporter ausgerollt wird.

- Ziel: `mon_proxy.fqdn` des Hosts, sonst `inventory_hostname`
- Label `host`: `inventory_hostname`
- Label `groups`: alle Inventory-Gruppen des Hosts, z.B. `,asrouter,fra,`

Abfrage nach Gruppe, z.B.:
```
node_load1{groups=~".*,fra,.*"}
```

## Konfiguration
Die Konfiguration erfolgt durch die Variable "mon_victoriametrics", alle Keys mit Defaults stehen in `defaults/main.yml`.

Der Scrape-User kommt aus `mon_scrape_user` in `group_vars/all`, das Passwort aus `passwords.monitoring.scrape_password` in der `passwords.yml` (siehe mon_proxy).

Beispiel: node_exporter zusätzlich auf den common-Servern scrapen:
```
mon_victoriametrics:
  scrape_jobs:
    - name: node
      path: /node/metrics
      groups: [asrouter, common]
    - name: bird
      path: /bird/metrics
      groups: [asrouter]
```
`scrape_jobs` wird als Ganzes ersetzt, daher alle Jobs angeben.
