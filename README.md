# Metrics Project

This project is used to provide observability stack configurations using [Helmfile](https://github.com/helmfile/helmfile).

## Prerequisites

*   [Helmfile](https://github.com/helmfile/helmfile)
*   Kubernetes cluster

## Helper Script

The repository includes a helper script `localhelm.sh` that simplifies running helmfile commands in the respective directories.

To use it:
```bash
./localhelm.sh <directory_name> <helmfile_command>
```

For example:
```bash
./localhelm.sh crds apply
./localhelm.sh stack sync
```

## Project Structure

### `crds/`

Contains configuration to install Prometheus Operator CRDs.

*   **Chart**: `prometheus-community/prometheus-operator-crds`
*   **Version**: `25.0.1`
*   **Namespace**: `monitoring` (created if not exists)

To apply:
```bash
helmfile -f crds/helmfile.yaml apply
```

### `stack/`

Contains configuration to deploy the full Kube Prometheus Stack.

*   **Chart**: `prometheus-community/kube-prometheus-stack`
*   **Version**: `80.6.0`
*   **Namespace**: `monitoring` (created if not exists)
*   **Values**: Configured via `stack/values/kube-prometheus-stack.yaml`

**Important**: Grafana requires an admin secret to be present in the namespace before installation.

```bash
kubectl create secret generic grafana-admin \
  -n monitoring \
  --from-literal=admin-user=dummy-user \
  --from-literal=admin-password=dummy-password
```

To apply:
```bash
helmfile -f stack/helmfile.yaml apply
```
