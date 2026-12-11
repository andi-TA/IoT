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
    echo "k3d is already installed"
fi

# Linux
if ! command -v kubectl &> /dev/null; then
    echo "kubectl could not be found, installing..."
    curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
    sudo install -m 0755 kubectl /usr/local/bin/kubectl
else
    echo "kubectl is already installed"
fi