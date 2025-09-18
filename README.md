# Drasi operator (built on top of Kopf)

Quick steps to run the example locally with kind.

Prerequisites:
- `docker`
- `kubectl`
- `helm`
- `kind`

Run:

```bash
# create a kind cluster
make kind-create

# Install dapr dep
make install-dapr

# deploy custom operator to manage drasi
make install-drasi-operator

# Install drasi
make install-drasi

# Install drasi
make install-drasi-providers

# apply sample to trigger the operator
make apply-sample

# remote sample to trigger the operator
make delete-sample
```

To cleanup:

```bash
make clean
```
