# Week 11 Networking Capstone Retrospective

## Project Goal

Improve the Harborlight Logistics StatusTracker infrastructure to handle increased traffic, improve application availability, and document network communication.

## Completed Implementation

- Configured a Flask Deployment with two initial replicas.
- Configured CPU-based autoscaling with a 60% utilization target and four-replica maximum.
- Added Flask readiness and liveness probes.
- Added CPU and memory requests and limits.
- Added topology spread constraints for Flask and Nginx.
- Added a PodDisruptionBudget for Flask.
- Configured PostgreSQL persistent storage.
- Configured Nginx as the reverse proxy.
- Created Kubernetes NetworkPolicies for application traffic.
- Created stepped-load and node-failure test scripts.
- Created a network policy validation script.
- Documented the architecture, request path, controls, and operational procedures.

## Challenges

The Kubernetes API became unresponsive during deployment attempts. This prevented reliable application of all resources and collection of runtime test results.

The project therefore distinguishes between configurations that have been created and behaviors that have not been verified.

## Lessons Learned

- Resource requests and limits are important for predictable scheduling.
- Multiple application replicas improve resilience but do not guarantee availability.
- Pod distribution helps reduce the impact of individual node failures.
- NetworkPolicies must account for application and DNS communication.
- Load testing is necessary to understand application behavior under increased traffic.
- Deployment and performance claims must be supported by measured evidence.

## Remaining Work

- Successfully deploy all Kubernetes resources.
- Verify application access through Nginx.
- Measure autoscaling behavior under stepped load.
- Measure request failures during the node-failure drill.
- Validate permitted and denied network traffic.
- Record measured results and evidence.

## Final Assessment

The primary configuration and documentation deliverables have been created. Runtime validation and measured performance evidence remain outstanding. No unverified test results are presented as successful.
