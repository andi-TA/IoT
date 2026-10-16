#!/bin/bash

set -e

echo "############## INSTALLATION & UPDATE SYS ##############"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install curl -y

echo "############## RECUPERATION TOKEN & IP SERVER ##############"

if [[ -f /vagrant/node-token ]] ; then
  SERVER_IP="192.168.56.110"
  TOKEN=$(cat /vagrant/node-token)

  echo "############## INSTALLATION k3s AGENT ##############"
  curl -sfL https://get.k3s.io | K3S_URL=https://${SERVER_IP}:6443 K3S_TOKEN=${TOKEN} INSTALL_K3S_SKIP_START=true sh -s - \
    --node-name $(hostname -s) \
    --node-ip 192.168.56.111 \
    --flannel-iface eth1

  echo "############## DEMARRAGE k3s-agent ##############"
  systemctl enable k3s-agent
  systemctl start k3s-agent

  echo "############## ATTENTE CONNEXION AU CLUSTER ##############"
  sleep 10
  systemctl status k3s-agent --no-pager

  echo "############## SUCCESS ##############"
fi
