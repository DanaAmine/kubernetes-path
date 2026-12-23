# Troubleshooting

### Q278. A pod is Pending. First command?
<details><summary>Answer</summary>

```bash
k describe po <pod> | tail   # events: Insufficient cpu, taints, unbound PVC, nodeSelector
```
</details>

### Q279. A pod is in ImagePullBackOff. Find the cause.
<details><summary>Answer</summary>

```bash
k describe po <pod> | grep -A3 Failed
```
</details>

### Q280. A pod is in CrashLoopBackOff. Why did it crash?
<details><summary>Answer</summary>

```bash
k logs <pod> --previous
```
</details>

### Q281. CreateContainerConfigError: usual cause?
<details><summary>Answer</summary>

```bash
A ConfigMap, Secret or key referenced by the pod does not exist.
```
</details>

### Q282. Confirm that a container was OOMKilled.
<details><summary>Answer</summary>

```bash
k get po <pod> -o jsonpath='{.status.containerStatuses[0].lastState.terminated.reason}'
```
</details>

### Q283. A pod is stuck Terminating. Force delete it.
<details><summary>Answer</summary>

```bash
k delete po <pod> --force --grace-period=0
```
</details>

### Q284. A pod is stuck Terminating on a finalizer.
<details><summary>Answer</summary>

```bash
k patch po <pod> -p '{"metadata":{"finalizers":null}}'
```
</details>

### Q285. A container exits with code 127.
<details><summary>Answer</summary>

```bash
Command not found in the image: check command and args.
```
</details>

### Q286. What does exit code 137 mean?
<details><summary>Answer</summary>

```bash
SIGKILL: OOMKilled, or killed after the grace period.
```
</details>

### Q287. What does exit code 143 mean?
<details><summary>Answer</summary>

```bash
SIGTERM: the container was asked to stop.
```
</details>

### Q288. Get events in a namespace sorted by time.
<details><summary>Answer</summary>

```bash
k get events --sort-by=.lastTimestamp
```
</details>

### Q289. Get only Warning events in all namespaces.
<details><summary>Answer</summary>

```bash
k get events -A --field-selector type=Warning
```
</details>

### Q290. Get the events of one pod.
<details><summary>Answer</summary>

```bash
k get events --field-selector involvedObject.name=<pod>
```
</details>

### Q291. Show the last state of each container in a pod.
<details><summary>Answer</summary>

```bash
k get po <pod> -o jsonpath='{range .status.containerStatuses[*]}{.name}{" "}{.lastState}{"\n"}{end}'
```
</details>

### Q292. List pods that are not Running in all namespaces.
<details><summary>Answer</summary>

```bash
k get po -A --field-selector=status.phase!=Running
```
</details>

### Q293. List pods sorted by restart count.
<details><summary>Answer</summary>

```bash
k get po -A --sort-by='.status.containerStatuses[0].restartCount'
```
</details>

### Q294. Get the logs of every container of deployment `api`.
<details><summary>Answer</summary>

```bash
k logs deploy/api --all-containers --prefix
```
</details>

### Q295. Get the last 20 log lines of pods with label app=api.
<details><summary>Answer</summary>

```bash
k logs -l app=api --tail=20
```
</details>

### Q296. Get the logs of an init container.
<details><summary>Answer</summary>

```bash
k logs <pod> -c <init-container>
```
</details>

### Q297. Debug a distroless pod with an ephemeral container.
<details><summary>Answer</summary>

```bash
k debug -it <pod> --image=busybox:1.36 --target=<container>
```
</details>

### Q298. Copy a pod with a shell for debugging.
<details><summary>Answer</summary>

```bash
k debug <pod> -it --copy-to=dbg --container=app -- sh
```
</details>

### Q299. Get a shell on node `w1` through a debug pod.
<details><summary>Answer</summary>

```bash
k debug node/w1 -it --image=busybox:1.36   # host filesystem at /host
```
</details>

### Q300. A node is NotReady. First checks on the node.
<details><summary>Answer</summary>

```bash
systemctl status kubelet && journalctl -u kubelet -n 50 --no-pager
```
</details>

### Q301. Start kubelet and enable it at boot.
<details><summary>Answer</summary>

```bash
sudo systemctl enable --now kubelet
```
</details>

### Q302. Where is the kubeadm kubelet drop-in file?
<details><summary>Answer</summary>

```bash
/usr/lib/systemd/system/kubelet.service.d/10-kubeadm.conf (or /etc/systemd/system/kubelet.service.d/)
```
</details>

### Q303. You edited the kubelet unit files. Next step?
<details><summary>Answer</summary>

```bash
sudo systemctl daemon-reload && sudo systemctl restart kubelet
```
</details>

### Q304. kubelet logs show certificate errors. Check what?
<details><summary>Answer</summary>

