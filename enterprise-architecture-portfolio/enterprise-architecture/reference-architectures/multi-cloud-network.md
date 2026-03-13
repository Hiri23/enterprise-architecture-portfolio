# Reference Architecture — Multi-Cloud Connectivity

Principle: keep inter-cloud traffic minimal; prefer decoupled integration (APIs/events) over tight coupling.

```mermaid
graph TD
  A[(On-Prem)] --> B[Cloud A Hub]
  A --> C[Cloud B Hub]
  B <--> C
  B --> BA[Spokes/Prod]
  C --> CB[Spokes/Prod]
  BA --> APIA[API Layer / Event Bus]
  CB --> APIB[API Layer / Event Bus]
```

- Use private connectivity between hubs when justified; otherwise public APIs with mTLS.
- Central identity federation; minimize duplicate controls.
- Cross-cloud disaster recovery requires clear RTO/RPO trade-offs.
