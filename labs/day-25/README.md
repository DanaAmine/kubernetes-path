# Day 25: Mock exam (2 hours)

Set a timer. Use only kubernetes.io/docs. Score yourself at the end.

| # | Weight | Task |
|---|--------|------|
| 1 | 4% | Create pod `mock-nginx` (image `nginx:1.27`) in namespace `mock` with label `exam=cka`. |
| 2 | 7% | Deployment `api` in `mock`, 3 replicas, image `nginx:1.25`. Upgrade to `1.27`, then roll back. Save the rollout history to `/tmp/history.txt`. |
| 3 | 7% | ServiceAccount `deployer` in `mock` that can only create/update deployments in `mock`. Prove it with `auth can-i`. |
| 4 | 7% | Expose `api` as NodePort on 30100. |
| 5 | 8% | NetworkPolicy: pods in `mock` labelled `app=api` accept traffic only from pods labelled `role=client` in the same namespace, port 80. |
| 6 | 7% | PV `mock-pv` 1Gi hostPath `/mnt/mock`, PVC `mock-pvc` 500Mi, pod using it at `/data`. |
| 7 | 10% | Take an etcd snapshot to `/opt/mock-etcd.db`. |
| 8 | 8% | Drain node `w1`, mark it unschedulable, then bring it back. |
| 9 | 13% | Node `w1` is `NotReady`. Fix it. (Have a friend stop kubelet, or do it yourself and forget.) |
| 10 | 8% | Pod `web` in `mock` is in CrashLoopBackOff. Find out why and fix it. |
| 11 | 7% | Install `bitnami/nginx` with Helm as release `mock-web` in namespace `mock-web`, 2 replicas. |
| 12 | 7% | Write the names of all pods in all namespaces using more than 100Mi memory to `/tmp/heavy.txt`. |
| 13 | 7% | HTTPRoute sending `/v2` to service `api-v2` and everything else to `api`. |

**Pass mark: 66%.** Retake it after a week and log both scores in the main README.

## Scores
| Date | Score | Weakest tasks |
|------|-------|---------------|
|      |       |               |
