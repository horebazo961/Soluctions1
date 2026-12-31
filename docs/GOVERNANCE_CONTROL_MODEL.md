# Governance Control Model

**Status:** Proposed baseline — ECS v0.2  
**Owner:** Human Owner

## 1. Objective
Governance determines who may decide, what an agent may do, under which conditions, and what evidence is required before work advances. Controls must be risk-proportionate and enforceable.

## 2. Risk classification
Classify by the highest applicable impact. When uncertain, use the higher class until clarified.

| Class | Description | Examples | Minimum control |
|---|---|---|---|
| R1 — Low | Local, reversible, no sensitive data or external impact | Documentation, isolated refactor, local tests | Proceed within approved scope |
| R2 — Moderate | Material behavior, access, data handling or dependency changes | Authentication logic, migrations, integrations | Explicit plan, security review, rollback and verification |
| R3 — High/Critical | Production, irreversible, privileged, sensitive or broad external impact | Production deployment, destructive data changes, permission escalation | Human authorization before action; independent review where feasible |

Record rationale and factors: impact, likelihood, exposure, reversibility, data sensitivity, privilege and blast radius.

## 3. Autonomy levels
| Level | Permission | Default boundary |
|---|---|---|
| A0 | Inspect and explain | No changes |
| A1 | Propose | No changes unless separately authorized |
| A2 | Make local reversible changes | No production, external side effects or destructive operations |
| A3 | Execute validated workflows | Only pre-authorized bounded workflows with checks |
| A4 | Delegated operation | Explicitly scoped delegation, monitoring, stop conditions and audit trail |

Effective autonomy is the lower of the project ceiling and risk ceiling. A4 is never implied by general project approval.

## 4. Default risk-to-autonomy ceiling
| Risk | Default ceiling | Approval |
|---|---|---|
| R1 | A2 | Scope approval; no per-edit approval for reversible local work |
| R2 | A2 until plan and controls are approved; A3 only for bounded validated workflows | Human approval of plan and security controls |
| R3 | A1 for planning; execution requires explicit human authorization | Per-operation or tightly bounded written authorization |

These are ceilings, not entitlements. Project policy may be stricter.

## 5. Mandatory human approval
Approval is required before production deployment/publication; destructive or irreversible actions; important data deletion/overwrite/migration; permission or privileged-role changes; production credential operations; sensitive-data transfer to third parties or external models; paid resources or costs; disabling security, logging, backup or monitoring; accepting unresolved critical/high findings; or scope changes that increase risk.

Approval must identify action, target, environment, expected impact, rollback/recovery, time/scope boundary and approving human. Ambiguous approval is not authorization.

## 6. Separation of duties
The implementer records changes; security reviewer evaluates threats; verifier checks requirements against evidence; owner accepts residual risk and authorizes restricted operations.

For R1, responsibilities may be sequential in one OpenCode session. For R2, a distinct review pass must challenge implementation assumptions. For R3, independent review by a separate person or separately controlled process is strongly preferred; if unavailable, record the limitation and require explicit owner acceptance.

## 7. Exceptions and risk acceptance
An exception records the waived control, reason, affected assets/scope, residual risk, compensating controls, expiration/review date and approving human. No agent may approve its own exception. Critical risks cannot be waived through a routine exception.

## 8. Audit trail
Record work-item ID, project, specification version, risk rationale, autonomy ceiling, approvals/timestamps, harness/model when available, commit/files, verification outcomes, evidence references, exceptions, residual risks and acceptance decision.

## 9. Stop conditions
Stop and request human direction when scope is unclear, authorization is absent, unexpected sensitive data appears, credentials are exposed, blast radius expands, a destructive operation is proposed, or a critical security issue is discovered.
