# Cluster Architecture, Installation & Configuration

### Q191. List all contexts in your kubeconfig.
<details><summary>Answer</summary>

```bash
k config get-contexts
```
</details>

### Q192. Switch to context `prod`.
<details><summary>Answer</summary>

```bash
k config use-context prod
```
</details>

### Q193. Set the default namespace of the current context to `dev`.
<details><summary>Answer</summary>

```bash
k config set-context --current --namespace=dev
```
</details>

### Q194. Use another kubeconfig file for one command.
<details><summary>Answer</summary>

```bash
k --kubeconfig=/root/other.conf get nodes
```
</details>

### Q195. Show the current context.
<details><summary>Answer</summary>

```bash
k config current-context
```
</details>

### Q196. Print the API server URL of the current context.
<details><summary>Answer</summary>

```bash
k config view --minify -o jsonpath='{.clusters[0].cluster.server}'
```
</details>

### Q197. List all API resources with short names.
<details><summary>Answer</summary>

```bash
k api-resources
```
</details>

### Q198. List only namespaced resources.
<details><summary>Answer</summary>

```bash
k api-resources --namespaced=true
```
</details>

### Q199. List the served API versions.
<details><summary>Answer</summary>

```bash
k api-versions
```
</details>

### Q200. Create Role `cm-editor` (get, list, update configmaps) in `dev`.
<details><summary>Answer</summary>

```bash
k -n dev create role cm-editor --verb=get,list,update --resource=configmaps
```
</details>

### Q201. Bind Role `cm-editor` to user `bob`.
<details><summary>Answer</summary>

```bash
k -n dev create rolebinding bob-cm --role=cm-editor --user=bob
```
</details>

### Q202. Give group `devs` the ClusterRole `view`, only in namespace `dev`.
<details><summary>Answer</summary>

```bash
k -n dev create rolebinding devs-view --clusterrole=view --group=devs
```
</details>

### Q203. Make user `ops` cluster-admin.
<details><summary>Answer</summary>

```bash
k create clusterrolebinding ops-admin --clusterrole=cluster-admin --user=ops
```
</details>

### Q204. Can `bob` update configmaps in `dev`?
<details><summary>Answer</summary>

```bash
k auth can-i update cm -n dev --as=bob
```
</details>

### Q205. List everything `bob` can do in `dev`.
<details><summary>Answer</summary>

```bash
k auth can-i --list -n dev --as=bob
```
</details>

### Q206. Allow `get` on the single configmap `app` only.
<details><summary>Answer</summary>

```bash
k -n dev create role one-cm --verb=get --resource=configmaps --resource-name=app
```
</details>

### Q207. Allow `kubectl exec` into pods.
<details><summary>Answer</summary>

```bash
rules: [{apiGroups: [""], resources: [pods/exec], verbs: [create]}]
```
</details>

### Q208. Create a ClusterRole for nodes and PVs.
<details><summary>Answer</summary>

```bash
k create clusterrole infra --verb=get,list --resource=nodes,persistentvolumes
```
</details>

### Q209. Find bindings that reference user `bob`.
<details><summary>Answer</summary>

```bash
k get rolebindings,clusterrolebindings -A -o wide | grep bob
```
</details>

### Q210. Create ServiceAccount `bot` in `dev`.
<details><summary>Answer</summary>

```bash
k -n dev create sa bot
```
</details>

### Q211. Run deployment `api` as ServiceAccount `bot`.
<details><summary>Answer</summary>

```bash
k -n dev set sa deploy/api bot
```
</details>

### Q212. Create a 1-hour token for ServiceAccount `bot`.
<details><summary>Answer</summary>

```bash
k -n dev create token bot --duration=1h
```
</details>

### Q213. Stop the ServiceAccount token from being mounted in a pod.
<details><summary>Answer</summary>

```bash
spec: {automountServiceAccountToken: false}
```
</details>

