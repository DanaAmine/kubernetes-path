# Day 22: Troubleshooting nodes and the control plane

**Domain:** Troubleshooting

Use the kubeadm cluster from Day 15. Break one thing at a time, then fix it using only logs.

## Scenarios
1. **kubelet stopped on w1:** `sudo systemctl stop kubelet`. Node goes `NotReady` after ~40s.
2. **Wrong kube-apiserver flag:** edit `/etc/kubernetes/manifests/kube-apiserver.yaml`, change `--etcd-servers` port to 2380.
3. **Scheduler down:** move `kube-scheduler.yaml` out of the manifests dir. New pods stay `Pending` with no events.
4. **Expired/wrong kubeconfig:** break the `server:` line in `~/.kube/config`.

## Toolbox
```bash
k get nodes ; k describe node w1 | grep -A8 Conditions
sudo systemctl status kubelet ; sudo journalctl -u kubelet -n 50 --no-pager
sudo crictl ps -a | grep -E 'apiserver|scheduler|controller|etcd'
sudo crictl logs <container-id>
ls /var/log/pods/ ; sudo tail /var/log/pods/kube-system_kube-apiserver-*/*/*.log
```

## Check yourself
- kubectl does not work because the API server is down: how do you still read its logs?
- Static pods vs normal pods: who restarts them?

## What I learned
-
