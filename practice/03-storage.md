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

### Q153. Mount the node's /var/log read-only.
<details><summary>Answer</summary>

```bash
volumes: [{name: logs, hostPath: {path: /var/log, type: Directory}}]   # volumeMounts: readOnly: true
```
</details>

### Q154. Create PV `pv1`: 2Gi, RWO, hostPath /mnt/pv1.
<details><summary>Answer</summary>

```bash
spec: {capacity: {storage: 2Gi}, accessModes: [ReadWriteOnce], hostPath: {path: /mnt/pv1}}
```
</details>

### Q155. Create PVC `c1`: 1Gi, RWO, storageClassName manual.
<details><summary>Answer</summary>

```bash
spec: {storageClassName: manual, accessModes: [ReadWriteOnce], resources: {requests: {storage: 1Gi}}}
```
</details>

### Q156. Why is PVC `c1` Pending?
<details><summary>Answer</summary>

```bash
k describe pvc c1   # no PV with matching class/size/access mode, or WaitForFirstConsumer
```
</details>

### Q157. Bind PVC `c1` to PV `pv1` explicitly.
<details><summary>Answer</summary>

```bash
PVC spec: {volumeName: pv1}
```
</details>

### Q158. Mount PVC `c1` into a pod at /data.
<details><summary>Answer</summary>

```bash
volumes: [{name: d, persistentVolumeClaim: {claimName: c1}}]   # volumeMounts: [{name: d, mountPath: /data}]
```
</details>

### Q159. List PVs sorted by capacity.
<details><summary>Answer</summary>

```bash
k get pv --sort-by=.spec.capacity.storage
```
</details>

### Q160. Change the reclaim policy of `pv1` to Retain.
<details><summary>Answer</summary>

```bash
k patch pv pv1 -p '{"spec":{"persistentVolumeReclaimPolicy":"Retain"}}'
```
</details>

### Q161. Make a Released PV Available again.
<details><summary>Answer</summary>

```bash
k patch pv pv1 -p '{"spec":{"claimRef":null}}'
```
</details>

### Q162. What happens to the data with reclaim policy Delete?
<details><summary>Answer</summary>

```bash
Deleting the PVC deletes the PV and the underlying storage.
```
</details>

### Q163. List StorageClasses and find the default.
<details><summary>Answer</summary>

```bash
k get sc   # look for (default)
```
</details>

### Q164. Make StorageClass `fast` the default.
<details><summary>Answer</summary>

```bash
k patch sc fast -p '{"metadata":{"annotations":{"storageclass.kubernetes.io/is-default-class":"true"}}}'
```
</details>

### Q165. Remove the default flag from StorageClass `standard`.
<details><summary>Answer</summary>

```bash
k patch sc standard -p '{"metadata":{"annotations":{"storageclass.kubernetes.io/is-default-class":"false"}}}'
```
</details>

### Q166. Create StorageClass `slow` with WaitForFirstConsumer and Retain.
<details><summary>Answer</summary>

```bash
{apiVersion: storage.k8s.io/v1, kind: StorageClass, metadata: {name: slow}, provisioner: rancher.io/local-path, reclaimPolicy: Retain, volumeBindingMode: WaitForFirstConsumer}
```
</details>

### Q167. Allow volume expansion on a StorageClass.
<details><summary>Answer</summary>

```bash
allowVolumeExpansion: true
```
</details>

### Q168. Expand PVC `c1` to 2Gi.
<details><summary>Answer</summary>

```bash
k patch pvc c1 -p '{"spec":{"resources":{"requests":{"storage":"2Gi"}}}}'
```
</details>

### Q169. Which CSI drivers are installed?
<details><summary>Answer</summary>

```bash
k get csidrivers
```
</details>

### Q170. Which nodes report CSI drivers?
<details><summary>Answer</summary>

```bash
k get csinodes
```
</details>

### Q171. Show VolumeAttachments.
<details><summary>Answer</summary>

```bash
k get volumeattachments
```
</details>

### Q172. Explain RWO, ROX, RWX and RWOP.
<details><summary>Answer</summary>

```bash
RWO: one node read-write. ROX: many nodes read-only. RWX: many nodes read-write. RWOP: one pod read-write.
```
</details>

