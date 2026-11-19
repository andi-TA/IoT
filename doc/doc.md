# DOC

## 1 -  check journal errors
```sh
    sudo journalctl -u <service> -n 50 -no-pager
```

## 2 - check pods and nodes
- nodes: kubectl get nodes -o wide
- pods: kubectl get pods -o wide
- all_pods: kubectl get pods -A

## 3 - Create deployment pod
```sh
    kubectl create deployment <name> --image=<image:version> --replicas=N
```

# 3 - A - Delete deployment pod
```sh
    kubectl delete deployment <name>
```

## 4 - expose port and communication pods
- ClusterIp: kubectl expose deployment nginx --port=80 // connection intra nodes
- NodePort: kubectl expose deployment nginx --port=80 --type=NodePort // connection extra nodes

# 4 - A show port expose
```sh
    kubectl get svc <name_expose_service>
```  

