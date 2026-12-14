# Week 11 Networking Capstone Runbook

## Architecture
Nginx receives HTTP traffic and forwards requests to the Flask web Service.
The web Deployment runs two replicas initially and can scale to four.
Flask connects to PostgreSQL through the db Service.
PostgreSQL uses persistent storage.

## Apply configuration
kubectl apply --validate=false -f week-11/k8s/application.yaml
kubectl apply --validate=false -f week-11/k8s/autoscaling.yaml
kubectl apply --validate=false -f week-11/k8s/networkpolicies.yaml

## Access the application
kubectl port-forward svc/nginx 8090:80

Open http://localhost:8090.

## Scaling
The web HPA targets 60% CPU utilization and allows two to four replicas.

## Evidence
Save deployment, pod, service, HPA, network policy, and load-test results under week-11/evidence.
