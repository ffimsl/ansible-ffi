# mon_node_exporter

Diese Rolle installiert den Prometheus node_exporter (Debian-Paket `prometheus-node-exporter`) und veröffentlicht ihn über mon_proxy unter `https://<fqdn>/node/metrics`.

Ausgerollt wird die Rolle im Playbook der jeweiligen Gruppe, z.B. in `asrouter.yml`. Die Gruppe muss dann auch in `mon_victoriametrics.scrape_jobs` beim Job "node" eingetragen sein.

## Konfiguration
Die Konfiguration erfolgt durch die Variable "mon_node_exporter", alle Keys mit Defaults stehen in `defaults/main.yml`.

Beispiel für zusätzliche Collector:
```
mon_node_exporter:
  extra_args:
    - "--collector.systemd"
```
