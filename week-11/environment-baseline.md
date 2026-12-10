# Week 11 Environment Baseline

## Environment

- Kubernetes distribution: k3s
- Kubernetes version: v1.36.4+k3s1
- Operating system: Ubuntu 26.04.1 LTS
- Container runtime: containerd
- Kubernetes nodes: 1
- Evidence collection: collect-evidence.sh

## Observed Workload Status

| Component | Observed Status |
|---|---|
| Kubernetes node | Ready |
| PostgreSQL | Running, not Ready |
| Flask application | Error |
| PostgreSQL exporter | Ready |
| Prometheus | Ready |

## Networking and Availability Gaps

- Only one Kubernetes node is currently available.
- No HorizontalPodAutoscaler resources are configured.
- No PodDisruptionBudget resources are configured.
- Flask application availability is affected by PostgreSQL startup failure.
- Multi-node workload distribution has not been validated.
- Node-failure resilience has not been tested.

## Baseline Assessment

The existing environment provides a foundation through k3s, Kubernetes Services,
NetworkPolicies, Prometheus, persistent storage, and application deployments.

However, the environment is not yet ready to demonstrate the networking track's
availability and scaling objectives.

These findings are the starting point for subsequent capstone implementation.
No claim is made that autoscaling, multi-node resilience, or node-failure
requirements have already been satisfied.