### Q214. Can ServiceAccount `dev:bot` list secrets?
<details><summary>Answer</summary>

```bash
k auth can-i list secrets -n dev --as=system:serviceaccount:dev:bot
```
</details>

### Q215. Build an aggregated ClusterRole from labelled roles.
<details><summary>Answer</summary>

```bash
aggregationRule: {clusterRoleSelectors: [{matchLabels: {rbac.example.com/aggregate: "true"}}]}
```
</details>

### Q216. Generate a key and CSR for user `jane` in group `devs`.
<details><summary>Answer</summary>

```bash
openssl genrsa -out jane.key 2048 && openssl req -new -key jane.key -out jane.csr -subj "/CN=jane/O=devs"
```
</details>

### Q217. Submit jane's CSR to Kubernetes.
<details><summary>Answer</summary>

```bash
CertificateSigningRequest: {spec: {request: <base64 jane.csr>, signerName: kubernetes.io/kube-apiserver-client, usages: [client auth]}}
```
</details>

### Q218. Approve jane's CSR and save the certificate.
<details><summary>Answer</summary>

```bash
k certificate approve jane && k get csr jane -o jsonpath='{.status.certificate}' | base64 -d > jane.crt
```
</details>

### Q219. Add user jane to your kubeconfig.
<details><summary>Answer</summary>

```bash
k config set-credentials jane --client-key=jane.key --client-certificate=jane.crt --embed-certs && k config set-context jane --cluster=kubernetes --user=jane
```
</details>

### Q220. Where are the control plane static pod manifests?
<details><summary>Answer</summary>

```bash
/etc/kubernetes/manifests/
```
</details>

### Q221. Where are the cluster certificates?
<details><summary>Answer</summary>

```bash
/etc/kubernetes/pki/
```
</details>

### Q222. Check certificate expiration with kubeadm.
<details><summary>Answer</summary>

```bash
sudo kubeadm certs check-expiration
```
</details>

### Q223. Renew all certificates with kubeadm.
<details><summary>Answer</summary>

```bash
sudo kubeadm certs renew all   # then restart the control plane static pods
```
</details>

