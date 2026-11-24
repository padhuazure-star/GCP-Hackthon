# Kubernetes troubleshooting quick reference

```bash
kubectl get nodes -o wide
kubectl get pods -A
kubectl describe pod POD_NAME -n dev
kubectl logs POD_NAME -n dev --previous
kubectl get events -n dev --sort-by=.lastTimestamp
kubectl describe deployment payment-v1 -n dev
kubectl get endpoints payment-service -n dev
kubectl top pods -n dev
kubectl top nodes
kubectl get hpa -n dev
kubectl rollout status deployment/payment-v1 -n dev
kubectl rollout history deployment/payment-v1 -n dev
kubectl rollout undo deployment/payment-v1 -n dev
```

## Common failures
- `CrashLoopBackOff`: inspect current/previous logs, command/args, environment, probes and dependencies.
- `ImagePullBackOff`: verify image name/tag, registry auth, network access and image architecture.
- `Pending`: inspect events, CPU/memory requests, node selectors, taints/tolerations, PVCs and IP capacity.
- Readiness failure: verify endpoint path, port, startup time and dependency checks.
- Service has no endpoints: compare Service selector with Pod labels and check readiness.
- DNS failure: inspect CoreDNS, namespace/service FQDN and NetworkPolicy.
- HPA unknown metrics: check Metrics Server / metrics API and resource requests.
- Istio routing issue: inspect VirtualService, DestinationRule subsets, labels, sidecar injection and proxy config.
- mTLS issue: inspect PeerAuthentication, DestinationRule TLS mode, workload identity and proxy logs.
