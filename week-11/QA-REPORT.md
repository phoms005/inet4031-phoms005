# Week 11 QA Report

## Configured
- Flask Deployment with two initial replicas.
- Flask pod topology spreading across Kubernetes nodes.
- CPU-based HPA targeting 60%, with a maximum of four replicas.
- Flask readiness and liveness probes.
- CPU and memory requests and limits for application containers.
- PodDisruptionBudget maintaining at least one available Flask replica.
- PostgreSQL persistent storage.
- Nginx reverse proxy with Kubernetes Service discovery.
- NetworkPolicies for application traffic.

## Tests awaiting measured results
- HTTP response through Nginx on port 8090.
- Stepped k6 load test and replica scaling.
- Three-minute node failure drill and request failure rate.
- Allowed and denied network traffic.
- Pod recovery and readiness.

No test results are claimed until measured.