### Q224. Show the SANs of the API server certificate.
<details><summary>Answer</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -text | grep -A1 "Subject Alternative Name"
```
</details>

### Q225. Show the expiry date of a certificate.
<details><summary>Answer</summary>

```bash
openssl x509 -in /etc/kubernetes/pki/apiserver.crt -noout -enddate
```
</details>

### Q226. Print the join command for a new worker.
<details><summary>Answer</summary>

```bash
kubeadm token create --print-join-command
```
</details>

### Q227. List bootstrap tokens.
<details><summary>Answer</summary>

```bash
kubeadm token list
```
</details>

### Q228. Initialise a control plane with pod CIDR 10.244.0.0/16.
<details><summary>Answer</summary>

```bash
sudo kubeadm init --pod-network-cidr=10.244.0.0/16
```
</details>

### Q229. Initialise an HA control plane behind a load balancer.
<details><summary>Answer</summary>

```bash
sudo kubeadm init --control-plane-endpoint=lb.example.com:6443 --upload-certs
```
</details>

### Q230. Join an extra control-plane node.
<details><summary>Answer</summary>

```bash
sudo kubeadm join lb.example.com:6443 --token <t> --discovery-token-ca-cert-hash <h> --control-plane --certificate-key <k>
```
</details>

### Q231. Show the kubeadm cluster configuration.
<details><summary>Answer</summary>

```bash
k -n kube-system get cm kubeadm-config -o yaml
```
</details>

### Q232. Which versions can the cluster upgrade to?
<details><summary>Answer</summary>

```bash
sudo kubeadm upgrade plan
```
</details>

### Q233. Upgrade the first control-plane node to v1.32.0.
<details><summary>Answer</summary>

```bash
sudo kubeadm upgrade apply v1.32.0
```
</details>

### Q234. Upgrade the kubelet configuration on a worker.
<details><summary>Answer</summary>

```bash
sudo kubeadm upgrade node
```
</details>

### Q235. Drain node `w1` before maintenance.
<details><summary>Answer</summary>

```bash
k drain w1 --ignore-daemonsets --delete-emptydir-data
```
</details>

### Q236. Mark node `w1` unschedulable without evicting pods.
<details><summary>Answer</summary>

```bash
k cordon w1
```
</details>

### Q237. Make node `w1` schedulable again.
<details><summary>Answer</summary>

```bash
k uncordon w1
```
</details>

### Q238. Stop apt from upgrading the Kubernetes packages.
<details><summary>Answer</summary>

```bash
sudo apt-mark hold kubeadm kubelet kubectl
```
</details>

### Q239. Show the kubelet version of each node.
<details><summary>Answer</summary>

```bash
k get nodes -o wide
```
</details>

### Q240. Remove node `w3` from the cluster.
<details><summary>Answer</summary>

```bash
k drain w3 --ignore-daemonsets --delete-emptydir-data && k delete node w3   # then on w3: sudo kubeadm reset
```
</details>

### Q241. Take an etcd snapshot to /opt/etcd.db.
<details><summary>Answer</summary>

```bash
ETCDCTL_API=3 etcdctl --endpoints=https://127.0.0.1:2379 --cacert=/etc/kubernetes/pki/etcd/ca.crt --cert=/etc/kubernetes/pki/etcd/server.crt --key=/etc/kubernetes/pki/etcd/server.key snapshot save /opt/etcd.db
```
</details>

### Q242. Verify an etcd snapshot.
<details><summary>Answer</summary>

```bash
etcdutl snapshot status /opt/etcd.db -w table
```
</details>

### Q243. Restore an etcd snapshot to /var/lib/etcd-new.
<details><summary>Answer</summary>

```bash
etcdutl snapshot restore /opt/etcd.db --data-dir /var/lib/etcd-new   # then point the hostPath in etcd.yaml to it
```
</details>

### Q244. List etcd members.
<details><summary>Answer</summary>

```bash
ETCDCTL_API=3 etcdctl <same endpoint and cert flags> member list -w table
```
</details>

### Q245. Check etcd health.
<details><summary>Answer</summary>

```bash
ETCDCTL_API=3 etcdctl <same endpoint and cert flags> endpoint health
```
</details>

### Q246. Find the etcd data directory.
<details><summary>Answer</summary>

```bash
grep data-dir /etc/kubernetes/manifests/etcd.yaml
```
</details>

### Q247. Check whether a Secret is encrypted at rest in etcd.
<details><summary>Answer</summary>

```bash
ETCDCTL_API=3 etcdctl <flags> get /registry/secrets/default/mysecret | hexdump -C   # plain text = not encrypted
```
</details>

### Q248. Enable encryption at rest for Secrets.
<details><summary>Answer</summary>

```bash
EncryptionConfiguration with aescbc -> --encryption-provider-config on kube-apiserver -> k get secrets -A -o json | k replace -f -
```
</details>

### Q249. Enable admission plugins on the API server.
<details><summary>Answer</summary>

```bash
edit /etc/kubernetes/manifests/kube-apiserver.yaml: --enable-admission-plugins=NodeRestriction,LimitRanger
```
</details>

### Q250. Which admission plugins are enabled?
<details><summary>Answer</summary>

```bash
grep enable-admission-plugins /etc/kubernetes/manifests/kube-apiserver.yaml
```
</details>

### Q251. Which authorization modes does the cluster use?
<details><summary>Answer</summary>

```bash
grep authorization-mode /etc/kubernetes/manifests/kube-apiserver.yaml
```
</details>

### Q252. Where is the kubelet config file?
<details><summary>Answer</summary>

```bash
systemctl cat kubelet | grep -i config   # usually /var/lib/kubelet/config.yaml
```
</details>

### Q253. Which container runtime do the nodes use?
<details><summary>Answer</summary>

```bash
k get nodes -o wide   # CONTAINER-RUNTIME column
```
</details>

### Q254. List all containers on a node.
<details><summary>Answer</summary>

```bash
sudo crictl ps -a
```
</details>

### Q255. List images on a node.
<details><summary>Answer</summary>

```bash
sudo crictl images
```
</details>

### Q256. Pull an image directly on a node.
<details><summary>Answer</summary>

```bash
sudo crictl pull nginx:1.27
```
</details>

### Q257. What do CRI, CNI and CSI stand for?
<details><summary>Answer</summary>

```bash
Container Runtime Interface, Container Network Interface, Container Storage Interface.
```
</details>

### Q258. Add the bitnami Helm repository.
<details><summary>Answer</summary>

```bash
helm repo add bitnami https://charts.bitnami.com/bitnami && helm repo update
```
</details>

### Q259. List available versions of a chart.
<details><summary>Answer</summary>

```bash
helm search repo bitnami/nginx --versions | head
```
</details>

### Q260. Install a specific chart version in a new namespace.
<details><summary>Answer</summary>

```bash
helm install web bitnami/nginx --version 18.2.0 -n web --create-namespace
```
</details>

### Q261. Save a chart's default values to a file.
<details><summary>Answer</summary>

```bash
helm show values bitnami/nginx > values.yaml
```
</details>

### Q262. List Helm releases in all namespaces.
<details><summary>Answer</summary>

```bash
helm ls -A
```
</details>

### Q263. Upgrade release `web`, installing it if missing.
<details><summary>Answer</summary>

```bash
helm upgrade --install web bitnami/nginx -n web
```
</details>

### Q264. Roll back release `web` to revision 1.
<details><summary>Answer</summary>

```bash
helm rollback web 1 -n web
```
</details>

### Q265. Show the manifests Helm deployed for `web`.
<details><summary>Answer</summary>

```bash
helm get manifest web -n web
```
</details>

### Q266. Install a chart from a local directory.
<details><summary>Answer</summary>

```bash
helm install mychart ./mychart
```
</details>

### Q267. Download and unpack a chart.
<details><summary>Answer</summary>

```bash
helm pull bitnami/nginx --untar
```
</details>

### Q268. Render a Kustomize overlay without applying it.
<details><summary>Answer</summary>

```bash
k kustomize overlays/prod
```
</details>

### Q269. Apply a Kustomize directory.
<details><summary>Answer</summary>

```bash
k apply -k overlays/prod
```
</details>

### Q270. Set an image tag with the kustomize CLI.
<details><summary>Answer</summary>

```bash
cd overlays/prod && kustomize edit set image nginx=nginx:1.27
```
</details>

### Q271. Add a common label with Kustomize.
<details><summary>Answer</summary>

```bash
labels: [{pairs: {team: core}, includeSelectors: false}]
```
</details>

### Q272. Change replicas in a Kustomize overlay.
<details><summary>Answer</summary>

```bash
replicas: [{name: shop, count: 3}]
```
</details>

### Q273. Generate a Secret with Kustomize.
<details><summary>Answer</summary>

```bash
secretGenerator: [{name: creds, literals: [password=s3cret]}]
```
</details>

### Q274. List all CRDs.
<details><summary>Answer</summary>

```bash
k get crd
```
</details>

### Q275. Show the schema of a custom resource.
<details><summary>Answer</summary>

```bash
k explain <kind>.spec
```
</details>

### Q276. What happens to custom objects when their CRD is deleted?
<details><summary>Answer</summary>

```bash
They are all deleted with it.
```
</details>

### Q277. Find the operator that manages a CRD.
<details><summary>Answer</summary>

```bash
k get deploy -A | grep -i <group-or-name>   # check its logs and RBAC
```
</details>