```bash
openssl x509 -in /var/lib/kubelet/pki/kubelet-client-current.pem -noout -enddate
```
</details>

### Q305. Is the container runtime up?
<details><summary>Answer</summary>

```bash
systemctl status containerd && sudo crictl info
```
</details>

### Q306. kubelet fails because swap is on.
<details><summary>Answer</summary>

```bash
sudo swapoff -a   # and comment out the swap line in /etc/fstab
```
</details>

### Q307. Show a node's conditions.
<details><summary>Answer</summary>

```bash
k describe node w1 | grep -A8 Conditions
```
</details>

### Q308. A node has DiskPressure. What to check?
<details><summary>Answer</summary>

```bash
df -h; sudo crictl rmi --prune
```
</details>

### Q309. A node has MemoryPressure. Find the top consumers.
<details><summary>Answer</summary>

```bash
k top po -A --sort-by=memory | head
```
</details>

### Q310. The API server is down. How do you read its logs?
<details><summary>Answer</summary>

```bash
sudo crictl ps -a | grep apiserver; sudo crictl logs <id>   # or /var/log/pods/kube-system_kube-apiserver-*
```
</details>

### Q311. kubectl: connection refused on :6443.
<details><summary>Answer</summary>

```bash
API server not running, or wrong server in ~/.kube/config: check crictl ps and the kubeconfig.
```
</details>

### Q312. The kube-apiserver manifest has a YAML error. How do you notice?
<details><summary>Answer</summary>

```bash
The container never appears in crictl ps. journalctl -u kubelet shows the parse error.
```
</details>

### Q313. Symptom of a stopped kube-scheduler?
<details><summary>Answer</summary>

```bash
New pods stay Pending with no scheduling events.
```
</details>

### Q314. Symptom of a stopped kube-controller-manager?
<details><summary>Answer</summary>

```bash
Deployments don't create ReplicaSets or pods, and scaling does nothing.
```
</details>

### Q315. Check API server readiness in detail.
<details><summary>Answer</summary>

```bash
k get --raw='/readyz?verbose'
```
</details>

### Q316. Check API server liveness in detail.
<details><summary>Answer</summary>

```bash
k get --raw='/livez?verbose'
```
</details>

### Q317. Symptom of etcd being down?
<details><summary>Answer</summary>

```bash
The API server fails or restarts with etcd connection errors.
```
</details>

### Q318. Read the etcd logs on the node.
<details><summary>Answer</summary>

```bash
sudo crictl logs $(sudo crictl ps -a --name etcd -q | head -1)
```
</details>

### Q319. Find which node runs a pod.
<details><summary>Answer</summary>

```bash
k get po <pod> -o jsonpath='{.spec.nodeName}'
```
</details>

### Q320. List the pods on node `w1`.
<details><summary>Answer</summary>

```bash
k get po -A --field-selector spec.nodeName=w1
```
</details>

### Q321. Service unreachable: check the selector and endpoints.
<details><summary>Answer</summary>

```bash
k describe svc api | grep -E 'Selector|Endpoints'
```
</details>

### Q322. Service has endpoints but connections are refused.
<details><summary>Answer</summary>

```bash
targetPort does not match the port the container listens on.
```
</details>

### Q323. DNS fails inside pods: check CoreDNS.
<details><summary>Answer</summary>

```bash
k -n kube-system get po -l k8s-app=kube-dns && k -n kube-system logs -l k8s-app=kube-dns
```
</details>

### Q324. CoreDNS crashes with "Loop detected".
<details><summary>Answer</summary>

```bash
It forwards to itself through the node's resolv.conf: fix the forward in the Corefile or the node's resolv.conf.
```
</details>

### Q325. What breaks when kube-proxy stops on a node?
<details><summary>Answer</summary>

```bash
ClusterIP and NodePort services stop working on that node.
```
</details>

### Q326. Read the kube-proxy logs.
<details><summary>Answer</summary>

```bash
k -n kube-system logs -l k8s-app=kube-proxy
```
</details>

### Q327. Pods cannot reach pods on other nodes.
<details><summary>Answer</summary>

```bash
CNI problem: check CNI pods, /etc/cni/net.d and the node pod CIDRs.
```
</details>

### Q328. All nodes NotReady right after kubeadm init.
<details><summary>Answer</summary>

```bash
No CNI installed yet ("network plugin is not ready").
```
</details>

### Q329. Traffic is blocked: which NetworkPolicy?
<details><summary>Answer</summary>

```bash
k get netpol -n <ns> && k describe netpol -n <ns>
```
</details>

### Q330. An Ingress returns 404.
<details><summary>Answer</summary>

```bash
Check host and path rules, ingressClassName, and the backend service name and port.
```
</details>

### Q331. An Ingress returns 503.
<details><summary>Answer</summary>

```bash
The backend service has no ready endpoints.
```
</details>

