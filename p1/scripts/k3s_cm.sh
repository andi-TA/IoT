#!/bin/bash

echo "############## INSTALLATION & UPDATE SYS ##############"
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update
sudo apt-get install curl -y

## just pause for next
sleep 2

echo

echo "############## INSTALLATION k3s ##############"
curl -sfL https://get.k3s.io | sh -s - --node-name $(hostname -s)