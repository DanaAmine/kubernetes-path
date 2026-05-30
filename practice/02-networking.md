# Services & Networking

### Q82. Expose deployment `api` as a ClusterIP service on port 80.
<details><summary>Answer</summary>

```bash
k expose deploy api --port=80
```
</details>

### Q83. Expose pod `web` on port 8080, targeting container port 80.
<details><summary>Answer</summary>

```bash
k expose po web --port=8080 --target-port=80
```
</details>

### Q84. Create NodePort service `api-np` for `api` on node port 30500.
<details><summary>Answer</summary>

```bash
k create svc nodeport api-np --tcp=80:80 --node-port=30500 && k set selector svc api-np app=api
```
</details>

### Q85. Create a ClusterIP service with no selector.
<details><summary>Answer</summary>

```bash
k create service clusterip ext --tcp=80:80
```
</details>

### Q86. Create headless service `db` for pods labelled app=db.
<details><summary>Answer</summary>

```bash
k create svc clusterip db --clusterip=None --tcp=5432:5432 && k set selector svc db app=db
```
</details>

### Q87. Create ExternalName service `google` for www.google.com.
<details><summary>Answer</summary>

```bash
k create service externalname google --external-name=www.google.com
```
</details>

### Q88. Create a LoadBalancer service for `api`.
<details><summary>Answer</summary>

```bash
k expose deploy api --name=api-lb --type=LoadBalancer --port=80
```
</details>

### Q89. List the EndpointSlices of service `api`.
<details><summary>Answer</summary>

```bash
k get endpointslices -l kubernetes.io/service-name=api
```
</details>

### Q90. Service `api` has no endpoints: first check.
<details><summary>Answer</summary>

```bash
k get svc api -o jsonpath='{.spec.selector}'; k get po --show-labels   # selector must match pod labels
```
</details>

### Q91. Get the ClusterIP of service `api`.
<details><summary>Answer</summary>

```bash
k get svc api -o jsonpath='{.spec.clusterIP}'
```
</details>

### Q92. Find the service CIDR of the cluster.
<details><summary>Answer</summary>

```bash
grep service-cluster-ip-range /etc/kubernetes/manifests/kube-apiserver.yaml
```
</details>

### Q93. Find the pod CIDR of each node.
<details><summary>Answer</summary>

```bash
k get nodes -o jsonpath='{range .items[*]}{.metadata.name} {.spec.podCIDR}{"\n"}{end}'
```
</details>

### Q94. Resolve service `api` in namespace `prod` from another namespace.
<details><summary>Answer</summary>

```bash
nslookup api.prod.svc.cluster.local
```
</details>

### Q95. Resolve pod IP 10.244.1.5 in namespace `prod` by DNS.
<details><summary>Answer</summary>

```bash
nslookup 10-244-1-5.prod.pod.cluster.local
```
</details>

### Q96. Check which DNS server a pod uses.
<details><summary>Answer</summary>

```bash
k exec web -- cat /etc/resolv.conf
```
</details>

### Q97. Find the CoreDNS service IP.
<details><summary>Answer</summary>

```bash
k -n kube-system get svc kube-dns
```
</details>

### Q98. Make CoreDNS forward `corp.local` to 10.0.0.53.
<details><summary>Answer</summary>

```bash
k -n kube-system edit cm coredns   # add block: corp.local:53 { forward . 10.0.0.53 }
```
</details>

### Q99. Restart CoreDNS after a config change.
<details><summary>Answer</summary>

```bash
k -n kube-system rollout restart deploy coredns
```
</details>

### Q100. Give a pod a custom DNS config.
<details><summary>Answer</summary>

```bash
spec: {dnsPolicy: None, dnsConfig: {nameservers: [1.1.1.1], searches: [corp.local]}}
```
</details>

### Q101. Which mode is kube-proxy using?
<details><summary>Answer</summary>

```bash
k -n kube-system get cm kube-proxy -o yaml | grep mode; k -n kube-system logs -l k8s-app=kube-proxy | grep -i proxier
```
</details>

### Q102. Where is the CNI configuration on a node?
<details><summary>Answer</summary>

```bash
ls /etc/cni/net.d/ /opt/cni/bin/
```
</details>

### Q103. Which CNI plugin is installed?
<details><summary>Answer</summary>

```bash
ls /etc/cni/net.d/; k -n kube-system get po | grep -Ei 'calico|cilium|flannel'
```
</details>

### Q104. Test connectivity from pod `a` to pod `b` on port 80.
<details><summary>Answer</summary>

```bash
k exec a -- wget -qO- -T2 $(k get po b -o jsonpath='{.status.podIP}'):80
```
</details>

