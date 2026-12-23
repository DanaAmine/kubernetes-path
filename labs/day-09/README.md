# Day 09: Services and CoreDNS

**Domain:** Services & Networking

## Tasks
1. Create deployment `api` (image `nginx`, 2 replicas) and expose it as ClusterIP on port 8080 -> 80.
2. From a temp pod, reach it by `api`, `api.default`, and `api.default.svc.cluster.local`.
3. Expose it again as NodePort `api-np` on node port 30080. Reach it via the node IP.
4. Check the Service's endpoints (EndpointSlices). Scale to 0: what changes?
5. Find the CoreDNS config and the cluster domain.

## Solutions
<details><summary>Show</summary>

```bash
k create deploy api --image=nginx --replicas=2
k expose deploy api --port=8080 --target-port=80
k run tmp --image=busybox:1.36 --rm -it --restart=Never -- \
  sh -c 'wget -qO- api:8080 | head -4; nslookup api.default.svc.cluster.local'
k expose deploy api --name=api-np --type=NodePort --port=80 $do > np.yaml
# set spec.ports[0].nodePort: 30080, then apply
k get endpointslices -l kubernetes.io/service-name=api
k scale deploy api --replicas=0 && k get endpointslices -l kubernetes.io/service-name=api
k -n kube-system get cm coredns -o yaml
```
</details>

## What I learned
-
