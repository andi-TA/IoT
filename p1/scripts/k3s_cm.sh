#!/bin/bash

set -e

echo "############## INSTALLATION & UPDATE SYS ##############"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install curl -y

sleep 2

echo "############## INSTALLATION k3s ##############"
curl -sfL https://get.k3s.io | sh -s - \
  --node-name $(hostname -s) \
  --node-ip 192.168.56.110 \
  --flannel-iface eth1

echo "############## CONFIG k3s ##############"
TARGET_USER=vagrant
TARGET_HOME=/home/$TARGET_USER

mkdir -p $TARGET_HOME/.kube
cp /etc/rancher/k3s/k3s.yaml $TARGET_HOME/.kube/config
chown $TARGET_USER:$TARGET_USER $TARGET_HOME/.kube/config
chmod 600 $TARGET_HOME/.kube/config

if ! grep -q "export KUBECONFIG=" $TARGET_HOME/.bashrc; then
  echo 'export KUBECONFIG=$HOME/.kube/config' >> $TARGET_HOME/.bashrc
fi

echo "############## EXPORT TOKEN POUR AGENT ##############"
cp /var/lib/rancher/k3s/server/node-token /vagrant/node-token

until kubectl get nodes >/dev/null 2>&1; do
    echo "Le cluster n'est pas encore prêt... Nouvelle tentative dans 5 secondes."
    sleep 5
done

echo "############## SUCCESS ##############"