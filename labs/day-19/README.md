# Day 19: Kustomize

**Domain:** Cluster Architecture (install cluster components with Kustomize)

## Layout
```
base/            deployment + service + kustomization
overlays/dev     1 replica, namespace dev, name prefix dev-
overlays/prod    3 replicas, namespace prod, image tag pinned, extra label
```

## Tasks
1. Render each overlay: `k kustomize overlays/dev` and `overlays/prod`. Compare.
2. Apply prod with `k apply -k overlays/prod`.
3. Add a ConfigMap generator to dev. Why does the ConfigMap name get a hash suffix?
4. Delete everything created by the prod overlay with one command.

## Solutions
<details><summary>Show</summary>

```bash
diff <(k kustomize overlays/dev) <(k kustomize overlays/prod)
k create ns prod; k apply -k overlays/prod
# configMapGenerator -> name-<hash>: changing content changes the name, which triggers a rollout
k delete -k overlays/prod
```
</details>

## What I learned
-
