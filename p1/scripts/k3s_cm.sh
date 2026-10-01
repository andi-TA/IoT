#!/bin/bash

echo "############## INSTALLATION & UPDATE SYS ##############"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install curl -y

sleep 2
echo

echo "############## INSTALLATION k3s ##############"
curl -sfL https://get.k3s.io | INSTALL_K3S_SKIP_START=true sh -s - --node-name $(hostname -s)

echo "############## DEMARRAGE k3s ##############"
sudo systemctl enable k3s
sudo systemctl start k3s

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

echo "############## SUCCESS ##############"