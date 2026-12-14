# Week 11 Architecture

Client traffic enters through Nginx, which forwards requests to the Flask web Service. The Service distributes traffic across Flask replicas. Flask connects to PostgreSQL through the db Service. PostgreSQL uses persistent storage.

## Components
- Nginx reverse proxy
- Flask Deployment with two initial replicas and autoscaling up to four
- PostgreSQL Deployment with persistent storage
- Kubernetes Services and NetworkPolicies
- Prometheus monitoring
