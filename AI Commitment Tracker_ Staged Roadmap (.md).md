# AI Commitment Tracker: Staged Specification and Implementation Roadmap

**Version:** 1.0 | **Status:** Proposed implementation baseline | **Target:** Microsoft 365 enterprise environment

## 1. Purpose and design principles

Build an application that detects potential commitments in authorized communications, allows people to validate them, tracks execution, and follows up without treating AI interpretations as established facts.

**Principles**
1. Human validation precedes registration and AI-inferred status changes.
2. Preserve source provenance, permissions, and an immutable change history.
3. Separate candidate detection, confirmed commitments, and task-system synchronization.
4. Begin with narrowly authorized sources; expand only after privacy and access review.
5. Deliver usable vertical slices at every stage; each stage has an explicit exit gate.

**Priority:** P0 = foundational/critical; P1 = high; P2 = enhancement. **Timing:** illustrative calendar weeks for a small experienced team, assuming approved licenses and access. Stages may overlap where dependencies permit.

## 2. Evolution at a glance

| Stage | Target period | Product increment | Outcome / exit gate |
|---|---|---|---|
| 0. Foundations | Weeks 1–2 | Security, architecture, data model, evaluation corpus | Approved source scope, threat model, working identity and persistence |
| 1. Core MVP | Weeks 3–7 | Ingest selected Outlook messages; extract, review, register, view and update commitments | End-to-end validated commitment from email to dashboard |
| 2. Operational MVP | Weeks 8–11 | Deadline engine, reminders, completion, audit, basic quality telemetry | Pilot users can manage full lifecycle without manual spreadsheets |
| 3. Multi-channel pilot | Weeks 12–16 | Authorized Teams transcripts and selected chats, deduplication, richer review | Cross-source candidates remain attributable and permission-safe |
| 4. Intelligent tracking | Months 5–6 | Progress matching, blockers, deadline-change suggestions, verification | AI proposes updates; humans approve consequential changes |
| 5. Team and enterprise scale | Months 7–9 | Team views, configurable policies, reporting, Planner sync, scale | Multi-team governance and reliable synchronization |
| 6. Advanced optimization | Months 10–12+ | Dependencies, knowledge insights, advanced analytics, additional connectors | Measurable productivity gains and controlled expansion |

## 3. Stage 0: Foundations (P0)

**Goal:** Establish a trustworthy technical and governance baseline before ingesting employee communications.

| Spec ID | Requirement | Acceptance evidence | Dependency |
|---|---|---|---|
| FND-01 | Authenticate with Microsoft Entra ID and implement least-privilege role/access checks. | Unauthorized user cannot view another user's commitment or source. | None |
| FND-02 | Define explicit source opt-in/scope, retention, deletion, privacy notices, and audit policy. | Approved data-processing design and exclusion rules. | FND-01 |
| FND-03 | Model SourceMessage, Candidate, Commitment, SourceLink, Activity, Notification, and ProcessingJob in Dataverse. | Schema migrations and relationship tests pass. | None |
| FND-04 | Implement idempotent ingestion job tracking and secure source references. | Replayed event produces no duplicate processing record. | FND-03 |
| FND-05 | Establish extraction JSON contract with nullable owner/deadline, source evidence and confidence. | Contract validation rejects missing evidence or invented required fields. | FND-03 |
| FND-06 | Assemble labeled English/Spanish examples, including non-promises, quotes and ambiguous assignments. | Reviewed benchmark and baseline scoring method. | FND-02 |
| FND-07 | Establish monitoring, secrets management, error handling and deployment environments. | Health checks, failure logs and secret rotation procedure demonstrated. | FND-01 |

**Exit gate:** Data access approved; role-based access tests pass; evaluation baseline exists. **Deliverables:** architecture decision record, schema, permission matrix, extraction schema, deployment pipeline.

## 4. Stage 1: Core MVP (P0)

**Goal:** Make a single authorized email source useful end to end, without automatic assignment.

