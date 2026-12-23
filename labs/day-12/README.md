# Day 12: Gateway API

**Domain:** Services & Networking (added to the CKA curriculum in 2025)

## Concepts
- **GatewayClass**: which controller implements gateways (like IngressClass).
- **Gateway**: a listener (port, protocol, hostname), owned by the platform team.
- **HTTPRoute**: routing rules attached to a Gateway, owned by app teams.

## Setup
Install the CRDs and a controller (e.g. NGINX Gateway Fabric or Envoy Gateway). Follow its quickstart.
```bash
k apply -f https://github.com/kubernetes-sigs/gateway-api/releases/download/v1.2.0/standard-install.yaml
```

## Tasks
1. Reuse `app1` and `app2` from Day 11.
2. Apply [gateway.yaml](gateway.yaml). Adjust `gatewayClassName` to your controller.
3. Route 90% of `/` traffic to app1 and 10% to app2 (canary). Verify with a loop of curls.
4. Compare: how would you do the canary with Ingress?

## Solutions
<details><summary>Show</summary>

```bash
k get gatewayclass
k apply -f gateway.yaml
k get gateway,httproute
for i in $(seq 20); do curl -s -H 'Host: demo.local' http://<gateway-ip>/; done | sort | uniq -c
```
Ingress has no standard weighting: it needs controller-specific annotations.
</details>

## What I learned
-
