# Reference Architecture — Zero Trust (Pragmatic)

- **Verify explicitly** (strong identity, device posture, continuous evaluation).
- **Least privilege access** (JIT/JEA, segmentation, role-based).
- **Assume breach** (telemetry, containment, recovery).

```mermaid
graph LR
  U[User/Service] --> I[IdP + Policy]
  I --> G[Gateway/Proxy]
  G --> S[Service]
  S --> T[Telemetry]
  T --> A[Analytics/Detection]
  A --> R[Response/Containment]
```

Map controls to identity, device, network, app, data, and telemetry pillars.