### Q173. Names of PVCs created by StatefulSet volumeClaimTemplates?
<details><summary>Answer</summary>

```bash
<template>-<statefulset>-<ordinal>, e.g. data-db-0
```
</details>

### Q174. Does deleting a StatefulSet delete its PVCs?
<details><summary>Answer</summary>

```bash
Not by default. See spec.persistentVolumeClaimRetentionPolicy.
```
</details>

### Q175. Mount one ConfigMap key as a single file.
<details><summary>Answer</summary>

```bash
volumeMounts: [{name: cfg, mountPath: /etc/app/app.conf, subPath: app.conf}]
```
</details>

### Q176. Why doesn't a subPath mount update when the ConfigMap changes?
<details><summary>Answer</summary>

```bash
subPath is bind-mounted once. Only whole-volume mounts are refreshed by the kubelet.
```
</details>

### Q177. Project a Secret and a ConfigMap into one directory.
<details><summary>Answer</summary>

```bash
volumes: [{name: all, projected: {sources: [{secret: {name: s}}, {configMap: {name: c}}]}}]
```
</details>

### Q178. Mount a Secret with file mode 0400.
<details><summary>Answer</summary>

```bash
secret: {secretName: s, defaultMode: 0400}
```
</details>

### Q179. Mount the pod's labels as a file (downward API).
<details><summary>Answer</summary>

```bash
volumes: [{name: info, downwardAPI: {items: [{path: labels, fieldRef: {fieldPath: metadata.labels}}]}}]
```
</details>

### Q180. Expose the container's memory limit as env var MEM.
<details><summary>Answer</summary>

```bash
env: [{name: MEM, valueFrom: {resourceFieldRef: {resource: limits.memory}}}]
```
</details>

### Q181. Find which pod uses PVC `c1`.
<details><summary>Answer</summary>

```bash
k get po -o json | jq -r '.items[] | select(.spec.volumes[]?.persistentVolumeClaim.claimName=="c1") | .metadata.name'
```
</details>

### Q182. Why is PVC `c1` stuck Terminating?
<details><summary>Answer</summary>

```bash
The kubernetes.io/pvc-protection finalizer: a pod still uses it.
```
</details>

### Q183. Create a VolumeSnapshot of PVC `c1`.
<details><summary>Answer</summary>

```bash
{apiVersion: snapshot.storage.k8s.io/v1, kind: VolumeSnapshot, metadata: {name: snap1}, spec: {volumeSnapshotClassName: csi-snap, source: {persistentVolumeClaimName: c1}}}
```
</details>

### Q184. Restore a new PVC from VolumeSnapshot `snap1`.
<details><summary>Answer</summary>

```bash
PVC spec: {dataSource: {name: snap1, kind: VolumeSnapshot, apiGroup: snapshot.storage.k8s.io}}
```
</details>

### Q185. Clone PVC `c1` into a new PVC.
<details><summary>Answer</summary>

```bash
PVC spec: {dataSource: {name: c1, kind: PersistentVolumeClaim}}
```
</details>

### Q186. Create a local PV pinned to node `w1`.
<details><summary>Answer</summary>

```bash
spec: {local: {path: /mnt/disk1}, nodeAffinity: {required: {nodeSelectorTerms: [{matchExpressions: [{key: kubernetes.io/hostname, operator: In, values: [w1]}]}]}}}
```
</details>

### Q187. Show the actual capacity of PVC `c1`.
<details><summary>Answer</summary>

```bash
k get pvc c1 -o jsonpath='{.status.capacity.storage}'
```
</details>

### Q188. Write the PVs claimed from namespace `dev` to /tmp/pvs.txt.
<details><summary>Answer</summary>

```bash
k get pv -o jsonpath='{range .items[?(@.spec.claimRef.namespace=="dev")]}{.metadata.name}{"\n"}{end}' > /tmp/pvs.txt
```
</details>

### Q189. Use a raw block volume.
<details><summary>Answer</summary>

```bash
PVC: volumeMode: Block   # pod: volumeDevices: [{name: d, devicePath: /dev/xvda}]
```
</details>

### Q190. Check disk usage of a volume inside a pod.
<details><summary>Answer</summary>

```bash
k exec web -- df -h /data
```
</details>
