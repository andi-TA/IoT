#!/bin/bash

set -e

apt-get update
apt-get install -y curl

curl -sfL https://get.k3s.io | INSTALL_K3S_SKIP_START=true sh -s - \
    --node-name $(hostname -s) \
    --node-ip 192.168.56.11 \
    --flannel-iface eth1

