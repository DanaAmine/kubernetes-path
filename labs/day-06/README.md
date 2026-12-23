# Day 06: Probes and self-healing

**Domain:** Workloads & Scheduling / Troubleshooting

## Tasks
1. Apply [probes.yaml](probes.yaml). The app deletes its health file after 30 seconds.
2. Watch the pod: what happens to `RESTARTS`? Read the events.
3. Explain the difference between liveness, readiness and startup probes.
4. Make the readiness probe fail (`k exec` and remove `/tmp/ready`). Check the Service endpoints.

## Solutions
<details><summary>Show</summary>

```bash
k apply -f probes.yaml
k get po probe-demo -w                 # restarts every ~45s
k describe po probe-demo | grep -A5 Events   # "Liveness probe failed"
k expose po probe-demo --port=80
k exec probe-demo -- rm /tmp/ready
k get endpoints probe-demo             # pod IP removed, pod NOT restarted
```
- liveness: failing -> container restarted
- readiness: failing -> removed from Service endpoints
- startup: disables the other probes until the app has started (slow boots)
</details>

## What I learned
-
