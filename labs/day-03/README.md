# Day 03: ConfigMaps and Secrets

**Domain:** Workloads & Scheduling

## Tasks
1. Create ConfigMap `app-config` with `APP_ENV=prod` and `LOG_LEVEL=info` imperatively.
2. Create Secret `db-creds` with `username=admin`, `password=S3cure!`.
3. Apply [pod.yaml](pod.yaml): it loads the ConfigMap as env vars and mounts the Secret as files.
4. Verify inside the pod: `env | grep APP_` and `cat /etc/db/password`.
5. Decode the secret from the CLI.
6. Change `LOG_LEVEL` to `debug`. Does the running pod see it? Why / why not?

## Solutions
<details><summary>Show</summary>

```bash
k create cm app-config --from-literal=APP_ENV=prod --from-literal=LOG_LEVEL=info
k create secret generic db-creds --from-literal=username=admin --from-literal='password=S3cure!'
k apply -f pod.yaml
k exec cfg-demo -- sh -c 'env | grep -E "APP_|LOG_"; cat /etc/db/password'
k get secret db-creds -o jsonpath='{.data.password}' | base64 -d
k edit cm app-config
# env vars are read at container start -> pod must be restarted.
# mounted volumes (not subPath) are updated eventually by the kubelet.
```
</details>

## What I learned
-
