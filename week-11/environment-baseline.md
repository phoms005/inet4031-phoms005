# Week 11 Environment Baseline

## Infrastructure
- Platform: Ubuntu VirtualBox virtual machine
- Kubernetes distribution: k3d
- Cluster name: inet4031
- Cluster configuration: one server node and two agent nodes
- Container runtime: Docker

## Application
- Frontend proxy: Nginx
- Application: Flask
- Database: PostgreSQL 16
- Application image: week11-web:v1
- External application port target: 8090
- Flask Service port: 5000
- PostgreSQL Service port: 5432

## Kubernetes Configuration
- Flask initial replicas: 2
- Flask maximum autoscaled replicas: 4
- HPA CPU target: 60%
- Flask readiness and liveness probes configured
- Flask topology spreading configured
- Flask PodDisruptionBudget: minimum 1 available
- PostgreSQL persistent volume claim: 1Gi
- NetworkPolicies defined for application traffic

## Resource Configuration
- Flask CPU request: 100m
- Flask CPU limit: 250m
- Flask memory request: 64Mi
- Flask memory limit: 128Mi
- PostgreSQL memory limit: 128Mi
- Nginx memory limit: 64Mi

## Environment Limitations
The Kubernetes API experienced timeouts during deployment attempts. Successful application of all Week 11 resources has not been confirmed.

Runtime availability, autoscaling, network policy enforcement, and node-failure behavior remain unverified.

## Baseline Assessment
The application and infrastructure configurations have been prepared. Runtime measurements and final evidence must be collected before claiming successful deployment or performance objectives.
