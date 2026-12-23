# Day 11: Ingress

**Domain:** Services & Networking

## Setup
```bash
k apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
```

## Tasks
1. Create deployments `app1` (image `hashicorp/http-echo`, arg `-text=app1`) and `app2` (`-text=app2`), each exposed on port 5678.
2. Apply [ingress.yaml](ingress.yaml): `/app1` -> app1, `/app2` -> app2, host `demo.local`.
3. Test with `curl -H 'Host: demo.local' localhost/app1`.
4. What is `ingressClassName` and what happens if it is missing?
5. Add TLS with a self-signed cert stored in Secret `demo-tls`.

## Solutions
<details><summary>Show</summary>

```bash
for a in app1 app2; do
  k create deploy $a --image=hashicorp/http-echo -- /http-echo -text=$a
  k expose deploy $a --port=5678
done
k apply -f ingress.yaml
openssl req -x509 -nodes -days 30 -newkey rsa:2048 -keyout tls.key -out tls.crt -subj "/CN=demo.local"
k create secret tls demo-tls --cert=tls.crt --key=tls.key
# add spec.tls: [{hosts: [demo.local], secretName: demo-tls}]
```
</details>

## What I learned
-
