---
unattended_upgrades:
  enabled: false	#Updates erstmal nur auf den A-Routern testen um zu sehen ob es kaputt geht.

hostname_short: "fra-b"

as_router_id: "217.70.1.177"

direct_interfaces:
  - "br-vms"

as_v4:
  cix_local_address: "185.1.74.58"
  router_prefsrc: "217.70.1.177"
  gre_tunnel_transfer_network: "100.127.12.0/22"
  ibgp_cix_address_dict:
    "ber-a":
      source: "10.254.0.12"
      address: "10.254.0.1"
    "ber-b":
      source: "10.254.0.12"
      address: "10.254.0.2"

  ibgp_direct_dict:
    "fra-a":
      source: "10.254.1.2"
      address: "10.254.1.1"
    "40c3":   # temporaer, nach dem Event entfernen
      source: "10.254.40.2"
      address: "10.254.40.3"
      interface: "ibgp-40c3"

  ebgp_cix:
    "rs01":
      address: "185.1.74.1"
      as: "57555"
      password: "{{ passwords.bgp.fra_b.cix_rs }}"
    "rs02":
      address: "185.1.74.2"
      as: "57555"
      password: "{{ passwords.bgp.fra_b.cix_rs }}"

as_v6:
  cix_local_address: "2001:7f8:a5::20:9894:4"
  as_prefix_host_spec: "2a14:440:2000::/36"
  router_prefsrc: "2a14:440:2200::1"
  tunnel_source: "2a14:440:2200::1"
  gre_tunnel_transfer_network: "2a14:440:0:4::/64"
  ibgp_cix_address_dict:
    "ber-a":
      source: "fe80::12"
      address: "fe80::1"
      interface: "cix-xcon-ffi"
    "ber-b":
      source: "fe80::12"
      address: "fe80::2"
      interface: "cix-xcon-ffi"

  ibgp_direct_dict:
    "fra-a":
      source: "fe80::2"
      address: "fe80::1"
      interface: "ens1f0np0"
    "40c3":   # temporaer, nach dem Event entfernen
      source: "fe80::40c3:2"
      address: "fe80::40c3:3"
      interface: "ibgp-40c3"

  ebgp_cix:
    "rs01":
      address: "2001:7f8:a5::5:7555:1"
      as: "57555"
      password: "{{ passwords.bgp.fra_b.cix_rs }}"
    "rs02":
      address: "2001:7f8:a5::5:7555:2"
      as: "57555"
      password: "{{ passwords.bgp.fra_b.cix_rs }}"

  ebgp_lg:
    "bgptools":
      description: "bgp.tools Looking Glass"
      source: "2a14:440:2200::1"
      address: "2a0c:2f07:9459::b14"
      as: "212232"
    "bgp_he_net":
      description: "he.net Looking Glass"
      source: "2a14:440:2200::1"
      address: "2600:7000:1000::13"
      as: "393338"
    "bgp_ffi_lg":
      description: "FFI Fernglas Looking Glass"
      source: "2a14:440:2200::1"
      address: "2a02:1799:9::151 port 1179"
      as: "209894"


# GRE6-Tunnel fuer iBGP zu AS-Routern ohne Direktverbindung
as_ibgp_gre_tunnels:
  "40c3":   # temporaer, nach dem Event entfernen
    local: "2a14:440:2200::1"
    remote: "2a14:440:1:1:96c6:91ff:fe16:5ac6"   # = as_v6.tunnel_source von 40c3, vorlaeufig
    address_v4: "10.254.40.2/31"
    address_v6: "fe80::40c3:2/64"
    mtu: 1280
