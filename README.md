# kubernetes-path

My path to the **CKA (Certified Kubernetes Administrator)**: study notes, hands-on labs and manifests, committed as I learn.

Started: **2026-12-23**

## Exam domains

| # | Domain | Weight | Notes |
|---|--------|--------|-------|
| 1 | Cluster Architecture, Installation & Configuration | 25% | [01-cluster-architecture](01-cluster-architecture/) |
| 2 | Workloads & Scheduling | 15% | [02-workloads-scheduling](02-workloads-scheduling/) |
| 3 | Services & Networking | 20% | [03-services-networking](03-services-networking/) |
| 4 | Storage | 10% | [04-storage](04-storage/) |
| 5 | Troubleshooting | 30% | [05-troubleshooting](05-troubleshooting/) |

## Curriculum checklist

### 1. Cluster Architecture, Installation & Configuration
- [ ] Manage role-based access control (RBAC)
- [ ] Prepare infrastructure and install a cluster with kubeadm
- [ ] Manage the lifecycle of a cluster (upgrades with kubeadm)
- [ ] Implement and configure a highly available control plane
- [ ] Use Helm and Kustomize to install cluster components
- [ ] Understand extension interfaces (CNI, CSI, CRI)
- [ ] Understand CRDs, install and configure operators
- [ ] Back up and restore etcd

### 2. Workloads & Scheduling
- [ ] Deployments, rolling updates and rollbacks
- [ ] ConfigMaps and Secrets
- [ ] Workload autoscaling (HPA)
- [ ] Self-healing primitives (probes, restart policies, ReplicaSets)
- [ ] Pod admission and scheduling (resource limits, node affinity, taints/tolerations)

### 3. Services & Networking
- [ ] Pod-to-pod connectivity
- [ ] NetworkPolicies
- [ ] Service types: ClusterIP, NodePort, LoadBalancer, endpoints
- [ ] Gateway API for Ingress traffic
- [ ] Ingress controllers and Ingress resources
- [ ] CoreDNS

### 4. Storage
- [ ] StorageClasses and dynamic provisioning
- [ ] Volume types, access modes and reclaim policies
- [ ] PersistentVolumes and PersistentVolumeClaims

### 5. Troubleshooting
- [ ] Troubleshoot clusters and nodes
- [ ] Troubleshoot cluster components (kubelet, API server, scheduler, etcd)
- [ ] Monitor cluster and application resource usage
- [ ] Manage and evaluate container output streams (logs)
- [ ] Troubleshoot services and networking

## Repo layout

```
01-05-*/        notes per exam domain
labs/day-XX/    hands-on exercises and manifests, one folder per study day
cheatsheets/    kubectl commands and exam shortcuts
archive/        older, unrelated work (Python exercises)
```

## Study log

| Date | What I did |
|------|------------|
| 2026-12-23 | Set up the repo, curriculum checklist, kubectl cheatsheet, Day 1 lab (pods & imperative commands) |

## Resources
- [CKA curriculum (CNCF)](https://github.com/cncf/curriculum)
- [Kubernetes docs](https://kubernetes.io/docs/) (allowed during the exam)
- [killer.sh](https://killer.sh) exam simulator (2 sessions included with the exam)
