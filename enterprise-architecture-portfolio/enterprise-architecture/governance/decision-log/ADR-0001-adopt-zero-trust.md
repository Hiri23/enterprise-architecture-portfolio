# ADR-0001 — Adopt Zero Trust Architecture

- **Status:** Accepted
- **Date:** 2026-03-13

## Context
Evolving threat landscape and remote/hybrid work require identity-centric controls over perimeter assumptions.

## Decision
Adopt Zero Trust as a core posture: verify explicitly, use least-privilege access, and assume breach.

## Consequences
- Invest in IdP consolidation, MFA, device posture, and continuous access evaluation.
- Network trust is deprecated; private access and segmentation preferred.

## References
- NIST SP 800-207 (Zero Trust Architecture)
- Major cloud providers' well-architected frameworks
