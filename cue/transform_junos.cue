package network

_junos_config: {
    _input: {}
	configuration: {
        protocols: {
            bgp: {
                group: [
                    for peer_group in _input.bgp_peer_groups {
                        name: peer_group.name
                        neighbor: [
                            for neighbor in peer_group.bgp_neighbors {
                                description: neighbor.description
                                name: neighbor.name
                                "peer-as": neighbor.peer_as
                            }
                        ]
                        type: peer_group.type
                        family: inet: unicast: [null]
                    }
                ]
            }
        }
    }
}