### Q105. Deny all ingress in namespace `prod`.
<details><summary>Answer</summary>

```bash
spec: {podSelector: {}, policyTypes: [Ingress]}
```
</details>

### Q106. Deny all egress in namespace `prod`.
<details><summary>Answer</summary>

```bash
spec: {podSelector: {}, policyTypes: [Egress]}
```
</details>

### Q107. Allow all ingress to every pod in namespace `prod`.
<details><summary>Answer</summary>

```bash
spec: {podSelector: {}, ingress: [{}]}
```
</details>

### Q108. Allow ingress to `app=db` only from `app=api` on port 5432.
<details><summary>Answer</summary>

```bash
spec: {podSelector: {matchLabels: {app: db}}, ingress: [{from: [{podSelector: {matchLabels: {app: api}}}], ports: [{port: 5432}]}]}
```
</details>

### Q109. Allow ingress only from namespace `monitoring`.
<details><summary>Answer</summary>

```bash
from: [{namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: monitoring}}}]
```
</details>

### Q110. Allow pods `role=web` in namespace `frontend` (AND rule).
<details><summary>Answer</summary>

```bash
from: [{namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: frontend}}, podSelector: {matchLabels: {role: web}}}]   # one item = AND
```
</details>

### Q111. Allow namespace `frontend` OR pods `role=web` (OR rule).
<details><summary>Answer</summary>

```bash
from: [{namespaceSelector: {...}}, {podSelector: {...}}]   # two items = OR
```
</details>

### Q112. Allow egress to 10.0.0.0/24 except 10.0.0.5.
<details><summary>Answer</summary>

```bash
egress: [{to: [{ipBlock: {cidr: 10.0.0.0/24, except: [10.0.0.5/32]}}]}]
```
</details>

### Q113. Allow DNS egress for all pods in a namespace.
<details><summary>Answer</summary>

```bash
egress: [{to: [{namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: kube-system}}}], ports: [{port: 53, protocol: UDP}, {port: 53, protocol: TCP}]}]
```
</details>

### Q114. Allow ingress on ports 8000 to 9000.
<details><summary>Answer</summary>

```bash
ports: [{protocol: TCP, port: 8000, endPort: 9000}]
```
</details>

### Q115. List NetworkPolicies in all namespaces.
<details><summary>Answer</summary>

```bash
k get netpol -A
```
</details>

### Q116. Which pods and rules does NetworkPolicy `np` cover?
<details><summary>Answer</summary>

```bash
k describe netpol np
```
</details>

### Q117. Create Ingress `simple` routing host a.com to service `a:80`.
<details><summary>Answer</summary>

```bash
k create ingress simple --rule="a.com/*=a:80"
```
</details>

### Q118. Create an Ingress with /a to svc-a and /b to svc-b.
<details><summary>Answer</summary>

```bash
k create ingress two --rule="/a=svc-a:80" --rule="/b=svc-b:80"
```
</details>

### Q119. Create an Ingress for a.com with TLS from Secret `tls-a`.
<details><summary>Answer</summary>

```bash
k create ingress sec --rule="a.com/*=a:80,tls=tls-a"
```
</details>

### Q120. Create a TLS Secret from cert and key files.
<details><summary>Answer</summary>

```bash
k create secret tls tls-a --cert=tls.crt --key=tls.key
```
</details>

### Q121. Create an Ingress that uses IngressClass `nginx`.
<details><summary>Answer</summary>

```bash
k create ingress x --class=nginx --rule="/=a:80"
```
</details>

### Q122. Which IngressClass is the default?
<details><summary>Answer</summary>

```bash
k get ingressclass -o yaml | grep is-default-class
```
</details>

### Q123. pathType Exact vs Prefix?
<details><summary>Answer</summary>

```bash
Exact matches /foo only. Prefix matches /foo, /foo/ and /foo/bar (by path element).
```
</details>

### Q124. Rewrite the target path with ingress-nginx.
<details><summary>Answer</summary>

```bash
metadata: {annotations: {nginx.ingress.kubernetes.io/rewrite-target: /}}
```
</details>

### Q125. Install the Gateway API standard CRDs.
<details><summary>Answer</summary>

```bash
k apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.2.0/standard-install.yaml
```
</details>

### Q126. List GatewayClasses and Gateways.
<details><summary>Answer</summary>

```bash
k get gatewayclass,gateway -A
```
</details>

### Q127. Create a Gateway that listens on HTTP port 80.
<details><summary>Answer</summary>

```bash
spec: {gatewayClassName: <class>, listeners: [{name: http, protocol: HTTP, port: 80}]}
```
</details>

