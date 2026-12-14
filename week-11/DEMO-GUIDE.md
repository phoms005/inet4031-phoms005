# Week 11 Networking Capstone Demonstration

## Demonstration Objective
Present the Harborlight Logistics networking solution, its architecture, scaling configuration, network boundaries, resilience design, and operational documentation.

## Suggested 8–10 Minute Presentation

### 1. Business Problem (1 minute)
Harborlight Logistics expects traffic to triple. The existing application must handle increased demand while maintaining reliable service.

### 2. Architecture (2 minutes)
Explain the request path:
Client → Nginx → Flask Service → Flask Replicas → PostgreSQL Service → Persistent Storage.

Describe the roles of Kubernetes Services, Deployments, and persistent storage.

### 3. Scaling Strategy (2 minutes)
Explain:
- Two initial Flask replicas.
- CPU-based Horizontal Pod Autoscaler.
- Maximum of four Flask replicas.
- PostgreSQL remains a single replica.

### 4. Network Security (1 minute)
Explain the NetworkPolicies governing communication between Nginx, Flask, PostgreSQL, and DNS.

### 5. Resilience (1 minute)
Describe the PodDisruptionBudget, readiness and liveness probes, and planned node-failure exercise.

### 6. Evidence and Results (2 minutes)
Present measured load-test results, scaling behavior, node-failure results, and network-policy validation when available.

Do not present unmeasured results as successful.

### 7. Closing (1 minute)
Summarize the architecture decisions, operational limitations, and remaining improvements.

## Demonstration Preparation
- Review ARCHITECTURE.md.
- Review RUNBOOK.md.
- Review QA-REPORT.md.
- Open the control matrix and risk register.
- Have collected evidence available.
- Clearly distinguish completed configuration from validated performance.
