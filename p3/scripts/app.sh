#!/bin/bash

set -e

if ! k3d cluster list | grep -q "p3"; then
    echo "Cluster 'p3' does not exist. Creating it..."
    k3d cluster create p3 --servers 1 --agents 2 -p "8080:80@loadbalancer"
fi

kubectl apply -f $PWD/../confs/app.yaml

