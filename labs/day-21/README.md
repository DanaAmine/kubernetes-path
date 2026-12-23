# Day 21: Troubleshooting broken workloads

**Domain:** Troubleshooting (30% of the exam)

Apply [broken.yaml](broken.yaml). It creates 5 broken pods in namespace `trouble`. Fix each one **without** reading the manifest first: use only `get`, `describe`, `logs` and `events`.

| Pod | Symptom to find |
|-----|-----------------|
| bad-image | ? |
| crash | ? |
| pending-cpu | ? |
| missing-cm | ? |
| oom | ? |

## Method
```bash
k -n trouble get po
k -n trouble describe po <pod> | tail -20
k -n trouble logs <pod> --previous
k -n trouble get events --sort-by=.lastTimestamp
```

## Answers
<details><summary>Show</summary>

- bad-image: `ImagePullBackOff`, typo in image tag
- crash: `CrashLoopBackOff`, command exits 1, see `logs --previous`
- pending-cpu: `Pending`, requests 64 CPUs, `Insufficient cpu`
- missing-cm: `CreateContainerConfigError`, ConfigMap `settings` does not exist
- oom: `OOMKilled`, memory limit 10Mi too small
</details>

## What I learned
-
