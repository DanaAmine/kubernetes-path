# Day 14: RBAC and ServiceAccounts

**Domain:** Cluster Architecture

## Tasks
1. In namespace `dev`, give user `jane` read-only access to pods and their logs.
2. Give ServiceAccount `dev:ci` permission to manage deployments in `dev` only.
3. Give group `auditors` read access to nodes cluster-wide.
4. Verify every case with `k auth can-i`.
5. Apply [rbac.yaml](rbac.yaml) and compare with your imperative version.
6. Role vs ClusterRole vs RoleBinding to a ClusterRole: when to use each?

## Solutions
<details><summary>Show</summary>

```bash
k create ns dev
k -n dev create role pod-reader --verb=get,list,watch --resource=pods,pods/log
k -n dev create rolebinding jane-read --role=pod-reader --user=jane
k -n dev create sa ci
k -n dev create role deployer --verb=get,list,watch,create,update,patch,delete --resource=deployments
k -n dev create rolebinding ci-deployer --role=deployer --serviceaccount=dev:ci
k create clusterrole node-reader --verb=get,list,watch --resource=nodes
k create clusterrolebinding auditors-nodes --clusterrole=node-reader --group=auditors
k auth can-i get pods/log -n dev --as=jane                          # yes
k auth can-i delete pods -n dev --as=jane                           # no
k auth can-i create deploy -n dev --as=system:serviceaccount:dev:ci # yes
k auth can-i create deploy -n default --as=system:serviceaccount:dev:ci # no
k auth can-i list nodes --as=bob --as-group=auditors                # yes
```
</details>

## What I learned
-
