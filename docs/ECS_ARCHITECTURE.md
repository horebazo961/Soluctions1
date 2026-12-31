# Soluctions1 Engineering Control System (ECS)

**Status:** Proposed baseline — v0.2 foundation  
**Authority:** Human Owner  
**Implementation mode:** OpenCode executes role responsibilities sequentially by default.

## 1. Purpose
The ECS is the external control plane for engineering work performed by AI agents. It determines the outcome, requirements, risks, evidence, approval gates and acceptance decision. The agent is an executor, not the authority that defines its own success criteria or grants itself approval.

## 2. Control-plane principle
- **Soluctions1 ECS:** defines policy, work contracts, risk classification, gates, evidence requirements and acceptance rules.
- **OpenCode / execution agent:** performs discovery, design, implementation, tests and evidence collection within the authorized scope.
- **Human Owner:** retains approval authority for high-impact, security-sensitive, irreversible and production operations.

The ECS must remain usable independently of a specific model, agent, editor or harness.

## 3. Logical architecture
1. **Core Standard:** stable engineering principles, terminology, lifecycle, evidence rules and quality requirements.
2. **Agent Integration Layer:** adapters for OpenCode and other harnesses. Adapters load the Core Standard and project profile; they are not the source of policy truth.
3. **Governance Controller:** classifies risk, sets autonomy ceilings, defines approval gates and records exceptions.
4. **Security Control Plane:** threat modeling, data classification, secure design, secret handling, dependency review, access control and release security gates.
5. **Verification Engine:** maps requirements to verification methods, records outcomes and blocks acceptance when mandatory evidence is missing or failing.
6. **Evidence Registry:** records logs, test outputs, review records, artifacts, environment details, versions and commit identifiers.
7. **Knowledge Intelligence:** promotes validated patterns and lessons into reusable knowledge only when supported by traceable evidence and review.

## 4. Controlled lifecycle
INTAKE → DISCOVER → CLASSIFY → SPECIFY → PLAN → AUTHORIZE → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT

A work item may move to BLOCKED, REJECTED or CHANGES REQUIRED at any gate. Rework does not erase prior evidence or approvals.

| Gate | Required output | Control |
|---|---|---|
| Intake | Objective, owner, scope | No implementation before scope is clear |
| Classification | Risk, data sensitivity, autonomy ceiling | Governance rules applied |
| Specification | Testable requirements and acceptance criteria | Every requirement has observable outcome |
| Plan | Files/systems affected, dependencies, rollback | Impact reviewed |
| Authorization | Required approvals | Human approval for restricted actions |
| Implementation | Traceable changes | Stay within authorized scope |
| Review | Quality, architecture and security findings | Findings dispositioned |
| Verification | Test and inspection results | Requirement-to-test mapping |
| Evidence | Evidence manifest | Missing mandatory evidence blocks acceptance |
| Acceptance | Decision and residual risks | Decision based on criteria, not confidence |

## 5. Role responsibilities, not mandatory agent instances
Initially, one OpenCode session may perform these responsibilities sequentially: Requirements Analyst, Architect, Implementation Engineer, Security Reviewer, Verification Engineer, Independent Auditor when warranted, and Release Operator only with explicit authorization.

A role is a responsibility and review lens, not necessarily a separate process. Separate agents should be introduced only when independence, specialization, parallelism or measurable quality gains justify their cost. For high-risk work, an independent reviewer must challenge the implementer's assumptions rather than repeat them.

## 6. Acceptance invariants
- No requirement is accepted without observable verification or an explicitly approved exception.
- No agent self-approval for restricted actions.
- No PASS without recorded evidence.
- NOT VERIFIED and BLOCKED are not PASS.
- Security findings are never silently waived.
- Scope changes require impact review and updated authorization when risk changes.
- Evidence identifies the commit and environment to which it applies.
- A successful build is not equivalent to a successful product outcome.

## 7. Minimum viable ECS
The first implementation is documentation-led and tool-light: mandatory agent loading contract, controlled work-item template, governance and security baselines, requirement-to-evidence mapping, acceptance report and evidence manifest. Lightweight validation scripts follow in a later increment.

Do not claim automated enforcement until executable controls and negative tests demonstrate enforcement.

## 8. Evolution criteria
Executable controls require stable schemas and states, testable transition rules, defined failure behavior, documented bypass paths, positive and negative tests, and secret-safe tool outputs.

**Normative language:** MUST and MUST NOT indicate mandatory controls; SHOULD indicates a strong default; MAY indicates an allowed option.
