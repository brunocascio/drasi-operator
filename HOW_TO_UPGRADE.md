# How to upgrade

1. Upgrade the drasi CLI
2. Run `drasi init --manifest .` to fetch latest manifests
3. Move generated `kubernetes-resources.yaml` to `k8s/drasi/kubernetes-resources.yaml`
4. By hand, update `k8s/drasi/kubernetes-drasi-resources.yaml` with `drasi-resources.yaml` file. This is needed because Drasi does not use native kubernetes manifests just yet (https://github.com/drasi-project/drasi-platform/issues/312)
5. Update `Dockerfile` with the drasi version
6. Not always needed, but if new CRD is added, you have to also modify `k8s/crds.yaml` and the operator stored in `src/`
7. Modify `VERSION.txt` according to semver
8. Push changes and look at jenkins build result
9. Deploy the changes