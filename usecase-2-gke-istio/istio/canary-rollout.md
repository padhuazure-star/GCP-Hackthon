# Canary rollout runbook

Initial weights are defined in `virtual-service.yaml`:
- v1: 90%
- v2: 10%

After reviewing success rate, latency, saturation and business metrics, edit the weights to:
1. 75 / 25
2. 50 / 50
3. 0 / 100

Rollback: set v1 to 100 and v2 to 0. In a real environment, automate promotion/rollback using measured SLO thresholds and an approved progressive-delivery controller. Do not use fixed time alone as the success criterion.

Example patch values:
```yaml
# 100% v1 rollback
- destination: { host: payment-service.dev.svc.cluster.local, subset: v1 }
  weight: 100
- destination: { host: payment-service.dev.svc.cluster.local, subset: v2 }
  weight: 0
```
