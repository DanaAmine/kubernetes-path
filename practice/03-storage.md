# Storage

### Q151. Share an emptyDir volume between two containers.
<details><summary>Answer</summary>

```bash
volumes: [{name: shared, emptyDir: {}}]   # mount it in both containers
```
</details>

### Q152. Back an emptyDir with memory, limited to 64Mi.
<details><summary>Answer</summary>

```bash
emptyDir: {medium: Memory, sizeLimit: 64Mi}
```
</details>
