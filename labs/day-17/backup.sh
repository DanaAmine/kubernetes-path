#!/usr/bin/env bash
# Take an etcd snapshot on a kubeadm control-plane node. Run with sudo.
set -euo pipefail
OUT=${1:-/opt/backup/etcd-snap.db}
mkdir -p "$(dirname "$OUT")"

ETCDCTL_API=3 etcdctl \
  --endpoints=https://127.0.0.1:2379 \
  --cacert=/etc/kubernetes/pki/etcd/ca.crt \
  --cert=/etc/kubernetes/pki/etcd/server.crt \
  --key=/etc/kubernetes/pki/etcd/server.key \
  snapshot save "$OUT"

etcdutl snapshot status "$OUT" -w table
