# Carbon-Aware Architecture Patterns

- **Region Selection:** Prefer regions with lower grid carbon intensity when latency/regulation allow.
- **Time Shifting:** Batch non-urgent jobs in off-peak/greener windows.
- **Right-Sizing & Parking:** Choose efficient instance types; shut down idle resources.
- **Storage Lifecycle:** Tiering, compression, and retention policies.
- **Green Software Practices:** Efficient algorithms, caching, and demand shaping.

```mermaid
graph TD
  J[Jobs] -->|Schedule| S[Scheduler]
  S -->|Green Window| C[Compute]
  C --> M[Metrics: cost & gCO2e]
```

**KPIs:** gCO2e/request, energy per compute hour, % workloads with green schedules.
