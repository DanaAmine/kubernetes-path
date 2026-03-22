# Workloads & Scheduling

### Q1. Create pod `nginx` (image nginx:1.27) in namespace `dev`.
<details><summary>Answer</summary>

```bash
k -n dev run nginx --image=nginx:1.27
```
</details>

### Q2. Generate the YAML of a busybox pod running `sleep 3600` into /tmp/bb.yaml without creating it.
<details><summary>Answer</summary>

```bash
k run bb --image=busybox:1.36 --dry-run=client -o yaml --command -- sleep 3600 > /tmp/bb.yaml
```
</details>

### Q3. Create pod `web` with labels `app=web,tier=front`.
<details><summary>Answer</summary>

```bash
k run web --image=nginx --labels=app=web,tier=front
```
</details>

### Q4. Create pod `envpod` with env var `MODE=test`.
<details><summary>Answer</summary>

```bash
k run envpod --image=nginx --env=MODE=test
```
</details>

### Q5. Create pod `port` declaring container port 8080.
<details><summary>Answer</summary>

```bash
k run port --image=nginx --port=8080
```
</details>

### Q6. Run a one-off busybox pod that prints `hello` and is removed after it exits.
<details><summary>Answer</summary>

```bash
k run hi --image=busybox:1.36 --rm -it --restart=Never -- echo hello
```
</details>

### Q7. Get the IP of pod `web`.
<details><summary>Answer</summary>

```bash
k get po web -o jsonpath='{.status.podIP}'
```
</details>

### Q8. List all pods in all namespaces with the node they run on.
<details><summary>Answer</summary>

```bash
k get po -A -o wide
```
</details>

### Q9. List pods with label `tier=front`.
<details><summary>Answer</summary>

```bash
k get po -l tier=front
```
</details>

### Q10. Show the labels of all pods.
<details><summary>Answer</summary>

```bash
k get po --show-labels
```
</details>

### Q11. Add label `env=prod` to pod `web`.
<details><summary>Answer</summary>

```bash
k label po web env=prod
```
</details>

### Q12. Change label `env` on pod `web` to `staging`.
<details><summary>Answer</summary>

```bash
k label po web env=staging --overwrite
```
</details>

### Q13. Remove label `env` from pod `web`.
<details><summary>Answer</summary>

```bash
k label po web env-
```
</details>

### Q14. Add annotation `owner=amine` to pod `web`.
<details><summary>Answer</summary>

```bash
k annotate po web owner=amine
```
</details>

### Q15. List pods sorted by creation time.
<details><summary>Answer</summary>

```bash
k get po --sort-by=.metadata.creationTimestamp
```
</details>

### Q16. Print name and image of every pod in kube-system.
<details><summary>Answer</summary>

```bash
k -n kube-system get po -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{.spec.containers[*].image}{"\n"}{end}'
```
</details>

### Q17. Create deployment `api` with image nginx:1.25 and 3 replicas.
<details><summary>Answer</summary>

```bash
k create deploy api --image=nginx:1.25 --replicas=3
```
</details>

### Q18. Scale deployment `api` to 6 replicas.
<details><summary>Answer</summary>

```bash
k scale deploy api --replicas=6
```
</details>

### Q19. Update the image of `api` to nginx:1.27 and record a change cause.
<details><summary>Answer</summary>

```bash
k set image deploy/api nginx=nginx:1.27 && k annotate deploy/api kubernetes.io/change-cause="upgrade to 1.27"
```
</details>

### Q20. Check the rollout status of `api`.
<details><summary>Answer</summary>

```bash
k rollout status deploy/api
```
</details>

### Q21. Show the rollout history of `api`.
<details><summary>Answer</summary>

```bash
k rollout history deploy/api
```
</details>

### Q22. Show the details of revision 2 of `api`.
<details><summary>Answer</summary>

```bash
k rollout history deploy/api --revision=2
```
</details>

### Q23. Roll back `api` to the previous revision.
<details><summary>Answer</summary>

```bash
k rollout undo deploy/api
```
</details>

