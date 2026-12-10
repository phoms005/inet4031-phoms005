# Week 11 – Networking and Cloud Infrastructure Risk Register

Project: Harborlight Logistics Status Tracker
Track: Networking and Cloud Infrastructure

## Risk Rating Method

- Likelihood: 1 (Rare) to 5 (Almost Certain)
- Impact: 1 (Insignificant) to 5 (Severe)
- Risk Score: Likelihood × Impact
- 1–4: Low
- 5–9: Medium
- 10–16: High
- 17–25: Critical

| ID | Risk | Likelihood | Impact | Initial Score | Mitigation | Residual Likelihood | Residual Impact | Residual Score |
|---|---|---:|---:|---:|---|---:|---:|---:|
| R01 | A single application replica causes downtime if its pod fails. | 4 | 4 | 16 High | Deploy at least two Flask replicas, configure health probes, and validate service routing. | 2 | 3 | 6 Medium |
| R02 | A node failure interrupts application traffic. | 3 | 5 | 15 High | Distribute workloads across nodes, configure disruption budgets, and perform node-failure drills. | 2 | 4 | 8 Medium |
| R03 | Traffic increases overwhelm the Flask application. | 4 | 4 | 16 High | Configure resource requests and limits, HPA, and measured k6 load testing. | 2 | 3 | 6 Medium |
| R04 | Nginx becomes a bottleneck under increased traffic. | 3 | 4 | 12 High | Deploy multiple Nginx replicas and configure capped autoscaling. | 2 | 3 | 6 Medium |
| R05 | Database scaling creates data consistency or availability problems. | 3 | 5 | 15 High | Keep PostgreSQL at a single replica, monitor database health, and avoid unsupported horizontal database scaling. | 2 | 4 | 8 Medium |
| R06 | Incorrect NetworkPolicies block legitimate application traffic. | 3 | 4 | 12 High | Document permitted traffic paths and test connectivity after policy changes. | 2 | 3 | 6 Medium |
| R07 | Excessive network access allows unauthorized connections. | 3 | 4 | 12 High | Maintain default-deny policies and explicitly allow only required communication. | 2 | 3 | 6 Medium |
| R08 | Resource limits cause CPU throttling or memory pressure. | 4 | 4 | 16 High | Measure workload consumption and tune requests and limits using monitoring and load tests. | 2 | 3 | 6 Medium |
| R09 | Missing or ineffective health probes leave unhealthy pods receiving traffic. | 3 | 4 | 12 High | Configure and validate readiness and liveness probes. | 2 | 2 | 4 Low |
| R10 | Insufficient monitoring delays detection of service failures. | 3 | 4 | 12 High | Use Prometheus metrics and repeatable evidence collection to identify failures. | 2 | 3 | 6 Medium |
| R11 | Database loss or corruption prevents service recovery. | 3 | 5 | 15 High | Maintain scheduled backups and verify restoration procedures. | 2 | 4 | 8 Medium |
| R12 | Exposed credentials allow unauthorized system access. | 3 | 5 | 15 High | Keep secrets out of source control, restrict access, and review Terraform state handling. | 2 | 4 | 8 Medium |
| R13 | Unverified deployment changes introduce service outages. | 3 | 4 | 12 High | Require pull requests and automated deployment validation before release. | 2 | 3 | 6 Medium |
| R14 | DNS or service-routing failures prevent clients reaching Flask pods. | 3 | 4 | 12 High | Document DNS and Service routing and validate connectivity using approved tools. | 2 | 3 | 6 Medium |
| R15 | Load testing fails to represent the expected threefold traffic increase. | 3 | 4 | 12 High | Establish a baseline and use a documented stepped k6 test profile. | 2 | 3 | 6 Medium |

## Important Notes

- Initial scores represent estimated risk before the proposed mitigations are fully implemented and validated.
- Residual scores are target estimates, not measured results.
- Planned mitigations must be tested before risks can be considered reduced.
- The database remains a single replica; database horizontal scaling is outside this track's requirements.
- Node resilience depends on having multiple schedulable nodes and sufficient available resources.

## Highest-Priority Work

1. Application availability during pod and node failures.
2. Autoscaling under increased traffic.
3. Network segmentation and request-path verification.
4. Database backup and recovery validation.
5. Monitoring and repeatable evidence collection.
