# Day 17: etcd backup and restore

**Domain:** Cluster Architecture (appears in almost every CKA exam)

## Find the connection details
```bash
sudo cat /etc/kubernetes/manifests/etcd.yaml | grep -E 'listen-client-urls|cert-file|key-file|trusted-ca-file|data-dir'
```

## Backup
Run [backup.sh](backup.sh) on the control plane.

## Restore
```bash
# 1. create something to prove the restore works later
kubectl create ns after-backup
# 2. restore into a NEW data dir
sudo etcdutl snapshot restore /opt/backup/etcd-snap.db --data-dir /var/lib/etcd-restored
# 3. point the etcd static pod to it: edit /etc/kubernetes/manifests/etcd.yaml
#    hostPath path: /var/lib/etcd  ->  /var/lib/etcd-restored
# 4. wait for etcd and kube-apiserver to restart
watch sudo crictl ps
kubectl get ns    # after-backup is gone
```

## Check yourself
- Why restore into a new directory instead of overwriting?
- `etcdctl snapshot restore` vs `etcdutl snapshot restore`?

## What I learned
-