### Q24. Roll back `api` to revision 1.
<details><summary>Answer</summary>

```bash
k rollout undo deploy/api --to-revision=1
```
</details>

### Q25. Pause the rollout of `api`, change image and limits, then resume.
<details><summary>Answer</summary>

```bash
k rollout pause deploy/api; k set image deploy/api nginx=nginx:1.26; k set resources deploy/api --limits=cpu=200m; k rollout resume deploy/api
```
</details>

### Q26. Restart all pods of `api` without changing the spec.
<details><summary>Answer</summary>

```bash
k rollout restart deploy/api
```
</details>

### Q27. Switch the strategy of `api` to Recreate.
<details><summary>Answer</summary>

```bash
k patch deploy api -p '{"spec":{"strategy":{"type":"Recreate","rollingUpdate":null}}}'
```
</details>

### Q28. Set requests cpu=100m,memory=128Mi and limits cpu=200m,memory=256Mi on `api`.
<details><summary>Answer</summary>

```bash
k set resources deploy/api --requests=cpu=100m,memory=128Mi --limits=cpu=200m,memory=256Mi
```
</details>

### Q29. Find the ReplicaSets that belong to deployment `api`.
<details><summary>Answer</summary>

```bash
k get rs -l app=api
```
</details>

### Q30. Delete the pods of `api` and watch them come back.
<details><summary>Answer</summary>

```bash
k delete po -l app=api --wait=false; k get po -l app=api -w
```
</details>

### Q31. Create ConfigMap `cfg` from literals `a=1` and `b=2`.
<details><summary>Answer</summary>

```bash
k create cm cfg --from-literal=a=1 --from-literal=b=2
```
</details>

### Q32. Create ConfigMap `nginx-conf` from the file nginx.conf.
<details><summary>Answer</summary>

```bash
k create cm nginx-conf --from-file=nginx.conf
```
</details>

### Q33. Create ConfigMap `envcfg` from the env file app.env.
<details><summary>Answer</summary>

```bash
k create cm envcfg --from-env-file=app.env
```
</details>

### Q34. Inject all keys of ConfigMap `cfg` as env vars into `api`.
<details><summary>Answer</summary>

```bash
k set env deploy/api --from=configmap/cfg
```
</details>

### Q35. Inject only key `a` of ConfigMap `cfg` as env var `A_VALUE`.
<details><summary>Answer</summary>

```bash
env: [{name: A_VALUE, valueFrom: {configMapKeyRef: {name: cfg, key: a}}}]
```
</details>

### Q36. Mount ConfigMap `nginx-conf` at /etc/nginx/conf.d.
<details><summary>Answer</summary>

```bash
volumes: [{name: conf, configMap: {name: nginx-conf}}]   # volumeMounts: [{name: conf, mountPath: /etc/nginx/conf.d}]
```
</details>

### Q37. Create generic Secret `api-key` with `token=abc123`.
<details><summary>Answer</summary>

```bash
k create secret generic api-key --from-literal=token=abc123
```
</details>

### Q38. Create a docker-registry Secret `regcred`.
<details><summary>Answer</summary>

```bash
k create secret docker-registry regcred --docker-server=registry.example.com --docker-username=u --docker-password=p
```
</details>

### Q39. Use Secret `regcred` to pull a private image.
<details><summary>Answer</summary>

```bash
spec: {imagePullSecrets: [{name: regcred}], containers: [...]}
```
</details>

### Q40. Decode key `token` of Secret `api-key`.
<details><summary>Answer</summary>

```bash
k get secret api-key -o jsonpath='{.data.token}' | base64 -d
```
</details>

### Q41. Make Secret `api-key` immutable.
<details><summary>Answer</summary>

```bash
k patch secret api-key -p '{"immutable":true}'
```
</details>

### Q42. Create Job `once` that runs `echo done` with busybox.
<details><summary>Answer</summary>

```bash
k create job once --image=busybox:1.36 -- echo done
```
</details>

### Q43. Run CronJob `backup` right now as a Job.
<details><summary>Answer</summary>

