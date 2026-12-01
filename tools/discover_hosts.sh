#!/usr/bin/env bash

# **discover_hosts.sh**

# This is just a very simple script to run the
# "nova-manage cell_v2 discover_hosts" command
# which is needed to discover compute nodes and
# register them with a parent cell in Nova.
# This assumes that /etc/nova/nova.conf exists
# and has the following entries filled in:
#
# [api_database]
# connection = This is the URL to the nova_api database
#
# In other words this should be run on the primary
# (API) node in a multi-node setup.

if [[ -x $(which nova-manage) ]]; then
    # Discover by nova-compute service rather than by unmapped compute
    # node. With ironic, compute node records follow the ironic nodes
    # as they are rebalanced between nova-compute services, so a
    # service can end up owning only already-mapped compute nodes and
    # never get a host mapping. For drivers with one compute node per
    # service the result is the same either way.
    nova-manage cell_v2 discover_hosts --verbose --by-service
fi
