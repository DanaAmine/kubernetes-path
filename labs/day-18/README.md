# Day 18: Helm

**Domain:** Cluster Architecture (install cluster components with Helm)

## Tasks
1. Add the `bitnami` repo and search for `nginx`.
2. Install release `web` of `bitnami/nginx` in namespace `web` with 2 replicas and service type ClusterIP using [values.yaml](values.yaml).
3. List releases in all namespaces. Show the computed values.
4. Upgrade the release to 3 replicas with `--set`. Check the revision history.
5. Roll back to revision 1. Uninstall.
6. Render templates without installing.

## Solutions
<details><summary>Show</summary>

```bash
helm repo add bitnami https://charts.bitnami.com/bitnami && helm repo update
helm search repo bitnami/nginx
helm install web bitnami/nginx -n web --create-namespace -f values.yaml
helm ls -A
helm get values web -n web --all | head
helm upgrade web bitnami/nginx -n web -f values.yaml --set replicaCount=3
helm history web -n web
helm rollback web 1 -n web
helm template web bitnami/nginx -f values.yaml | less
helm uninstall web -n web
```
</details>

## What I learned
-
