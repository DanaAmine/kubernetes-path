# Day 13: PersistentVolumes, PVCs and StorageClasses

**Domain:** Storage

## Tasks
1. Apply the static PV and PVC in [static.yaml](static.yaml). Check that they are `Bound`.
2. Run a pod that writes to the PVC, delete the pod, recreate it: is the data still there?
3. Delete the PVC. What is the PV status with `reclaimPolicy: Retain`? How do you make it reusable?
4. List StorageClasses. Create a PVC with no `storageClassName`: which class is used and why?
5. What does `volumeBindingMode: WaitForFirstConsumer` change?
6. Access modes: RWO vs ROX vs RWX vs RWOP.

## Solutions
<details><summary>Show</summary>

```bash
k apply -f static.yaml && k get pv,pvc
k delete pvc data-claim && k get pv data-pv          # Released
k patch pv data-pv -p '{"spec":{"claimRef":null}}'   # back to Available
k get sc                                             # (default) annotation decides
```
WaitForFirstConsumer delays provisioning until a pod is scheduled, so the volume lands in the right zone/node.
</details>

## What I learned
-
