# Day 04: Requests, limits, LimitRange and ResourceQuota

**Domain:** Workloads & Scheduling

## Tasks
1. Create namespace `team-a` and apply [quota.yaml](quota.yaml).
2. Try `k run big -n team-a --image=nginx --requests=cpu=2` (or a manifest). What error do you get?
3. Run a pod without resources in `team-a`. Check which defaults the LimitRange injected.
4. Check quota usage.
5. Explain the QoS classes: Guaranteed, Burstable, BestEffort. Which one is your pod?

## Solutions
<details><summary>Show</summary>

```bash
k create ns team-a && k apply -f quota.yaml
k run small -n team-a --image=nginx
k get po small -n team-a -o jsonpath='{.spec.containers[0].resources}'; echo
k get po small -n team-a -o jsonpath='{.status.qosClass}'; echo   # Burstable (requests < limits)
k describe quota -n team-a
```
Guaranteed = requests == limits for every container. BestEffort = no requests/limits at all.
</details>

## What I learned
-
