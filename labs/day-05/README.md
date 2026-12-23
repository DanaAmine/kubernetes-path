# Day 05: Scheduling: nodeSelector, affinity, taints and tolerations

**Domain:** Workloads & Scheduling

Use a multi-node cluster: `kind create cluster --config kind-3nodes.yaml` (1 control plane, 2 workers).

## Tasks
1. Label worker 1 with `disk=ssd`. Schedule a pod there with `nodeSelector`.
2. Taint worker 2 with `dedicated=gpu:NoSchedule`. Create a plain pod: where does it land?
3. Apply [affinity-pod.yaml](affinity-pod.yaml): it requires `disk=ssd` OR tolerates the GPU taint and prefers it.
4. Remove the taint.
5. Why do control-plane nodes not run your pods by default?

## Solutions
<details><summary>Show</summary>

```bash
k label node kind-worker disk=ssd
k run on-ssd --image=nginx --overrides='{"spec":{"nodeSelector":{"disk":"ssd"}}}'
k taint node kind-worker2 dedicated=gpu:NoSchedule
k run plain --image=nginx && k get po -o wide      # never on kind-worker2
k apply -f affinity-pod.yaml
k taint node kind-worker2 dedicated=gpu:NoSchedule-
k describe node kind-control-plane | grep Taints  # node-role.kubernetes.io/control-plane:NoSchedule
```
</details>

## What I learned
-
