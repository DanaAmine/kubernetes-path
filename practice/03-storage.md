# Storage

### Q151. Share an emptyDir volume between two containers.
<details><summary>Answer</summary>

```bash
volumes: [{name: shared, emptyDir: {}}]   # mount it in both containers
```
</details>
