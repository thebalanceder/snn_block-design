create_ip -name snn_top_wrapper -directory [get_fileset "sources_1"] -force
set_property  "1.0" [get_property IP_VERSION [get_ips snn_top_wrapper]]
update_ip_catalog -rebuild