### Q128. Attach an HTTPRoute to Gateway `gw` sending all traffic to `api:80`.
<details><summary>Answer</summary>

```bash
spec: {parentRefs: [{name: gw}], rules: [{backendRefs: [{name: api, port: 80}]}]}
```
</details>

### Q129. Route requests with header `x-version: v2` to `api-v2`.
<details><summary>Answer</summary>

```bash
rules: [{matches: [{headers: [{name: x-version, value: v2}]}], backendRefs: [{name: api-v2, port: 80}]}]
```
</details>

### Q130. Split traffic 80/20 between `api` and `api-v2`.
<details><summary>Answer</summary>

```bash
backendRefs: [{name: api, port: 80, weight: 80}, {name: api-v2, port: 80, weight: 20}]
```
</details>

### Q131. Redirect HTTP to HTTPS with an HTTPRoute.
<details><summary>Answer</summary>

```bash
filters: [{type: RequestRedirect, requestRedirect: {scheme: https, statusCode: 301}}]
```
</details>

### Q132. Add a request header with an HTTPRoute.
<details><summary>Answer</summary>

```bash
filters: [{type: RequestHeaderModifier, requestHeaderModifier: {add: [{name: x-env, value: prod}]}}]
```
</details>

### Q133. Terminate TLS on a Gateway listener.
<details><summary>Answer</summary>

```bash
listeners: [{name: https, protocol: HTTPS, port: 443, tls: {mode: Terminate, certificateRefs: [{name: tls-a}]}}]
```
</details>

### Q134. Let HTTPRoutes from every namespace attach to a listener.
<details><summary>Answer</summary>

```bash
allowedRoutes: {namespaces: {from: All}}
```
</details>

### Q135. An HTTPRoute points to a service in another namespace: what is needed?
<details><summary>Answer</summary>

```bash
A ReferenceGrant in the service's namespace allowing HTTPRoutes from the route's namespace.
```
</details>

### Q136. Find why an HTTPRoute is not accepted.
<details><summary>Answer</summary>

```bash
k describe httproute <name>   # status.parents[].conditions
```
</details>

### Q137. Forward localhost:8080 to service `api` port 80.
<details><summary>Answer</summary>

```bash
k port-forward svc/api 8080:80
```
</details>

### Q138. Call the API through kubectl proxy.
<details><summary>Answer</summary>

```bash
k proxy --port=8001 & curl localhost:8001/api/v1/namespaces/default/pods
```
</details>

### Q139. Keep a client on the same backend pod.
<details><summary>Answer</summary>

```bash
spec: {sessionAffinity: ClientIP}
```
</details>

### Q140. Preserve the client source IP on NodePort `api-np`.
<details><summary>Answer</summary>

```bash
k patch svc api-np -p '{"spec":{"externalTrafficPolicy":"Local"}}'
```
</details>

### Q141. Change service `api` from ClusterIP to NodePort.
<details><summary>Answer</summary>

```bash
k patch svc api -p '{"spec":{"type":"NodePort"}}'
```
</details>

### Q142. Find the node port assigned to `api-np`.
<details><summary>Answer</summary>

```bash
k get svc api-np -o jsonpath='{.spec.ports[0].nodePort}'
```
</details>

### Q143. What is the default NodePort range?
<details><summary>Answer</summary>

```bash
30000-32767, set by --service-node-port-range on kube-apiserver.
```
</details>

### Q144. Show the iptables rules kube-proxy made for service `api`.
<details><summary>Answer</summary>

```bash
sudo iptables-save | grep 'default/api'
```
</details>

### Q145. Check IP forwarding on a node.
<details><summary>Answer</summary>

```bash
sysctl net.ipv4.ip_forward
```
</details>

### Q146. List every node's InternalIP.
<details><summary>Answer</summary>

```bash
k get nodes -o jsonpath='{range .items[*]}{.metadata.name} {.status.addresses[?(@.type=="InternalIP")].address}{"\n"}{end}'
```
</details>

### Q147. Start a network debug pod with curl, dig and nc.
<details><summary>Answer</summary>

```bash
k run net --image=nicolaka/netshoot --rm -it -- bash
```
</details>

### Q148. Check that kubernetes.default resolves.
<details><summary>Answer</summary>

```bash
k run d --image=busybox:1.36 --rm -it --restart=Never -- nslookup kubernetes.default
```
</details>

### Q149. Expose two ports on one service.
<details><summary>Answer</summary>

```bash
ports: [{name: http, port: 80, targetPort: 8080}, {name: metrics, port: 9090}]
```
</details>

### Q150. Use a named targetPort.
<details><summary>Answer</summary>

```bash
targetPort: http   # matches containers[].ports[].name
```
</details>
