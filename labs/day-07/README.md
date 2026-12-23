# Day 07: Horizontal Pod Autoscaler

**Domain:** Workloads & Scheduling

## Prerequisite
metrics-server. On kind:
```bash
k apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml
k -n kube-system patch deploy metrics-server --type=json \
  -p='[{"op":"add","path":"/spec/template/spec/containers/0/args/-","value":"--kubelet-insecure-tls"}]'
```

## Tasks
1. Apply [php-apache.yaml](php-apache.yaml).
2. Create an HPA: min 1, max 5, target 50% CPU.
3. Generate load and watch it scale up. Stop the load and watch it scale down (takes ~5 min).
4. Write the same HPA as YAML (`autoscaling/v2`).

## Solutions
<details><summary>Show</summary>

```bash
k apply -f php-apache.yaml
k autoscale deploy php-apache --cpu-percent=50 --min=1 --max=5
k run load --image=busybox:1.36 --rm -it --restart=Never -- \
  sh -c "while true; do wget -q -O- http://php-apache; done"
k get hpa php-apache -w
k get hpa php-apache -o yaml
```
Why does HPA need `resources.requests.cpu`? Utilization % is calculated against the request.
</details>

## What I learned
-