| Spec ID | Requirement | Acceptance evidence | Prior catalog mapping |
|---|---|---|---|
| CORE-01 | Ingest new messages from an explicitly selected Outlook mailbox/folder, incrementally. | New eligible message becomes a processing job; repeat ingestion is idempotent. | FR-001, 006–009 |
| CORE-02 | Detect explicit commitments and distinguish requests, suggestions, quotations and tentative actions. | Benchmark reports precision and recall separately for EN/ES. | FR-011–013, 015–017, 020 |
| CORE-03 | Extract title, description, supported owner, explicit/relative deadline and source timestamp. | Unknown values remain null; relative dates use source timezone. | FR-021–027, 030 |
| CORE-04 | Attach evidence reference and model/config version to every candidate. | Reviewer can inspect authorized source context. | FR-018–019; NFR-024, 026 |
| CORE-05 | Provide candidate review: accept, reject, edit and clarify ambiguous ownership. | Rejected candidate never becomes official; edits are retained. | FR-031–034, 037, 039 |
| CORE-06 | Persist accepted commitments with states Registered, In progress, Blocked, Pending verification, Completed, Cancelled. | Validated state transitions and audit events pass tests. | FR-041–042, 049–050 |
| CORE-07 | Provide personal dashboard, review queue, details, filters and source links. | User completes review and status update without admin assistance. | FR-081–087 |
| CORE-08 | Enforce source-level access at read time and minimize stored content. | Revoked permissions prevent new unauthorized source retrieval. | NFR-009–020 |

**Exit gate:** A pilot user can ingest, review, accept, find, update and trace a commitment from one email. **Not included:** bulk mail monitoring, Teams chat capture, implicit promises, autonomous closure.

## 5. Stage 2: Operational MVP (P0/P1)

**Goal:** Complete the operational loop from due date to verified closure.

| Spec ID | Requirement | Acceptance evidence | Prior catalog mapping |
|---|---|---|---|
| OPS-01 | Compute due-soon/overdue conditions from deadlines and configured timezone. | Boundary tests around midnight and timezone changes pass. | FR-047, 051–053 |
| OPS-02 | Send opt-in, rate-limited Outlook/Teams reminders with configurable lead times. | One reminder per policy window; cancellation stops reminders. | FR-054–055, 058 |
| OPS-03 | Allow owners to report progress, blockers and completion with evidence links. | Activity history preserves each status transition. | FR-045, 071–072, 075 |
| OPS-04 | Support requester or authorized reviewer confirmation before verified closure. | Completion claim and verification are distinguishable. | FR-073, 076–077 |
| OPS-05 | Support deadline edits, reassignment and cancellation with reasons/history. | Prior values remain auditable. | FR-043–044, 050 |
| OPS-06 | Provide notification preferences and activity/audit log. | User can control reminders; audit log records actor and action. | FR-060, 090 |
| OPS-07 | Instrument extraction accuracy, reviewer corrections, latency and failures. | Weekly pilot report shows quality and operational metrics. | FR-099; NFR-001–008, 021–028 |

**Exit gate:** 20–50 approved pilot users can operate the lifecycle for four weeks; no unapproved auto-closure or duplicate reminders. **Deliverables:** pilot runbook, test report, feedback backlog.

## 6. Stage 3: Multi-channel pilot (P1)

**Goal:** Add Teams sources carefully and reconcile repeated references to the same promise.

| Spec ID | Requirement | Acceptance evidence | Prior catalog mapping |
|---|---|---|---|
| MULTI-01 | Ingest authorized meeting transcripts when available. | Each extracted candidate references the meeting and exact supporting passage. | FR-003, 007, 009 |
| MULTI-02 | Add selected authorized Teams chats/channels where API and consent model permit. | Access and source exclusion tests pass for each connector. | FR-002, 004, 008 |
| MULTI-03 | Resolve speaker, assigned person and accepting person distinctly. | Quoted or forwarded commitments are not misattributed. | FR-017, 023, 030 |
| MULTI-04 | Detect likely duplicate commitments across messages and sources. | Reviewer sees merge suggestion; all evidence references survive merge. | FR-035–036 |
| MULTI-05 | Enable batch review and project/topic tagging. | Reviewers can process several candidates while preserving individual decisions. | FR-028, 040 |
| MULTI-06 | Support bounded historical backfill for approved scopes. | Backfill honors retention, access and idempotency. | FR-005 |

