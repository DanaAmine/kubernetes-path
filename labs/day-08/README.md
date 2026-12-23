# Day 08: Jobs, CronJobs and DaemonSets

**Domain:** Workloads & Scheduling

## Tasks
1. Create a Job `pi` that computes pi to 2000 digits (`perl -Mbignum=bpi -wle 'print bpi(2000)'`, image `perl:5.34`). Read the result.
2. Modify it: `completions: 5`, `parallelism: 2`, `backoffLimit: 2`.
3. Create a CronJob `date-every-min` that prints the date every minute, keeping 2 successful jobs.
4. Apply [daemonset.yaml](daemonset.yaml). How many pods? Why?
5. Make the DaemonSet also run on control-plane nodes.

## Solutions
<details><summary>Show</summary>

```bash
k create job pi --image=perl:5.34 -- perl -Mbignum=bpi -wle 'print bpi(2000)'
k logs job/pi
k create job pi2 --image=perl:5.34 $do -- perl -Mbignum=bpi -wle 'print bpi(50)' > job.yaml
# add completions/parallelism/backoffLimit under spec, then apply
k create cronjob date-every-min --image=busybox:1.36 --schedule="* * * * *" -- date
k patch cronjob date-every-min -p '{"spec":{"successfulJobsHistoryLimit":2}}'
k apply -f daemonset.yaml && k get ds,po -o wide   # one pod per schedulable node
```
For step 5 add a toleration for `node-role.kubernetes.io/control-plane:NoSchedule`.
</details>

## What I learned
-
