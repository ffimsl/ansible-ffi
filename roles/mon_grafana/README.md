# mon_grafana

Diese Rolle installiert Grafana aus dem offiziellen Repository (apt.grafana.com) auf dem Monitoring-Server. Ausgerollt wird sie über `monitoring.yml`.

Grafana lauscht nur auf `127.0.0.1:3000`. Nach außen geht es über Caddy (Rolle caddy, `sites.d/grafana.caddy`) unter `https://<domain>/`, Standard ist `inventory_hostname`.

Provisioniert werden:
- Datenquelle **VictoriaMetrics** (uid `victoriametrics`), URL und Scrape-Intervall aus mon_victoriametrics
- Ordner **Monitoring** mit den Dashboards
  - **Node Exporter Full** (grafana.com, ID 1860), feste Revision mit SHA256-Prüfsumme
  - **BIRD** (`files/dashboards/bird.json`): BGP-Sessions, Prefixe, Updates, RPKI, BFD
  - **Netzwerk-Map AS-Router** (`templates/network-map.json.j2`): Traffic an den Austauschpunkten, darunter Router, Verbindungen und Traffic als SVG (Panel "Business Text", Plugin marcusolsson-dynamictext-panel)

Die Dashboards sind schreibgeschützt, Änderungen gehören ins Repo. Grafana liest geänderte Dateien selbst neu ein.

## Netzwerk-Map
Die Map wird beim Rollout aus den host_vars der Router in `network_map.group` (Standard `asrouter`) erzeugt:
- direkte Verbindungen im Standort aus `as_v6.ibgp_direct_dict` (Interface pro Gegenstelle), jede nur einmal
- PNI zwischen den Standorten aus dem Interface in `as_v6.ibgp_cix_address_dict`. Die Router eines Standorts laufen in einem Punkt zusammen, in der Mitte steht der PNI (`network_map.pni_name`) mit der Summe je Richtung.
- Peering-LANs nach außen, wenn `as_v4.<key>_local_address` gesetzt ist (`network_map.peering_lans`, neue IXe dort ergänzen)

Jede Verbindung besteht aus zwei Pfeilen, einer je Richtung, mit dem Traffic daneben. Die Farbe zeigt die Auslastung des physischen Ports darunter, den sich alle VLANs teilen. Bei einem Ratelimit (`capacity_bps`, z.B. BCIX 2 Gbit/s) und beim PNI (`pni_capacity_bps`) gilt stattdessen diese Kapazität. Router-Symbol rot = BIRD läuft nicht. `network_map.sites` ordnet Inventory-Gruppen den Standortnamen zu.

Das SVG baut ein Script im Panel "Business Text" im Browser aus dem von Ansible erzeugten Layout. Es hat eine feste Größe und wird wie ein Bild auf das Panel skaliert.

## Login per uffd (OIDC)
Die Einstellungen entsprechen grafana.freifunk-muensterland.de, der uffd-Client `grafana` wird mitbenutzt. In uffd muss beim Client zusätzlich diese Redirect-URI eingetragen sein:
```
https://<domain>/login/generic_oauth
```
Rollen aus den uffd-Gruppen:

| uffd-Gruppe      | Grafana-Rolle |
|------------------|---------------|
| `grafana_admin`  | Server-Admin  |
| `grafana_editor` | Editor        |
| alle anderen     | Viewer        |

Das lokale Login-Formular ist abgeschaltet (`disable_login_form`). Der lokale Admin bleibt als Notzugang. Für einen Login dort vorübergehend `mon_grafana.disable_login_form: false` setzen.

## Mail
Versand über dasselbe Postfach wie grafana.freifunk-muensterland.de (`alert@freifunk-muensterland.de` über `mail.freifunk-muensterland.de:587`).

## Konfiguration
Die Konfiguration erfolgt durch die Variable "mon_grafana", alle Keys mit Defaults stehen in `defaults/main.yml`.

Secrets in der `passwords.yml`:
```
passwords:
  grafana:
    admin_password: "..."       # lokaler Admin, wird nur beim ersten Start gesetzt
    oidc_client_secret: "..."   # Secret des uffd-Clients "grafana"
    smtp_password: "..."        # Postfach alert@freifunk-muensterland.de
```

Update von Node Exporter Full: `node_exporter_full_revision` und `node_exporter_full_sha256` in `defaults/main.yml` anpassen.

Das BIRD-Dashboard wird mit einem Skript erzeugt und als JSON abgelegt. Kleine Änderungen können direkt im JSON erfolgen, größere am besten in Grafana bauen und das JSON exportieren.
