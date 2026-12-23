# Day 24: Monitoring and logs

**Domain:** Troubleshooting

## Tasks
1. With metrics-server (see Day 07), find the pod using the most CPU across all namespaces.
2. Find the node with the most memory used.
3. Write the name of the top-CPU pod in namespace `kube-system` to `/tmp/top-pod.txt` (exam-style task).
4. Read logs: last 20 lines, last 5 minutes, follow, all containers of a pod, previous container instance.
5. Find logs of a pod's container directly on the node.

## Solutions
<details><summary>Show</summary>

```bash
k top po -A --sort-by=cpu | head -2
k top nodes --sort-by=memory
k top po -n kube-system --sort-by=cpu --no-headers | head -1 | awk '{print $1}' > /tmp/top-pod.txt
k logs <pod> --tail=20
k logs <pod> --since=5m
k logs -f <pod>
k logs <pod> --all-containers
k logs <pod> -c <container> --previous
# on the node:
ls /var/log/containers/ | grep <pod>
sudo crictl logs <container-id>
```
</details>

## What I learned
-
