# Week 11 Evidence Index

Evidence is collected under `week-11/evidence/`.

## Required Evidence

| Evidence | Description | Status |
|---|---|---|
| Environment | Kubernetes nodes and cluster configuration | Pending final capture |
| Deployments | Flask, Nginx, and PostgreSQL resources | Pending final capture |
| Scaling | Flask replicas and HPA behavior | Pending measurement |
| Load testing | Stepped k6 results, latency, and failures | Pending measurement |
| Resilience | Three-minute node-failure drill | Pending measurement |
| Networking | Allowed and denied NetworkPolicy traffic | Pending validation |
| Monitoring | Prometheus metrics and resource utilization | Pending capture |

## Evidence Collection

Run the existing collection script:

`week-11/collect-evidence.sh`

Collected evidence should remain in its timestamped directory.

## Reporting Requirements

- Record actual measurements.
- Include timestamps for test evidence.
- Do not report planned tests as completed.
- Keep evidence associated with the corresponding QA report section.
