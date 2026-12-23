---
hostname_short: "ber-a"

as_router_id: "217.70.1.129"

direct_interfaces:
  - "br-vms"

as_v4:
  cix_local_address: "185.1.74.55"
  router_prefsrc: "217.70.1.129"
  gre_tunnel_transfer_network: "100.127.0.0/22"
  ibgp_cix_address_dict:
    "fra-a":
      source: "10.254.0.1"
      address: "10.254.0.11"
    "fra-b":
      source: "10.254.0.1"
      address: "10.254.0.12"

  ibgp_direct_dict:
    "ber-b":
      source: "10.254.2.1"
      address: "10.254.2.2"
    "40c3":   # temporaer, nach dem Event entfernen
      source: "10.254.40.4"
      address: "10.254.40.5"
      interface: "ibgp-40c3"

  ebgp_cix:
    "rs01":
      address: "185.1.74.1"
      as: "57555"
      password: "{{ passwords.bgp.ber_a.cix_rs }}"
    "rs02":
      address: "185.1.74.2"
      as: "57555"
      password: "{{ passwords.bgp.ber_a.cix_rs }}"
    "wobcom":
      address: "185.1.74.45"
      as: "9136"

as_v6:
  cix_local_address: "2001:7f8:a5::20:9894:2"
  as_prefix_host_spec: "2a14:440:1000::/36"
  router_prefsrc: "2a14:440:1100::1"
  tunnel_source: "2a14:440:1100::1"
  gre_tunnel_transfer_network: "2a14:440:0:1::/64"
  ibgp_cix_address_dict:
    "fra-a":
      source: "fe80::1"
      address: "fe80::11"
      interface: "cix-xcon-ffi"
    "fra-b":
      source: "fe80::1"
      address: "fe80::12"
      interface: "cix-xcon-ffi"

  ibgp_direct_dict:
    "ber-b":
      source: "fe80::1"
      address: "fe80::2"
      interface: "enp2s0f0np0"
    "40c3":   # temporaer, nach dem Event entfernen
      source: "fe80::40c3:4"
      address: "fe80::40c3:5"
      interface: "ibgp-40c3"

  ebgp_cix:
    "rs01":
      address: "2001:7f8:a5::5:7555:1"
      as: "57555"
      password: "{{ passwords.bgp.ber_a.cix_rs }}"
    "rs02":
      address: "2001:7f8:a5::5:7555:2"
      as: "57555"
      password: "{{ passwords.bgp.ber_a.cix_rs }}"
    "wobcom":
      address: "2001:7f8:a5::9136:1"
      as: "9136"

  ebgp_lg:
    "bgptools":
      description: "bgp.tools Looking Glass"
      source: "2a14:440:1100::1"
      address: "2a0c:2f07:9459::b11"
      as: "212232"
    "bgp_he_net":
      description: "he.net Looking Glass"
      source: "2a14:440:1100::1"
      address: "2600:7000:1000::14"
      as: "393338"
    "bgp_ffi_lg":
      description: "FFI Fernglas Looking Glass"
      source: "2a14:440:1100::1"
      address: "2a02:1799:9::151 port 1179"
      as: "209894"


# GRE6-Tunnel fuer iBGP zu AS-Routern ohne Direktverbindung
as_ibgp_gre_tunnels:
  "40c3":   # temporaer, nach dem Event entfernen
    local: "2a14:440:1100::1"
    remote: "2a14:440:1:1:96c6:91ff:fe16:5ac6"   # = as_v6.tunnel_source von 40c3, vorlaeufig
    address_v4: "10.254.40.4/31"
    address_v6: "fe80::40c3:4/64"
    mtu: 1280
