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
