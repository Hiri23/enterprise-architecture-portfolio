# Solution Architecture Template

## Context & Requirements
- Business goals, constraints, SLAs, compliance

## Architecture Diagram
```mermaid
graph TD
  A[Users] -->|HTTPS| B[API Gateway]
  B --> C[App Services]
  C --> D[(Database)]
  C --> E[Cache]
  C --> F[Queue]
  G[IdP] --> B
  C --> H[Observability]
```

## Data Flows & Integration
- Source systems, events, APIs, schemas

## Security & Privacy
- AuthN/Z, secrets, data classification, encryption

## Reliability & Operations
- SLOs, error budgets, backups/DR, runbooks

## Cost & Sustainability
- Workload patterns, right-sizing, scheduling, region choice

## Risks & Decisions
- Open questions, ADR references
