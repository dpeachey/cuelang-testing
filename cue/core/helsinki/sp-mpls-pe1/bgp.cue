package network

_host_vars: "sp-mpls-pe1": {
    bgp_peer_groups: [{
        name: "IXP-LINX"
        type: "external"
        bgp_neighbors: [
            {
                description: "Easynet LINX peering"
                name: "172.16.0.3"
                peer_as: 4589
            },
            {
                description: "Liberty Global LINX peering"
                name: "172.16.0.2"
                peer_as: 6830
            },
        ]
    }]
}
