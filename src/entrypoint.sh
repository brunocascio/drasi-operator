#!/bin/bash
set -e

# Create kubeconfig based on mounted service account
SERVICEACCOUNT_DIR="/var/run/secrets/kubernetes.io/serviceaccount"
KUBECONFIG_PATH="${HOME}/.kube/config"

# Create .kube directory if it doesn't exist
mkdir -p "${HOME}/.kube"

# Read service account data
TOKEN=$(cat "${SERVICEACCOUNT_DIR}/token")
CACERT="${SERVICEACCOUNT_DIR}/ca.crt"
NAMESPACE=$(cat "${SERVICEACCOUNT_DIR}/namespace")

# Get Kubernetes API server URL
KUBERNETES_SERVICE_HOST=${KUBERNETES_SERVICE_HOST:-kubernetes.default.svc}
KUBERNETES_SERVICE_PORT=${KUBERNETES_SERVICE_PORT:-443}
SERVER="https://${KUBERNETES_SERVICE_HOST}:${KUBERNETES_SERVICE_PORT}"

# Create kubeconfig
cat > "${KUBECONFIG_PATH}" <<EOF
apiVersion: v1
kind: Config
clusters:
- cluster:
    certificate-authority: ${CACERT}
    server: ${SERVER}
  name: kubernetes
contexts:
- context:
    cluster: kubernetes
    namespace: ${NAMESPACE}
    user: ${SA_NAME}
  name: ${SA_NAME}@kubernetes
current-context: ${SA_NAME}@kubernetes
users:
- name: ${SA_NAME}
  user:
    token: ${TOKEN}
EOF

# set as current context (hide output)
kubectl config use-context ${SA_NAME}@kubernetes > /dev/null 2>&1

exec "$@"