# Failure demonstration checklist (do not execute against production)

- Delete a test Pod and observe Deployment self-healing.
- Apply a test workload with high CPU requests to demonstrate Pending scheduling.
- Use an intentionally invalid image tag in a disposable test manifest.
- Change a readiness path to a non-existent endpoint.
- Change a Service selector so it has no endpoints.
- Add a restrictive NetworkPolicy and observe blocked traffic.
- Simulate HTTP 5xx from Payment v2 and set canary weights back to 100/0.
- Demonstrate a node pool upgrade conceptually; actual GKE upgrade requires a billable cluster.