```bash
k create job backup-manual --from=cronjob/backup
```
</details>

### Q44. Make a Job run 10 completions, 3 at a time.
<details><summary>Answer</summary>

```bash
spec: {completions: 10, parallelism: 3}
```
</details>

### Q45. Make a Job give up after 2 retries or 60 seconds.
<details><summary>Answer</summary>

```bash
spec: {backoffLimit: 2, activeDeadlineSeconds: 60}
```
</details>

### Q46. Delete a finished Job automatically after 100 seconds.
<details><summary>Answer</summary>

```bash
spec: {ttlSecondsAfterFinished: 100}
```
</details>

### Q47. Create CronJob `tick` that runs every 15 minutes.
<details><summary>Answer</summary>

```bash
k create cronjob tick --image=busybox:1.36 --schedule="*/15 * * * *" -- date
```
</details>

### Q48. Suspend CronJob `tick`.
<details><summary>Answer</summary>

```bash
k patch cronjob tick -p '{"spec":{"suspend":true}}'
```
</details>

### Q49. Prevent CronJob `tick` from running concurrently.
<details><summary>Answer</summary>

```bash
k patch cronjob tick -p '{"spec":{"concurrencyPolicy":"Forbid"}}'
```
</details>

### Q50. Create a DaemonSet quickly (there is no `k create ds`).
<details><summary>Answer</summary>

```bash
k create deploy ds --image=nginx --dry-run=client -o yaml > ds.yaml   # kind: DaemonSet, remove replicas, strategy, status
```
</details>

### Q51. Make a DaemonSet run on control-plane nodes too.
<details><summary>Answer</summary>

```bash
tolerations: [{key: node-role.kubernetes.io/control-plane, operator: Exists, effect: NoSchedule}]
```
</details>

### Q52. StatefulSet `db` with 3 replicas and headless service `db`: pod names and DNS?
<details><summary>Answer</summary>

```bash
db-0, db-1, db-2   # db-0.db.<ns>.svc.cluster.local
```
</details>

### Q53. Add an init container that waits until service `db` resolves.
<details><summary>Answer</summary>

```bash
initContainers: [{name: wait, image: busybox:1.36, command: [sh, -c, "until nslookup db; do sleep 2; done"]}]
```
</details>

### Q54. Add a sidecar that tails /var/log/app.log from a shared emptyDir.
<details><summary>Answer</summary>

```bash
containers: [..., {name: tail, image: busybox:1.36, command: [sh, -c, "tail -F /var/log/app.log"], volumeMounts: [{name: logs, mountPath: /var/log}]}]
```
</details>

### Q55. Declare a native sidecar container. Why use it?
<details><summary>Answer</summary>

```bash
initContainers: [{name: proxy, image: envoyproxy/envoy:v1.31.0, restartPolicy: Always}]   # starts before and stops after the app containers
```
</details>

### Q56. Run a pod as user 1000, group 3000, fsGroup 2000.
<details><summary>Answer</summary>

```bash
securityContext: {runAsUser: 1000, runAsGroup: 3000, fsGroup: 2000}
```
</details>

### Q57. Make a container's root filesystem read-only.
<details><summary>Answer</summary>

```bash
containers: [{..., securityContext: {readOnlyRootFilesystem: true}}]
```
</details>

### Q58. Drop all capabilities and add NET_BIND_SERVICE.
<details><summary>Answer</summary>

```bash
securityContext: {capabilities: {drop: [ALL], add: [NET_BIND_SERVICE]}}
```
</details>

### Q59. Schedule pod `fast` on nodes labelled `disk=ssd`.
<details><summary>Answer</summary>

```bash
spec: {nodeSelector: {disk: ssd}}
```
</details>

### Q60. Place a pod on node `w1` directly, bypassing the scheduler.
<details><summary>Answer</summary>

```bash
spec: {nodeName: w1}
```
</details>

### Q61. Require node label `zone` in (a, b) with node affinity.
<details><summary>Answer</summary>

```bash
requiredDuringSchedulingIgnoredDuringExecution: {nodeSelectorTerms: [{matchExpressions: [{key: zone, operator: In, values: [a, b]}]}]}
```
</details>

