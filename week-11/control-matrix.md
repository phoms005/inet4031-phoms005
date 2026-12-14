# Week 11 – Networking and Cloud Infrastructure Control Matrix

Project: Harborlight Logistics Status Tracker
Track: Networking and Cloud Infrastructure

| ID | Control Area | Control Objective | Current Implementation / Evidence | Status |
|---|---|---|---|---|
| C01 | Version Control | Track changes and preserve project history. | Git repository with weekly project history and feature branches. | Implemented |
| C02 | Change Management | Validate changes before deployment. | GitHub Actions deployment gate and pull-request workflow. | Implemented |
| C03 | Infrastructure Validation | Detect infrastructure configuration errors. | OpenTofu validation and planning checks. | Implemented |
| C04 | Secret Management | Prevent credentials from being committed to source control. | Kubernetes Secrets and ignored local tfvars files. Terraform state may still contain sensitive values. | Partial |
| C05 | Container Identity | Run application containers without root privileges. | Flask container uses UID/GID 10001. | Implemented |
| C06 | Container Privileges | Restrict unnecessary container privileges. | Flask security context drops capabilities and disables privilege escalation. | Implemented |
| C07 | Resource Management | Prevent containers from consuming unlimited resources. | CPU and memory requests and limits configured for workloads. | Partial |
| C08 | Network Segmentation | Restrict unauthorized database connections. | Kubernetes NetworkPolicy restricts database ingress to approved application and exporter pods. | Implemented |
| C09 | Persistent Storage | Preserve database information across pod replacement. | PostgreSQL uses a persistent volume claim. | Implemented |
| C10 | Application Health | Detect application availability problems. | Flask health endpoint and Kubernetes probes. | Partial |
| C11 | Database Health | Detect database availability problems. | PostgreSQL readiness probe uses pg_isready. Current database startup issue requires investigation. | Needs verification |
| C12 | Monitoring | Collect infrastructure and application metrics. | Prometheus deployed through Helm. | Implemented |
| C13 | Database Monitoring | Monitor PostgreSQL availability. | PostgreSQL exporter exposes pg_up metrics. | Partial |
| C14 | Backup Protection | Maintain recoverable database backups. | Automated database backup scripts with retention of 12 backups. Backups are not encrypted. | Partial |
| C15 | Recovery Validation | Verify database backups can be restored. | Restore script and database readability checks. | Implemented |
| C16 | Performance Testing | Measure application performance under load. | k6 smoke and ramped load tests with response-time and failure thresholds. | Implemented |
| C17 | Horizontal Scaling | Automatically scale Flask replicas as demand increases. | HPA configuration and load-based scaling still need implementation and validation. | Planned |
| C18 | Workload Availability | Maintain application availability during pod disruption. | Multiple Flask replicas, readiness checks, and PodDisruptionBudget validation still needed. | Planned |
| C19 | Node Resilience | Maintain service availability during node failure. | Multi-node deployment and controlled node-failure testing still needed. | Planned |
| C20 | Request Path Visibility | Document and verify traffic routing to Flask pods. | Kubernetes Services and DNS are used; request-path documentation and network tests still needed. | Partial |
| C21 | Evidence Collection | Produce repeatable evidence for security and availability controls. | Dedicated Week 11 evidence collection script still needs development. | Planned |

## Capstone Priorities

1. Restore and verify the existing application environment.
2. Document the request path through the networking components.
3. Configure Flask scaling with a maximum of four replicas.
4. Configure Nginx scaling with a maximum of three replicas.
5. Validate pod distribution, health checks, and disruption budgets.
6. Perform k6 load testing and a controlled node-failure drill.
7. Automate evidence collection and retain test results.

## Additional implementation updates

| Control | Requirement | Implementation | Status |
|---|---|---|---|
| C22 | Distribute Flask replicas across nodes | Kubernetes topology spread constraint using hostname | Configured |
| C23 | Monitor Flask application health | Readiness and liveness HTTP probes | Configured |
| C24 | Maintain application availability during voluntary disruptions | PodDisruptionBudget with minAvailable: 1 | Configured |
| C25 | Document end-to-end request routing | Client, Nginx, Flask Service, Flask replicas, PostgreSQL Service, and persistent storage | Documented |

These controls describe configured resources. Runtime behavior has not been verified.
