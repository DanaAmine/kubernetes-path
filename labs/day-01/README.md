# Day 01: Pods and imperative commands

**Goal:** get fast at creating and inspecting pods without writing YAML by hand.

## Setup
Any local cluster works: `kind create cluster` or `minikube start`.

## Tasks
1. Create a pod `nginx` with image `nginx:1.27` imperatively.
2. Generate the YAML for a pod `web` (image `nginx`, label `tier=frontend`) with `--dry-run=client -o yaml`, save it, then apply it.
3. Apply [multi-container-pod.yaml](multi-container-pod.yaml). Read the logs of each container separately.
4. Find which node each pod runs on and its pod IP.
5. Change the image of `nginx` to `nginx:1.26` without deleting it. What happens to the pod?
6. Delete all pods quickly with `--force --grace-period 0`.

## Solutions
<details>
<summary>Show</summary>

```bash
k run nginx --image=nginx:1.27
k run web --image=nginx --labels=tier=frontend --dry-run=client -o yaml > web.yaml && k apply -f web.yaml
k apply -f multi-container-pod.yaml
k logs app -c writer ; k logs app -c reader
k get po -o wide
k set image pod/nginx nginx=nginx:1.26   # the container restarts with the new image; RESTARTS goes up
k delete po --all --force --grace-period 0
```
</details>

## What I learned
- _Write your own notes here after doing the lab._
