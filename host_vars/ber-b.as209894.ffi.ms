---
unattended_upgrades:
  enabled: false	#Updates erstmal nur auf den A-Routern testen um zu sehen ob es kaputt geht.

hostname_short: "ber-b"

as_router_id: "217.70.1.145"

direct_interfaces:
  - "br-vms"

as_v4:
  router_prefsrc: "217.70.1.145"
  gre_tunnel_transfer_network: "100.127.4.0/22"
  ibgp_cix_address_dict:
    "fra-a":
      source: "10.254.0.2"
      address: "10.254.0.11"
    "fra-b":
      source: "10.254.0.2"
      address: "10.254.0.12"

  ibgp_direct_dict:
    "ber-a":
      source: "10.254.2.2"
      address: "10.254.2.1"
    "40c3":   # temporaer, nach dem Event entfernen
      source: "10.254.40.6"
      address: "10.254.40.7"
      interface: "ibgp-40c3"

  cix_local_address: "185.1.74.57"
  ebgp_cix:
    "rs01":
      address: "185.1.74.1"
      as: "57555"
      password: "{{ passwords.bgp.ber_b.cix_rs }}"
    "rs02":
      address: "185.1.74.2"
      as: "57555"
      password: "{{ passwords.bgp.ber_b.cix_rs }}"
    "wobcom":
      address: "185.1.74.45"
      as: "9136"

  bcix_local_address: "193.178.185.205"
  ebgp_bcix:
    "rs01":
      address: "193.178.185.5"
      as: "16374"
      password: "{{ passwords.bgp.ber_b.bcix_rs }}"
    "rs02":
      address: "193.178.185.6"
      as: "16374"
      password: "{{ passwords.bgp.ber_b.bcix_rs }}"
    "globalnoc":
      address: "193.178.185.90"
      as: "25220"
      max_pref: "50"
    "apple1":
      address: "193.178.185.19"
      as: "714"
      max_pref: "10000"
    "apple2":
      address: "193.178.185.24"
      as: "714"
      max_pref: "10000"
    "henet":
      address: "193.178.185.34"
      as: "6939"
      max_pref: "215000"
    "cloudflare":
      address: "193.178.185.17"
      as: "13335"
      max_pref: "80000"
    "meta1":
      address: "193.178.185.117"
      as: "32934"
      max_pref: "100"
    "meta2":
      address: "193.178.185.118"
      as: "32934"
      max_pref: "100"
    "aws1":
      address: "193.178.185.95"
      as: "16509"
      max_pref: "16000"
    "aws2":
      address: "193.178.185.195"
      as: "16509"
      max_pref: "16000"
    "netflix":
      address: "193.178.185.80"
      as: "2906"
      max_pref: "250"
    "zayo6461":
      address: "193.178.185.198"
      as: "6461"
      max_pref: "250000"
      import_filter: "zayo_in"
    "zayo8218":
      address: "193.178.185.202"
      as: "8218"
      max_pref: "5000"
      import_filter: "zayo_in"

as_v6:
  as_prefix_host_spec: "2a14:440:1000::/36"
  router_prefsrc: "2a14:440:1200::1"
  tunnel_source: "2a14:440:1200::1"
  gre_tunnel_transfer_network: "2a14:440:0:2::/64"
  ibgp_cix_address_dict:
    "fra-a":
      source: "fe80::2"
      address: "fe80::11"
      interface: "cix-xcon-ffi"
    "fra-b":
      source: "fe80::2"
      address: "fe80::12"
      interface: "cix-xcon-ffi"

  ibgp_direct_dict:
    "ber-a":
      source: "fe80::2"
      address: "fe80::1"
      interface: "eno1"
    "40c3":   # temporaer, nach dem Event entfernen
      source: "fe80::40c3:6"
      address: "fe80::40c3:7"
      interface: "ibgp-40c3"

  cix_local_address: "2001:7f8:a5::20:9894:3"
  ebgp_cix:
    "rs01":
      address: "2001:7f8:a5::5:7555:1"
      as: "57555"
      password: "{{ passwords.bgp.ber_b.cix_rs }}"
    "rs02":
      address: "2001:7f8:a5::5:7555:2"
      as: "57555"
      password: "{{ passwords.bgp.ber_b.cix_rs }}"
    "wobcom":
      address: "2001:7f8:a5::9136:1"
      as: "9136"

  bcix_local_address: "2001:7f8:19:1:0:3:33e6:1"
  ebgp_bcix:
    "rs01":
      address: "2001:7f8:19:1::3ff6:5"
      as: "16374"
      password: "{{ passwords.bgp.ber_b.bcix_rs }}"
    "rs02":
      address: "2001:7f8:19:1::3ff6:6"
      as: "16374"
      password: "{{ passwords.bgp.ber_b.bcix_rs }}"
    "globalnoc":
      address: "2001:7f8:19:1::6284:1"
      as: "25220"
      max_pref: "10"
    "apple1":
      address: "2001:7f8:19:1::2ca:1"
      as: "714"
      max_pref: "1000"
    "apple2":
      address: "2001:7f8:19:1::2ca:2"
      as: "714"
      max_pref: "1000"
    "henet":
      address: "2001:7f8:19:1::1b1b:1"
      as: "6939"
      max_pref: "237000"
    "cloudflare":
      address: "2001:7f8:19:1::3417:1"
      as: "13335"
      max_pref: "30000"
    "meta1":
      address: "2001:7f8:19:1::80a6:1"
      as: "32934"
      max_pref: "100"
    "meta2":
      address: "2001:7f8:19:1::80a6:2"
      as: "32934"
      max_pref: "100"
    "aws1":
      address: "2001:7f8:19:1::407d:1"
      as: "16509"
      max_pref: "8000"
    "aws2":
      address: "2001:7f8:19:1::407d:2"
      as: "16509"
      max_pref: "8000"
    "netflix":
      address: "2001:7f8:19:1::b5a:1"
      as: "2906"
      max_pref: "250"
    "zayo6461":
      address: "2001:7f8:19:1::193d:1"
      as: "6461"
      max_pref: "60000"
      import_filter: "zayo_in"
    "zayo8218":
      address: "2001:7f8:19:1::201a:1"
      as: "8218"
      max_pref: "1000"
      import_filter: "zayo_in"

  ebgp_lg:
    "bgptools":
      description: "bgp.tools Looking Glass"
      source: "2a14:440:1200::1"
      address: "2a0c:2f07:9459::b19"
      as: "212232"
    "bgp_he_net":
      description: "he.net Looking Glass"
      source: "2a14:440:1200::1"
      address: "2600:7000:1000::12"
      as: "393338"
    "bgp_ffi_lg":
      description: "FFI Fernglas Looking Glass"
      source: "2a14:440:1200::1"
      address: "2a02:1799:9::151 port 1179"
      as: "209894"


# GRE6-Tunnel fuer iBGP zu AS-Routern ohne Direktverbindung
as_ibgp_gre_tunnels:
  "40c3":   # temporaer, nach dem Event entfernen
    local: "2a14:440:1200::1"
    remote: "2a14:440:1:1:96c6:91ff:fe16:5ac6"   # = as_v6.tunnel_source von 40c3, vorlaeufig
    address_v4: "10.254.40.6/31"
    address_v6: "fe80::40c3:6/64"
    mtu: 1280
