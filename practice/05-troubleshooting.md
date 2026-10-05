# Troubleshooting

### Q278. A pod is Pending. First command?
<details><summary>Answer</summary>

```bash
k describe po <pod> | tail   # events: Insufficient cpu, taints, unbound PVC, nodeSelector
```
</details>
