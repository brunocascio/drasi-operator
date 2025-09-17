# Drasi operator (built on top of Kopf)

Quick steps to run the example locally with kind.

Prereqs:
- `docker` available locally
- `kubectl` configured
- `kind` installed

Run:

```bash
# create a kind cluster
make kind-create

# Install drasi and deps
make install-drasi

# deploy custom operator ot manage drasi resources
make deploy

# apply sample to trigger the operator
make apply-sample

# remote sample to trigger the operator
make delete-sample
```

To cleanup:

```bash
make clean
```