### Q332. PVC Pending with WaitForFirstConsumer: is it broken?
<details><summary>Answer</summary>

```bash
No. It binds once a pod that uses it is scheduled.
```
</details>

### Q333. A pod cannot mount its volume. Where to look?
<details><summary>Answer</summary>

```bash
k describe po <pod>   # FailedMount / FailedAttachVolume events
```
</details>

### Q334. A deployment is not rolling out.
<details><summary>Answer</summary>

```bash
k rollout status deploy/api && k describe deploy api | grep -A5 Conditions
```
</details>

### Q335. A deployment shows ProgressDeadlineExceeded.
<details><summary>Answer</summary>

```bash
The new pods never became ready: k describe deploy api, then check the new ReplicaSet's pods.
```
</details>

### Q336. A ReplicaSet cannot create pods.
<details><summary>Answer</summary>

```bash
k describe rs <rs>   # e.g. "exceeded quota" -> k describe quota
```
</details>

### Q337. HPA shows <unknown> targets.
<details><summary>Answer</summary>

```bash
metrics-server is missing, or the pods have no resource requests.
```
</details>

### Q338. kubectl top fails.
<details><summary>Answer</summary>

```bash
metrics-server is not installed or not ready: k -n kube-system get deploy metrics-server
```
</details>

### Q339. A Job never completes.
<details><summary>Answer</summary>

```bash
k describe job <job> && k logs job/<job>
```
</details>

### Q340. A CronJob creates no Jobs.
<details><summary>Answer</summary>

```bash
Check suspend, the schedule syntax, startingDeadlineSeconds and k get events.
```
</details>

### Q341. A user gets Forbidden. Debug RBAC.
<details><summary>Answer</summary>

```bash
k auth can-i <verb> <resource> --as=<user> -n <ns> && k get rolebinding -n <ns> -o wide
```
</details>

### Q342. A ServiceAccount cannot call the API.
<details><summary>Answer</summary>

```bash
k auth can-i --list --as=system:serviceaccount:<ns>:<sa>
```
</details>

### Q343. Every create is rejected by a webhook. Find it.
<details><summary>Answer</summary>

```bash
k get validatingwebhookconfigurations,mutatingwebhookconfigurations
```
</details>

### Q344. Image pulls fail on one node only.
<details><summary>Answer</summary>

```bash
On that node: sudo crictl pull <image>   # check DNS, proxy and registry auth there
```
</details>

### Q345. Find the node using the most CPU.
<details><summary>Answer</summary>

```bash
k top nodes --sort-by=cpu | head -2
```
</details>

### Q346. Find the pod using the most memory in `prod`.
<details><summary>Answer</summary>

```bash
k -n prod top po --sort-by=memory | head -2
```
</details>

### Q347. Show resource usage per container.
<details><summary>Answer</summary>

```bash
k top po <pod> --containers
```
</details>

### Q348. Compare a node's allocatable resources with what is requested.
<details><summary>Answer</summary>

```bash
k describe node w1 | grep -A8 "Allocated resources"
```
</details>

### Q349. Show the CPU and memory requests of all pods.
<details><summary>Answer</summary>

```bash
k get po -o custom-columns=NAME:.metadata.name,CPU:.spec.containers[*].resources.requests.cpu,MEM:.spec.containers[*].resources.requests.memory
```
</details>

### Q350. Show pod names and their nodes as custom columns.
<details><summary>Answer</summary>

```bash
k get po -o custom-columns=POD:.metadata.name,NODE:.spec.nodeName
```
</details>

### Q351. Save all pod names in `dev` to /tmp/pods.txt.
<details><summary>Answer</summary>

```bash
k -n dev get po -o name > /tmp/pods.txt
```
</details>

### Q352. Find a pod's container on the node.
<details><summary>Answer</summary>

```bash
sudo crictl ps --name <container> && sudo crictl inspect <id>
```
</details>

### Q353. Read container logs directly from disk.
<details><summary>Answer</summary>

```bash
ls /var/log/pods/<ns>_<pod>_<uid>/<container>/
```
</details>

### Q354. Check a pod's resolv.conf and hosts file.
<details><summary>Answer</summary>

```bash
k exec <pod> -- cat /etc/resolv.conf /etc/hosts
```
</details>

### Q355. Why is a pod not Ready?
<details><summary>Answer</summary>

```bash
k get po <pod> -o jsonpath='{.status.conditions}'
```
</details>

### Q356. Find readiness probe failures.
<details><summary>Answer</summary>

```bash
k describe po <pod> | grep -i readiness
```
</details>

### Q357. Check cluster DNS end to end.
<details><summary>Answer</summary>

```bash
k run t --image=busybox:1.36 --rm -it --restart=Never -- nslookup kubernetes.default.svc.cluster.local
```
</details>
