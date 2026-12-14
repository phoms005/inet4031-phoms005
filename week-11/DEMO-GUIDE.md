# Week 11 Networking Capstone Demonstration

## Demonstration Duration
8–10 minutes

## 1. Project Overview (1 minute)
Explain Harborlight Logistics' need to support increased StatusTracker traffic using its existing infrastructure.

## 2. Architecture (2 minutes)
Present ARCHITECTURE.md.

Explain the request path:

Client → Nginx → Flask Service → Flask replicas → PostgreSQL Service.

Describe Kubernetes DNS, persistent storage, and NetworkPolicies.

## 3. Kubernetes Implementation (2 minutes)
Present the Kubernetes manifests.

Explain:
- Two initial Flask replicas.
- CPU-based HPA targeting 60%, maximum four replicas.
- Flask readiness and liveness probes.
- CPU and memory requests and limits.
- Pod topology spread constraints.
- PodDisruptionBudget.
- PostgreSQL persistent storage.
- Nginx reverse proxy.

## 4. Network Security (1 minute)
Present networkpolicies.yaml.

Explain permitted Nginx-to-Flask and Flask-to-PostgreSQL communication, along with DNS requirements.

## 5. Performance and Availability Plan (2 minutes)
Present the k6 scripts.

Explain the stepped-load workload and node-failure drill.

Describe the intended measurements:
- HTTP request failure rate.
- Response latency.
- Replica scaling.
- Application recovery during node disruption.

Do not claim performance targets were achieved without measured results.

## 6. Results and Limitations (1 minute)
Present the QA report and evidence index.

Explain that Kubernetes API timeouts prevented confirmation of the complete deployment and runtime validation.

Distinguish implemented configuration from measured outcomes.

## 7. Conclusion (1 minute)
Summarize the infrastructure improvements, security controls, and remaining runtime validation requirements.

## Demonstration Integrity
Do not present planned tests as completed tests. Clearly identify unavailable runtime evidence and unverified performance objectives.
