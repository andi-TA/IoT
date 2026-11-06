#!/bin/bash
set -e

echo "############## INSTALLATION & UPDATE SYS ##############"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y curl

echo "############## INSTALLATION k3s ##############"
IP_ADDRESS=192.168.56.110

curl -sfL https://get.k3s.io | sh -s - server \
  --node-name $(hostname -s) \
  --node-ip $IP_ADDRESS \
  --advertise-address $IP_ADDRESS \
  --tls-san $IP_ADDRESS \
  --flannel-iface eth1

echo "############## ATTENTE DU NOEUD READY ##############"
until k3s kubectl get nodes 2>/dev/null | grep -q " Ready"; do
  echo "Noeud pas encore Ready, nouvel essai dans 5s..."
  sleep 5
done

echo "############## CONFIG kubectl ##############"
TARGET_USER=vagrant
TARGET_HOME=/home/$TARGET_USER

mkdir -p $TARGET_HOME/.kube
cp /etc/rancher/k3s/k3s.yaml $TARGET_HOME/.kube/config
chown -R $TARGET_USER:$TARGET_USER $TARGET_HOME/.kube
chmod 600 $TARGET_HOME/.kube/config

if ! grep -q "export KUBECONFIG=" $TARGET_HOME/.bashrc; then
  echo 'export KUBECONFIG=$HOME/.kube/config' >> $TARGET_HOME/.bashrc
fi

until [ -f /vagrant/confs/app.yaml ]; do
  echo "file /vagrant/confs/app.yaml not found, new attempt in 5s..."
  sleep 5
done

deploy() {
  echo "############## DEPLOYMENT ##############"
  kubectl apply -f /vagrant/confs/app.yaml
  kubectl rollout status deployment/app1 --timeout=120s
  kubectl rollout status deployment/app2 --timeout=120s
  kubectl get pods,svc,deploy,ingress -o wide
}

clean() {
  echo "############## CLEAN ##############"
  kubectl delete -f /vagrant/confs/app.yaml
}

case "${1:-deploy}" in
  deploy)
    deploy
    ;;
  clean)
    clean
    ;;
  *)
    echo "Usage: $0 {deploy|clean}"
    exit 1
    ;;
esac
