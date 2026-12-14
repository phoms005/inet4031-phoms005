# Week 11 Networking Capstone Architecture

## System Architecture

```mermaid
flowchart TD
    C[Client Traffic] --> N[Nginx Service]
    N --> NP[Nginx Pod]
    NP --> WS[Flask Web Service]
    WS --> W1[Flask Replica 1]
    WS --> W2[Flask Replica 2]
    W1 --> DB[PostgreSQL Service]
    W2 --> DB
    DB --> P[PostgreSQL Pod]
    P --> PVC[(Persistent Volume)]
    H[Horizontal Pod Autoscaler] -. CPU scaling .-> W1
    H -. scales up to 4 replicas .-> W2
    M[Prometheus Monitoring] -. metrics .-> W1
    M -. metrics .-> W2

## Request-Path Analysis

### 1. Incoming request
Client traffic reaches the Nginx reverse proxy through the Kubernetes Nginx Service. The configured host access port is 8090.

### 2. Nginx routing
Nginx listens on TCP port 80 and forwards HTTP requests to the Kubernetes Service named `web` on TCP port 5000.

### 3. Flask application
The `web` Service uses the `app: web` selector to distribute requests across the Flask Deployment replicas. The Deployment starts with two replicas and can scale up to four through the CPU-based Horizontal Pod Autoscaler.

### 4. Database communication
Flask connects to PostgreSQL through the Kubernetes Service named `db` on TCP port 5432. PostgreSQL remains a single replica and stores data using the `postgres-data` PersistentVolumeClaim.

### 5. Service discovery
Kubernetes DNS resolves the internal Service names:
- `web` for Flask application traffic.
- `db` for PostgreSQL connections.

### 6. Network security
NetworkPolicies restrict application communication:
- Nginx is permitted to reach Flask on TCP port 5000.
- Flask is permitted to reach PostgreSQL on TCP port 5432.
- DNS traffic is permitted where required.
- PostgreSQL accepts application traffic from Flask.

### 7. Availability design
Flask replicas use topology-spread constraints to encourage distribution across nodes. Readiness and liveness probes monitor application health, while the PodDisruptionBudget requires at least one available Flask replica during voluntary disruptions.

### Design limitations
Topology spreading uses `ScheduleAnyway`, so node distribution is encouraged rather than guaranteed. The database remains a single replica and is not protected against every node failure. Autoscaling and availability behavior require runtime validation before performance guarantees can be made.
