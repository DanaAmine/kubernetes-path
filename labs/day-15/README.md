# Day 15: Install a cluster with kubeadm

**Domain:** Cluster Architecture

Use 2 VMs (Ubuntu 22.04/24.04, 2 CPU, 2 GB RAM): `cp1` and `w1`. Multipass works well on macOS:
`multipass launch -n cp1 -c 2 -m 2G -d 20G` (same for `w1`).

## Steps (both nodes)
Run [prepare-node.sh](prepare-node.sh): disables swap, loads kernel modules, sets sysctls, installs containerd, kubeadm, kubelet, kubectl.

## Control plane
```bash
sudo kubeadm init --pod-network-cidr=192.168.0.0/16
mkdir -p ~/.kube && sudo cp /etc/kubernetes/admin.conf ~/.kube/config && sudo chown $(id -u):$(id -g) ~/.kube/config
kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml
kubeadm token create --print-join-command
```

## Worker
Run the printed `kubeadm join ...` with sudo.

## Check yourself
- Where are the static pod manifests? (`/etc/kubernetes/manifests`)
- Where are the PKI certs? How do you check their expiry? (`kubeadm certs check-expiration`)
- Why are nodes `NotReady` before the CNI is installed?

## What I learned
-
