# Day 02: Deployments, rolling updates and rollbacks

**Domain:** Workloads & Scheduling

## Tasks
1. Create deployment `web` with image `nginx:1.25`, 3 replicas, using [deployment.yaml](deployment.yaml).
2. Update the image to `nginx:1.27` and watch the rollout.
3. Record what `maxSurge` and `maxUnavailable` did during the rollout (`k get rs -w` in a second terminal).
4. Update the image to `nginx:doesnotexist`. Observe the stuck rollout.
5. Roll back to the previous working revision.
6. Scale to 5 replicas imperatively.

## Solutions
<details><summary>Show</summary>

```bash
k apply -f deployment.yaml
k set image deploy/web nginx=nginx:1.27 && k rollout status deploy/web
k set image deploy/web nginx=nginx:doesnotexist
k get po            # new pods in ErrImagePull / ImagePullBackOff, old ones still serving
k rollout history deploy/web
k rollout undo deploy/web
k scale deploy/web --replicas=5
```
</details>

## What I learned
-
