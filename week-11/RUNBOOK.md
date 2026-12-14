# Week 11 Networking Capstone Runbook

## 1. Architecture

Harborlight Logistics uses the following application architecture:

- Nginx receives incoming HTTP traffic.
- Nginx forwards requests to the Flask web Service.
- The Flask Deployment starts with two replicas and can scale to four.
- Flask connects to PostgreSQL through the db Service.
- PostgreSQL uses persistent storage.
- Prometheus provides monitoring.

## 2. Kubernetes Deployment

Apply the application resources:

    kubectl apply --validate=false -f week-11/k8s/application.yaml

Apply autoscaling:

    kubectl apply --validate=false -f week-11/k8s/autoscaling.yaml

Apply network policies:

    kubectl apply --validate=false -f week-11/k8s/networkpolicies.yaml

## 3. Application Routing

The intended external application endpoint is:

    http://localhost:8090

Traffic follows this path:

    Client -> Nginx -> web Service -> Flask replicas -> db Service -> PostgreSQL

Nginx listens on port 80 internally and forwards requests to Flask on port 5000.

Flask connects to PostgreSQL on port 5432.

## 4. Autoscaling

The Horizontal Pod Autoscaler targets 60% CPU utilization.

- Minimum replicas: 2
- Maximum replicas: 4
- Target CPU utilization: 60%

Flask pods have CPU and memory requests and limits.

## 5. Availability

Flask replicas use Kubernetes topology spread constraints to encourage distribution across nodes.

Readiness and liveness probes monitor Flask application health.

The web PodDisruptionBudget requires at least one available replica during voluntary disruptions.

PostgreSQL remains a single replica.

## 6. Network Security

NetworkPolicies define permitted application communication:

- Nginx to Flask: TCP 5000
- Flask to PostgreSQL: TCP 5432
- Required DNS communication: TCP/UDP 53

PostgreSQL accepts application traffic from Flask.

## 7. Load Testing

The stepped-load workload is located at:

    week-11/load-tests/stepped-load.js

Run it with:

    k6 run week-11/load-tests/stepped-load.js

The workload increases traffic in stages and records request failures and response latency.

## 8. Node Failure Drill

The node failure workload is located at:

    week-11/load-tests/node-failure.js

The drill script is:

    week-11/node-failure-drill.sh

Run it with:

    bash week-11/node-failure-drill.sh

The drill temporarily stops a k3d agent, runs the workload, and restores the agent.

## 9. Network Policy Validation

The network policy script is:

    week-11/test-networkpolicies.sh

Run it with:

    bash week-11/test-networkpolicies.sh

## 10. Evidence Collection

Collect environment and Kubernetes resource information with:

    bash week-11/collect-evidence.sh

Evidence is stored under:

    week-11/evidence/

## 11. Reporting

Record measured outcomes in:

- week-11/QA-REPORT.md
- week-11/RETROSPECTIVE.md

Do not report unmeasured test outcomes as successful.

## 12. Limitations

- Node distribution is encouraged, not guaranteed.
- PostgreSQL remains a single replica.
- Autoscaling and node-failure behavior require runtime validation.
- No performance or availability guarantees are claimed without measured results.
