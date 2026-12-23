---
unattended_upgrades:
  enabled: false	#Updates erstmal nur auf den A-Routern testen um zu sehen ob es kaputt geht.

hostname_short: "40c3"

#Prefix V4: 217.70.1.192/26

as_router_id: "217.70.1.193"

# Nur AS-Interfaces in BIRD "direct" - eno1 (vrf-hoster) darf NICHT ins iBGP,
# sonst wird das Underlay (Tunnel-Endpunkt) ueber den Tunnel selbst geroutet.
direct_interfaces:
  - "as-lo"

# Temporaerer AS-Router: keine Tunnel/Sessions zu den Gateways,
# nur iBGP per GRE6 zu den AS-Routern (Underlay ueber vrf-hoster).
as_tunnel_endpoints_enabled: false

# 40c3 ist kein Route-Reflector: iBGP-Routen nicht zwischen den AS-Routern spiegeln
as_ibgp_rr_client: false

# Kein BFD auf den iBGP-Tunneln: RTT ueber das Underlay teils > 500 ms (BFD-Timeout)
as_ibgp_bfd: false


as_v4:
  router_prefsrc: "217.70.1.193"
  ibgp_direct_dict:
    "fra-a":
      source: "10.254.40.1"
      address: "10.254.40.0"
      interface: "ibgp-fra-a"
    "fra-b":
      source: "10.254.40.3"
      address: "10.254.40.2"
      interface: "ibgp-fra-b"
    "ber-a":
      source: "10.254.40.5"
      address: "10.254.40.4"
      interface: "ibgp-ber-a"
    "ber-b":
      source: "10.254.40.7"
      address: "10.254.40.6"
      interface: "ibgp-ber-b"


as_v6:
  as_prefix_host_spec: "2a14:440:4000::/36"
  router_prefsrc: "2a14:440:4100::1"
  # Uplink-IPv6 auf eno1 (vrf-hoster), NICHT aus dem eigenen AS-Prefix!
  tunnel_source: "2a14:440:1:1:96c6:91ff:fe16:5ac6"   # vorlaeufig (FFMS-Netz), im Zielnetz anpassen
  ibgp_direct_dict:
    "fra-a":
      source: "fe80::40c3:1"
      address: "fe80::40c3:0"
      interface: "ibgp-fra-a"
    "fra-b":
      source: "fe80::40c3:3"
      address: "fe80::40c3:2"
      interface: "ibgp-fra-b"
    "ber-a":
      source: "fe80::40c3:5"
      address: "fe80::40c3:4"
      interface: "ibgp-ber-a"
    "ber-b":
      source: "fe80::40c3:7"
      address: "fe80::40c3:6"
      interface: "ibgp-ber-b"


# GRE6-Tunnel fuer iBGP zu den AS-Routern
as_ibgp_gre_tunnels:
  "fra-a":
    local: "{{ as_v6.tunnel_source }}"
    remote: "2a14:440:2100::1"
    address_v4: "10.254.40.1/31"
    address_v6: "fe80::40c3:1/64"
    mtu: 1280
    dev: "vrf-hoster"
    peer_v6: "fe80::40c3:0"
    advmss: 1100   # IPv6 kann nicht unter 1280 PMTU, Underlay schafft nur 1280
  "fra-b":
    local: "{{ as_v6.tunnel_source }}"
    remote: "2a14:440:2200::1"
    address_v4: "10.254.40.3/31"
    address_v6: "fe80::40c3:3/64"
    mtu: 1280
    dev: "vrf-hoster"
    peer_v6: "fe80::40c3:2"
    advmss: 1100   # IPv6 kann nicht unter 1280 PMTU, Underlay schafft nur 1280
  "ber-a":
    local: "{{ as_v6.tunnel_source }}"
    remote: "2a14:440:1100::1"
    address_v4: "10.254.40.5/31"
    address_v6: "fe80::40c3:5/64"
    mtu: 1280
    dev: "vrf-hoster"
    peer_v6: "fe80::40c3:4"
    advmss: 1100   # IPv6 kann nicht unter 1280 PMTU, Underlay schafft nur 1280
  "ber-b":
    local: "{{ as_v6.tunnel_source }}"
    remote: "2a14:440:1200::1"
    address_v4: "10.254.40.7/31"
    address_v6: "fe80::40c3:7/64"
    mtu: 1280
    dev: "vrf-hoster"
    peer_v6: "fe80::40c3:6"
    advmss: 1100   # IPv6 kann nicht unter 1280 PMTU, Underlay schafft nur 1280
