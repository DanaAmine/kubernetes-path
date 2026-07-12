# Cluster Architecture, Installation & Configuration

### Q191. List all contexts in your kubeconfig.
<details><summary>Answer</summary>

```bash
k config get-contexts
```
</details>

### Q192. Switch to context `prod`.
<details><summary>Answer</summary>

```bash
k config use-context prod
```
</details>

### Q193. Set the default namespace of the current context to `dev`.
<details><summary>Answer</summary>

```bash
k config set-context --current --namespace=dev
```
</details>
