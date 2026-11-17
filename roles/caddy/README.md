# caddy

Diese Rolle installiert Caddy aus dem offiziellen Repository (dl.cloudsmith.io) und verwaltet das zentrale `/etc/caddy/Caddyfile`.

Das Caddyfile enthält nur die globalen Optionen (ACME-Mail aus `orga.adminmail`) und importiert alle Dateien aus `/etc/caddy/sites.d/*.caddy`. Jede Rolle, die eine Site braucht, legt dort ihre eigene Datei ab, statt das Caddyfile zu überschreiben:

| Datei                          | Rolle                     |
|--------------------------------|---------------------------|
| `sites.d/domains.caddy`        | caddy (aus `caddy.domains`) |
| `sites.d/uffd.caddy`           | uffd                      |
| `sites.d/media-mirror.caddy`   | media-mirror              |
| `sites.d/metrics.caddy`        | mon_proxy                 |

Andere Rollen binden caddy per `meta/main.yml` (Abhängigkeit) oder `import_role` ein und nutzen danach `_caddy.sites_dir` sowie den Handler `reload caddy`.

## Konfiguration
Die Konfiguration erfolgt durch die Variable "caddy". Es müssen nur die abweichenden Keys gesetzt werden, alle Keys stehen mit Defaults in `defaults/main.yml`.

In `common.yml` wird die Rolle nur für Hosts eingebunden, bei denen "caddy" gesetzt ist. Als Abhängigkeit anderer Rollen läuft sie auch ohne "caddy".

Sites direkt aus den host_vars:
```
caddy:
  domains:
    - name: wiki.ffi.ms
      config: |
        encode gzip
        	reverse_proxy /* http://127.0.0.1:8080
```
