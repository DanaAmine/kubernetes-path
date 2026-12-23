# Day 23: Troubleshooting services and networking

**Domain:** Troubleshooting / Services & Networking

Apply [broken-svc.yaml](broken-svc.yaml). The service `shop` in namespace `net` should answer on port 80, but does not. There are 3 bugs.

## Method
```bash
k -n net get svc,endpointslices,po -o wide --show-labels
k -n net describe svc shop
k -n net run t --image=busybox:1.36 --rm -it --restart=Never -- wget -qO- -T2 shop
k -n kube-system get po -l k8s-app=kube-dns       # DNS healthy?
k -n kube-system get po -l k8s-app=kube-proxy     # kube-proxy healthy?
```

## Answers
<details><summary>Show</summary>

1. Selector `app: shopp` does not match pod label `app: shop` -> no endpoints.
2. `targetPort: 8080`, but nginx listens on 80.
3. NetworkPolicy `deny-all` blocks ingress: add an allow rule or delete it.
</details>

## What I learned
-
