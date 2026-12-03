#!/bin/bash

set -e

echo "########### installation & update sys ###########"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y curl

echo "########### installation k3d ###########"

if ! command -v k3d &> /dev/null; then
    echo "k3d could not be found, installing..."
    curl -s https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash
else
    v = k3d --version
    echo "k3d is already installed. Version: $v"
fi