### Q62. Run at most one `api` pod per node with pod anti-affinity.
<details><summary>Answer</summary>

```bash
podAntiAffinity: {requiredDuringSchedulingIgnoredDuringExecution: [{labelSelector: {matchLabels: {app: api}}, topologyKey: kubernetes.io/hostname}]}
```
</details>

### Q63. Place `cache` pods on the same nodes as `api` pods.
<details><summary>Answer</summary>

```bash
podAffinity: {requiredDuringSchedulingIgnoredDuringExecution: [{labelSelector: {matchLabels: {app: api}}, topologyKey: kubernetes.io/hostname}]}
```
</details>

### Q64. Spread `api` pods evenly across zones.
<details><summary>Answer</summary>

```bash
topologySpreadConstraints: [{maxSkew: 1, topologyKey: topology.kubernetes.io/zone, whenUnsatisfiable: DoNotSchedule, labelSelector: {matchLabels: {app: api}}}]
```
</details>

### Q65. Taint node `w2` so only pods tolerating `team=data` run there.
<details><summary>Answer</summary>

```bash
k taint node w2 team=data:NoSchedule
```
</details>

### Q66. Also evict running pods without the toleration from `w2`.
<details><summary>Answer</summary>

```bash
k taint node w2 team=data:NoExecute
```
</details>

### Q67. Tolerate any taint with key `team`.
<details><summary>Answer</summary>

```bash
tolerations: [{key: team, operator: Exists}]
```
</details>

### Q68. Create PriorityClass `high` with value 1000000.
<details><summary>Answer</summary>

```bash
k create priorityclass high --value=1000000 --description="critical apps"
```
</details>

### Q69. Use PriorityClass `high` in a pod.
<details><summary>Answer</summary>

```bash
spec: {priorityClassName: high}
```
</details>

### Q70. Keep at least 2 `api` pods available during voluntary disruptions.
<details><summary>Answer</summary>

```bash
k create pdb api-pdb --selector=app=api --min-available=2
```
</details>

### Q71. Autoscale `api` between 2 and 10 replicas at 70% CPU.
<details><summary>Answer</summary>

```bash
k autoscale deploy api --min=2 --max=10 --cpu-percent=70
```
</details>

### Q72. Show current HPA targets and replicas.
<details><summary>Answer</summary>

```bash
k get hpa
```
</details>

### Q73. Find the QoS class of pod `web`.
<details><summary>Answer</summary>

```bash
k get po web -o jsonpath='{.status.qosClass}'
```
</details>

### Q74. Make pod `web` Guaranteed QoS.
<details><summary>Answer</summary>

```bash
resources: {requests: {cpu: 200m, memory: 256Mi}, limits: {cpu: 200m, memory: 256Mi}}
```
</details>

### Q75. Limit namespace `dev` to 5 pods.
<details><summary>Answer</summary>

```bash
k -n dev create quota q --hard=pods=5
```
</details>

### Q76. Create a static pod on node `w1`.
<details><summary>Answer</summary>

```bash
ssh w1 && k run static --image=nginx --dry-run=client -o yaml > /etc/kubernetes/manifests/static.yaml
```
</details>

### Q77. Find the static pod path used by the kubelet.
<details><summary>Answer</summary>

```bash
grep staticPodPath /var/lib/kubelet/config.yaml
```
</details>

### Q78. Delete pod `web` immediately.
<details><summary>Answer</summary>

```bash
k delete po web --force --grace-period=0
```
</details>

### Q79. Replace a pod with an edited YAML in one command.
<details><summary>Answer</summary>

```bash
k replace --force -f pod.yaml
```
</details>

### Q80. Show every field under pod.spec.affinity.
<details><summary>Answer</summary>

```bash
k explain pod.spec.affinity --recursive
```
</details>

### Q81. Copy a file from pod `web` to your machine.
<details><summary>Answer</summary>

```bash
k cp web:/etc/nginx/nginx.conf ./nginx.conf
```
</details>