**Exit gate:** Cross-source candidate quality meets agreed thresholds; permission and duplicate-handling tests pass.

## 7. Stage 4: Intelligent tracking (P1)

**Goal:** Move from reminders to evidence-based progress suggestions.

| Spec ID | Requirement | Acceptance evidence | Prior catalog mapping |
|---|---|---|---|
| INT-01 | Match later authorized communications to existing commitments. | Suggestions cite new evidence and match rationale. | FR-061–062, 069 |
| INT-02 | Classify progress, blockers, completion claims and potential deadline changes. | Each type is evaluated on a labeled test set. | FR-063–064, 067 |
| INT-03 | Propose, never silently apply, owner/status/due-date changes. | User approval is required and logged. | FR-065–068, 070 |
| INT-04 | Request clarification when evidence conflicts or completion is uncertain. | Ambiguous cases remain pending rather than closed. | FR-074, 078 |
| INT-05 | Add inactivity follow-ups and snooze controls. | Frequency limits and opt-outs are enforced. | FR-056–059 |

**Exit gate:** Human reviewers confirm that suggested updates save time without unacceptable false status changes.

## 8. Stage 5: Team and enterprise scale (P1)

| Spec ID | Requirement | Acceptance evidence | Prior catalog mapping |
|---|---|---|---|
| ENT-01 | Add authorized team/project views and scoped reporting. | Cross-team access tests pass. | FR-097, 091–094 |
| ENT-02 | Add configurable reminder/escalation workflows requiring policy approval. | No manager escalation occurs outside policy. | FR-057, 060 |
| ENT-03 | Optionally synchronize validated commitments to Microsoft Planner. | Bidirectional mapping prevents loops and duplicate tasks. | Extension |
| ENT-04 | Report overdue rates, on-time verified completion and extraction correction rates. | Metric definitions and denominators are documented. | FR-091–100 |
| ENT-05 | Support scale-out processing, retries, alerting and operational recovery. | Load and failure-injection tests meet service targets. | NFR-001–008 |
| ENT-06 | Support administrator-controlled connectors, retention and audit exports. | Policy changes are logged and applied predictably. | FR-008, 098; NFR-013–014 |

**Exit gate:** Multi-team pilot passes security, performance and support-readiness review.

## 9. Stage 6: Advanced optimization (P2)

| Spec ID | Requirement | Acceptance evidence | Prior catalog mapping |
|---|---|---|---|
| ADV-01 | Model commitment dependencies and blocked chains. | Dependency cycles are detected; blocking impact is visible. | FR-046, 048 |
| ADV-02 | Detect implicit commitments with calibrated uncertainty and human review. | Precision/recall reported separately from explicit commitments. | FR-014 |
| ADV-03 | Identify recurring workflow bottlenecks and missing completion evidence. | Insights link to aggregate evidence, not employee scores. | FR-096, 078 |
| ADV-04 | Add additional source connectors behind a common ingestion contract. | Connector passes auth, provenance and replay tests. | FR-010 |
| ADV-05 | Introduce configurable verification criteria by commitment type. | Review workflow enforces selected evidence rules. | FR-079–080 |
| ADV-06 | Improve mobile experience and exportable reports. | Accessibility and mobile acceptance tests pass. | FR-089, 098 |

**Exit gate:** Measured value justifies each advanced feature; privacy and model-risk reviews are renewed.

## 10. Cross-cutting acceptance standards

| Area | Proposed initial target | Verification |
|---|---|---|
| AI precision | >=90% on representative labeled explicit-commitment samples | Independent human-labeled test set |
| AI recall | >=85% on same sample | Separate EN/ES reporting |
| Owner/date extraction | >=90% accuracy for explicitly stated attributes | Field-level labeled evaluation |
| Evidence traceability | 100% of proposed candidates have source reference | Automated contract test |
| Ingestion | 95% of eligible text items processed within 5 min of ingestion | Observability dashboard |
| Dashboard | 95% of standard requests under 3 sec | Load test |
| Availability | 99.5% monthly application availability target | Service monitoring |
| Idempotency | No duplicate records for replayed source event | Integration test |
| Authorization | No cross-user unauthorized source access | Security test matrix |

