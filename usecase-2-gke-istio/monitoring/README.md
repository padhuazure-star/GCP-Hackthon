# Monitoring and logging

For GKE, enable Cloud Logging/Monitoring and create alerts for:
- Pod restarts / CrashLoopBackOff
- Deployment unavailable replicas
- Node CPU and memory pressure
- HPA at max replicas
- HTTP 5xx rate and p95 latency
- Payment v2 error rate during canary

For code review/local lab, Prometheus and Grafana can be run locally. A minimal Prometheus scrape configuration is provided. Cloud Monitoring ingestion and hosted services may incur charges.
