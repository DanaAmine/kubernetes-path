# kubectl cheatsheet

## Exam setup (run first)
```bash
alias k=kubectl
export do="--dry-run=client -o yaml"   # k run nginx --image=nginx $do > pod.yaml
export now="--force --grace-period 0"  # k delete pod x $now
source <(kubectl completion bash); complete -o default -F __start_kubectl k
```

## Context & namespaces
```bash
k config get-contexts
k config use-context <ctx>
k config set-context --current --namespace=<ns>
```

## Generate YAML instead of writing it
```bash
k run nginx --image=nginx $do > pod.yaml
k create deploy web --image=nginx --replicas=3 $do > deploy.yaml
k expose deploy web --port=80 --target-port=80 --type=NodePort $do > svc.yaml
k create cm app-config --from-literal=ENV=prod $do
k create secret generic db --from-literal=password=s3cr3t $do
k create job hello --image=busybox $do -- echo hi
k create cronjob hello --image=busybox --schedule="*/5 * * * *" $do -- echo hi
k create role pod-reader --verb=get,list,watch --resource=pods $do
k create rolebinding rb --role=pod-reader --user=jane $do
```

## Inspect
```bash
k get po -A -o wide
k describe po <pod>
k logs <pod> [-c container] [--previous]
k get events --sort-by=.metadata.creationTimestamp
k top nodes / k top pods
k explain pod.spec.containers --recursive | less
k auth can-i create pods --as=jane -n dev
```

## Rollouts
```bash
k set image deploy/web nginx=nginx:1.27
k rollout status deploy/web
k rollout history deploy/web
k rollout undo deploy/web --to-revision=1
k scale deploy/web --replicas=5
```

## Nodes
```bash
k cordon <node> ; k drain <node> --ignore-daemonsets --delete-emptydir-data ; k uncordon <node>
k taint nodes <node> key=value:NoSchedule      # add
k taint nodes <node> key=value:NoSchedule-     # remove
```

## Debug
```bash
k run tmp --image=busybox:1.36 --rm -it --restart=Never -- sh
k exec -it <pod> -- sh
k debug node/<node> -it --image=busybox
```
