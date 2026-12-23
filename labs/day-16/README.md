# Day 16: Upgrade a cluster with kubeadm

**Domain:** Cluster Architecture

Use the Day 15 cluster. Upgrade one minor version (e.g. 1.31 -> 1.32). Never skip minor versions.

## Control plane
```bash
# switch the apt repo to the next minor version
sudo sed -i 's/v1.31/v1.32/' /etc/apt/sources.list.d/kubernetes.list && sudo apt-get update
apt-cache madison kubeadm | head -3
sudo apt-mark unhold kubeadm && sudo apt-get install -y kubeadm=1.32.*-* && sudo apt-mark hold kubeadm
sudo kubeadm upgrade plan
sudo kubeadm upgrade apply v1.32.x
kubectl drain cp1 --ignore-daemonsets
sudo apt-mark unhold kubelet kubectl && sudo apt-get install -y kubelet=1.32.*-* kubectl=1.32.*-* && sudo apt-mark hold kubelet kubectl
sudo systemctl daemon-reload && sudo systemctl restart kubelet
kubectl uncordon cp1
```

## Each worker
```bash
# upgrade kubeadm package as above, then:
sudo kubeadm upgrade node
kubectl drain w1 --ignore-daemonsets      # from the control plane
# upgrade kubelet + kubectl, restart kubelet
kubectl uncordon w1
```

## Check yourself
- `kubeadm upgrade apply` (first control plane) vs `kubeadm upgrade node` (others): difference?
- Which component version skew is allowed between kubelet and kube-apiserver?

## What I learned
-
