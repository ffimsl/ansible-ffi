# mon_bird_exporter

Diese Rolle installiert den bird_exporter (https://github.com/czerwonk/bird_exporter) und veröffentlicht ihn über mon_proxy unter `https://<fqdn>/bird/metrics`.

Installiert wird das Upstream-Release von GitHub, nicht das Debian-Paket `prometheus-bird-exporter`. Debian liefert nur Version 1.4.x, und die liest bei BIRD 3 die accepted-Zähler falsch (immer 0, Upstream-Issue #133, behoben ab 1.5.0). Ein vorhandenes Debian-Paket wird entfernt.

Das Release wird gegen die veröffentlichte SHA256-Checksumme geprüft. Danach wird es unter `/opt/bird_exporter/<version>` entpackt und nach `/usr/local/bin/bird_exporter` verlinkt. Es läuft als systemd-Dienst `bird_exporter` unter dem User `bird_exporter`.

Der Exporter liest den BIRD-Control-Socket `/run/bird/bird.ctl`. Dafür ist der User `bird_exporter` in der Gruppe `bird`. Ausgerollt wird die Rolle in `asrouter.yml`.

Für sinnvolle Uptime-Werte braucht BIRD `timeformat protocol iso long;` in der `bird.conf` (Rolle bird_as).

## Konfiguration
Die Konfiguration erfolgt durch die Variable "mon_bird_exporter", alle Keys mit Defaults stehen in `defaults/main.yml`.

Update auf eine neue Version: `version` in `defaults/main.yml` anheben. Alte Versionen bleiben unter `/opt/bird_exporter/` liegen.
