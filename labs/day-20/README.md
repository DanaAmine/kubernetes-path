# Day 20: CRDs and operators

**Domain:** Cluster Architecture

## Tasks
1. Apply [crd.yaml](crd.yaml) (a `Backup` resource). Check it with `k api-resources | grep backup`.
2. Create a `Backup` object. List it with its short name `bk`.
3. Try creating one with `schedule` missing: what validates it?
4. Install an operator (cert-manager) and list the CRDs it added.
5. Explain: what does an operator add on top of a CRD?

## Solutions
<details><summary>Show</summary>

```bash
k apply -f crd.yaml
k explain backup.spec
cat <<YAML | k apply -f -
apiVersion: demo.kubepath.io/v1
kind: Backup
metadata: {name: nightly}
spec: {schedule: "0 2 * * *", retentionDays: 7}
YAML
k get bk
k apply -f https://github.com/cert-manager/cert-manager/releases/latest/download/cert-manager.yaml
k get crd | grep cert-manager
```
The CRD only stores data. The operator is a controller that watches those objects and reconciles real state to match.
</details>

## What I learned
-
