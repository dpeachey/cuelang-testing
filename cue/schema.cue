package network

import (
	"net"
)

_global_vars: {
    bgp_asn: >=1 & <=65535
}

_host_vars: [Hostname=_]: {
    hostname: Hostname
    platform: string
	bgp_peer_groups: [...{
		name: string
		type: "external" | "internal"
        bgp_neighbors: _bgp_neighbors
	}]
}

_bgp_neighbors: [...{
    description: string
    name: net.IPv4 & string
    peer_as: >=1 & <=4294967295
}]
