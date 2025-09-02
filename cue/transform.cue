package network

for _, vars in _host_vars
    if vars.platform == "junos" {
        _junos_config & {_input: vars}
    }
