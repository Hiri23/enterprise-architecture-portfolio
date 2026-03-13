# Reference Architecture — Azure Landing Zone (CAF-aligned)

```mermaid
graph LR
  subgraph OnPrem[On-Prem / Branch]
    FW[Firewall]
  end
  subgraph Hub[Hub]
    ER[ExpressRoute/GW]:::net
    Sec[Security/Firewall]:::sec
    Log[Logging/Monitoring]:::obs
    IdP[Entra ID]:::id
  end
  subgraph Spokes[Spokes]
    S1[Subscription: Prod]
    S2[Subscription: Non-Prod]
    S3[Subscription: Shared]
  end
  FW --- ER
  ER --- Hub
  Hub --- S1
  Hub --- S2
  Hub --- S3
  classDef net fill:#dfe,stroke:#090
  classDef sec fill:#fed,stroke:#a60
  classDef obs fill:#def,stroke:#06c
  classDef id fill:#ffd,stroke:#990
```

**Key Concepts**
- Management groups & policy assignments (guardrails).
- Centralized identity with Entra ID; RBAC & PIM.
- Hub-spoke networking with private endpoints; egress controls.
- Platform services: logging, monitoring, backup, key management.
- Subscription design per product/domain & environment.

> Also applicable to other clouds with equivalent services.