These are **proposed targets**, not vendor guarantees. Pilot outcomes should calibrate them before contractual use.

## 11. Dependency-driven delivery sequence

1. **Security and scope approval** precedes all source ingestion.
2. **Schema, identity, job tracking and evidence contracts** precede AI extraction.
3. **Extraction and review** precede official commitment creation.
4. **Lifecycle persistence** precedes reminders and verification.
5. **Single-source quality validation** precedes multi-source expansion.
6. **Reliable evidence matching** precedes AI-suggested progress updates.
7. **Operational telemetry and governance** precede enterprise rollout.

**Parallel work:** UI wireframes and labeled dataset preparation can run alongside foundation engineering; reminder-policy design can run alongside core MVP; Teams connector feasibility can be investigated without granting production access.

## 12. Delivery backlog and milestone definitions

| Milestone | Demonstration | Go/no-go criterion |
|---|---|---|
| M0 Foundation approved | Sign-in, schema, access policy, sample source reference | Security and privacy sign-off |
| M1 First validated commitment | Email -> candidate -> reviewer -> Dataverse -> dashboard | No silent assignment or unsupported facts |
| M2 Operational pilot | Due date -> reminder -> progress -> verified close | No duplicate reminders; audit complete |
| M3 Multi-source pilot | Email + transcript candidates with dedup suggestions | Provenance and permissions preserved |
| M4 Intelligent updates | New message -> suggested status update -> approval | No unapproved AI changes |
| M5 Enterprise readiness | Team dashboards, policies, optional Planner sync | Support and security gates passed |
| M6 Optimization | Dependency insights and process analytics | Demonstrated productivity improvement |

## 13. Risks and mitigations

| Risk | Impact | Mitigation |
|---|---|---|
| Graph API permissions or transcript availability differ by tenant/license | Connector delays | Validate per source in Stage 0; keep connectors optional |
| False positives create unwanted tasks | Trust erosion | Candidate queue and mandatory validation |
| Sensitive communications leak through summaries | Privacy breach | Source-scoped authorization, minimization, exclusion and retention |
| Relative dates or speaker attribution are wrong | Missed deadlines / wrong owner | Preserve uncertainty; show evidence and timezone |
| Notifications become noisy | User disengagement | Rate limits, preferences, snooze and pilot tuning |
| Multiple systems disagree on status | Data inconsistency | Dataverse as authoritative record; idempotent Planner sync |
| LLM output varies over time | Quality regression | Versioned prompts/models and fixed benchmark evaluation |

## 14. Scope assumptions and open decisions

**Assumptions:** Microsoft 365 tenant; Power Apps Canvas UI; Dataverse system of record; Microsoft Graph source integration; Azure-hosted AI extraction; Power Automate reminders; initial bilingual English/Spanish processing. Final technology selection depends on licenses, API access and security review.

**Decisions to confirm before Stage 0 exit:**
- Personal opt-in vs centrally approved team source scopes.
- Which Outlook folders and Teams transcript types are eligible.
- Required evidence retention and deletion periods.
- Whether completion requires requester confirmation for all commitments or only selected categories.
- Pilot population, consent/privacy procedures and success metrics.
- Whether Planner synchronization is needed in Stage 5.

## 15. Definition of done for every stage

- Requirements implemented and linked to automated or documented acceptance tests.
- Authorization, provenance and audit behavior verified.
- English and Spanish AI cases evaluated where applicable.
- Errors, retries and telemetry observable by support staff.
- User-facing workflows tested with representative users.
- Known limitations and next-stage dependencies recorded.

**Recommended next artifact:** Stage 0–2 implementation specification with user stories, Dataverse tables, AI JSON schemas, API contracts, Power Apps screens, Power Automate flows, and detailed test cases.
