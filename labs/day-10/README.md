# Day 10: NetworkPolicies

**Domain:** Services & Networking

kind's default CNI does not enforce NetworkPolicies. Use Calico:
```bash
kind create cluster --config kind-nocni.yaml
k apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml
```

## Tasks
1. Create namespaces `frontend` and `backend`. Run `nginx` in `backend` with label `app=db` and expose it.
2. Apply [policies.yaml](policies.yaml): default deny all ingress in `backend`, then allow only pods labelled `role=web` from namespace `frontend`, on port 80.
3. Test from `frontend` with and without the `role=web` label.
4. Why does a default-deny egress policy break DNS? Write the fix.

## Solutions
<details><summary>Show</summary>

```bash
k create ns frontend; k create ns backend
k -n backend run db --image=nginx --labels=app=db --expose --port=80
k apply -f policies.yaml
k -n frontend run ok  --image=busybox:1.36 --labels=role=web --rm -it --restart=Never -- wget -qO- -T2 db.backend
k -n frontend run bad --image=busybox:1.36 --rm -it --restart=Never -- wget -qO- -T2 db.backend  # times out
```
Egress deny blocks UDP/TCP 53 to kube-dns: add an egress rule to `namespaceSelector: {kubernetes.io/metadata.name: kube-system}` on port 53.
</details>

## What I learned
-
