# Week 11 QA Report

## Configured
- Flask Deployment with two initial replicas.
- CPU-based HPA targeting 60%, with a maximum of four replicas.
- PostgreSQL persistent storage.
- Nginx reverse proxy.
- NetworkPolicies for application traffic.

## Tests awaiting measured results
- HTTP response through Nginx on port 8090.
- Stepped k6 load test and replica scaling.
- Three-minute node failure drill and request failure rate.
- Allowed and denied network traffic.
- Pod recovery and readiness.

No test results are claimed until measured.
