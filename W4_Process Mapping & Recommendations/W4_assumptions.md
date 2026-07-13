# W4 Assumptions Log

**Product:** Sentinel Prime AI  
**Workflow:** Enterprise customer onboarding  
**Prepared by:** Tzu-Han Kao  
**Business Analyst Internship | Week 4 | July 2026**

> **Use of this document**  
> This log records the hypotheses used to build `W4_process_maps.pdf` and `W4_recommendations.pdf`. It does not describe confirmed InGen Dynamics operations. Each assumption should remain open until it is confirmed, revised, or rejected through an internal walkthrough or operating data.

---

## 1. Confidence and status rules

### Confidence

| Level | Meaning |
|---|---|
| **High** | Supported by public product information or a necessary feature of the proposed use case, but still requires internal confirmation. |
| **Medium** | Consistent with common enterprise onboarding practice and indirectly supported by public information. |
| **Low** | Concerns InGen's internal roles, sequence, records, or controls and cannot be verified from public sources. |

### Status

| Status | Meaning |
|---|---|
| **Open** | Not yet validated. |
| **Confirmed** | Internal evidence supports the assumption. |
| **Revised** | The assumption is directionally useful but needs different wording, scope, or ownership. |
| **Rejected** | Internal evidence shows that the assumption should not be used. |

No numeric probability is assigned because the available evidence does not support that level of precision.

---

## 2. Product and workflow assumptions

| ID | Assumption | Confidence | Why it matters | How to validate | Status |
|---|---|---:|---|---|---|
| **A01** | Sentinel Prime AI is intended for enterprise physical-security use cases and may connect to existing video, identity, access-control, or security systems. | High | Creates integration, site-readiness, data, and cybersecurity dependencies. | Confirm supported integration paths, deployment architecture, and minimum customer inputs with Product or Solutions. | Open |
| **A02** | A qualified enterprise opportunity enters technical discovery before deployment work begins. | Medium | Establishes the start boundary of the process map. | Review recent opportunity stages, discovery notes, and proposal sequence. | Open |
| **A03** | Enterprise prospects require a technical and security review before a pilot or deployment can proceed. | Medium | Determines whether security review is a formal gate and whether it can run in parallel with scoping. | Review recent security questionnaires, technical reviews, and deal-stage approvals. | Open |
| **A04** | A customer sponsor provides the business objective and site context, while customer IT, security, legal, and procurement participate in approval. | Medium | Defines customer-side swimlanes and information ownership. | Compare the model with the contact roles involved in recent opportunities. | Open |
| **A05** | Sales coordinates initial discovery, while Solutions / Deployment owns technical scoping and pilot execution. | Low | Determines internal swimlane ownership and the proposed process owner. | Walk through one recent opportunity with Sales and Solutions / Deployment. | Open |
| **A06** | Product or technical specialists are involved when a requirement, integration, or security question falls outside the standard deployment path. | Medium | Supports an exception-based review model rather than involving specialist teams in every step. | Review escalation patterns from recent proposals, pilots, or technical questions. | Open |
| **A07** | A pilot or limited initial deployment is commonly used before a full commercial rollout. | Medium | Justifies the pilot charter, exit criteria, and stage-gated recommendation. | Confirm whether current opportunities use pilots, demonstrations, proofs of concept, or direct deployment. | Open |
| **A08** | Customer acceptance is a distinct decision point before the account transitions to ongoing support. | Medium | Defines the end of pilot execution and the start of handoff. | Review acceptance language in proposals, pilot documents, or deployment records. | Open |
| **A09** | Ongoing support is operationally distinct from deployment and receives a separate transfer of context and ownership. | Low | Determines whether a formal handoff package and acceptance step are needed. | Interview the owner of post-deployment customer support and review one recent handoff. | Open |

---

## 3. Current-state process-risk assumptions

These assumptions explain the pain points marked **P1-P5** in the current-state process map. They are risks to test, not confirmed internal problems.

| ID | Hypothesized current-state condition | Confidence | Process link | Operational implication | Evidence required | Status |
|---|---|---:|---|---|---|---|
| **A10** | Discovery inputs may be captured through free-form notes, meetings, or email rather than one required intake record. | Low | P1 / C1 / R1 | Missing information may create repeated clarification before scoping. | Intake forms, discovery templates, email patterns, and the number of clarification rounds. | Open |
| **A11** | Pilot objectives, dependencies, owners, acceptance criteria, and exit criteria may not be fixed in one approved document. | Low | P2 / C2 / R1 | Scope may change after technical work begins, making go/no-go decisions harder. | Recent proposals, statements of work, pilot plans, and recorded scope changes. | Open |
| **A12** | Recurring architecture, data-handling, integration, and control evidence may be assembled separately for each prospect. | Low | P3 / C3 / R2 | Repeated questions and bespoke document preparation may lengthen review. | Security questionnaires, response libraries, evidence files, version history, and review turnaround. | Open |
| **A13** | Site, network, access, data, and integration prerequisites may not all be checked before deployment kickoff. | Low | P4 / C1 / R1 | Missing prerequisites may block technical work or force rescheduling. | Readiness checklists, kickoff notes, blocked-work records, and rescheduled deployment dates. | Open |
| **A14** | Pilot issues may be tracked through meetings, chat, or email without one owner-based issue and retest record. | Low | P4 / C4 / R3 | Issue ownership, due dates, evidence, and acceptance may be difficult to trace. | Issue logs, ticketing records, meeting notes, aged open issues, and UAT retest evidence. | Open |
| **A15** | Sales and deployment context may be transferred to Support through meetings or notes rather than a defined handoff package. | Low | P5 / C5 / R3 | Support may begin without a complete record of configuration, commitments, open risks, and contacts. | Handoff templates, support records, post-go-live questions, and rework within 30 days. | Open |
| **A16** | Key avoidable delays may be driven more by incomplete inputs, repeated review, and unclear handoffs than by the physical installation step itself. | Low | Overall process hypothesis | Determines whether process controls should be prioritized over installation optimization. | Compare stage timestamps, wait time, blocked time, active work time, and reasons for delay across recent opportunities. | Open |
| **A17** | Generic SaaS onboarding benchmarks are not sufficiently comparable to set credible targets for an enterprise physical-security deployment. | Medium | Measurement approach | Internal baselining should precede improvement targets. | Compare available external definitions with Sentinel's actual process stages and dependencies. | Open |
| **A18** | CRM timestamps, pilot documents, security questionnaires, deployment records, or handoff notes contain enough information to establish an initial baseline. | Low | Measurement approach | Determines whether performance can be measured without first changing systems. | Audit three to five recent opportunities for data availability, consistency, and missing fields. | Open |

---

## 4. Future-state and implementation assumptions

| ID | Assumption | Confidence | Recommendation link | Why it matters | How to validate | Status |
|---|---|---:|---|---|---|---|
| **A19** | A stage-gated onboarding kit can be piloted with editable templates and current file storage before any CRM or workflow change. | Medium | R1 | Keeps the first test low-cost and separates process design from automation. | Run one historical dry run and confirm that the required records can be completed and stored consistently. | Open |
| **A20** | One role can be named as the end-to-end process owner, with Sales, Solutions / Deployment, Product, Security, and Support retaining step-level responsibilities. | Low | R1-R3 | Without one accountable owner, gates and exceptions may be applied inconsistently. | Confirm ownership in a cross-functional walkthrough and document a simple RACI. | Open |
| **A21** | The readiness intake, pilot charter, and deployment checklist contain enough recurring information to standardize, while still allowing documented exceptions. | Medium | R1 | Determines whether standardization reduces rework without creating unnecessary documentation. | Test the templates against three to five historical opportunities and remove fields that do not drive a decision. | Open |
| **A22** | Product, security, and legal reviewers can verify reusable customer-facing evidence and assign an owner, source, version, and review date to each item. | Medium | R2 | A reusable evidence pack is valuable only if its statements are accurate and maintained. | Review a draft evidence inventory and classify each item as verified, development target, or not yet available. | Open |
| **A23** | One shared issue record can remain active from pilot kickoff through customer acceptance and support transition. | Medium | R3 | Preserves issue ownership and retest evidence across team boundaries. | Test the proposed fields on one historical pilot and one live opportunity. | Open |
| **A24** | Three to five historical opportunities are available for baseline review and dry-run testing. | Low | 90-day plan | The first 30 days depend on examples of actual gaps, exceptions, and handoffs. | Confirm access, confidentiality boundaries, and document completeness with the process owner. | Open |
| **A25** | Up to five to ten qualified opportunities may be available during the 90-day pilot; if volume is lower, all eligible opportunities can be included. | Low | 90-day plan | Determines the sample available for adoption and rework measures. | Review the current pipeline and expected opportunity volume before approving the pilot. | Open |
| **A26** | Recommendations 2 and 3 will be easier to design after Recommendation 1 establishes stable scope, ownership, and readiness gates. | Medium | Prioritization | Supports the proposed sequence and avoids standardizing evidence or handoffs around an unstable process. | Reassess at Day 30 after the first template walkthrough and dry run. | Open |
| **A27** | An adoption threshold of 80% and a 20% improvement in at least one core rework metric are reasonable provisional Day 90 decision rules. | Low | 90-day scorecard | Provides a decision rule, but the targets are management parameters rather than externally validated benchmarks. | Reconfirm the thresholds after the baseline is available and before live-pilot scoring begins. | Open |

---

## 5. Priority validation queue

The assumptions below have the greatest potential to change the process maps or recommendation sequence.

| Priority | Assumptions | Validation action | Suggested participants | Output |
|---:|---|---|---|---|
| **1** | A01, A03, A07, A08 | Confirm the actual deployment path, review gates, pilot model, and acceptance point. | Sales, Solutions / Deployment, Product | Agreed process boundary and major stages |
| **2** | A05, A06, A09, A20 | Confirm who owns discovery, scoping, exceptions, deployment, and support transition. | Sales, Solutions / Deployment, Product, Support | Swimlane corrections and draft RACI |
| **3** | A10-A15 | Test each hypothesized pain point against recent records and staff experience. | Sales, Solutions / Deployment, Security, Support | Confirmed, revised, or rejected P1-P5 list |
| **4** | A18, A24, A25 | Check data availability and opportunity volume for the 90-day pilot. | Process owner, Sales Operations, Management | Feasible baseline and pilot sample |
| **5** | A19, A21-A23 | Dry-run the proposed templates, evidence pack, issue log, and handoff fields. | Cross-functional working group | Version 1 pilot kit and exception rules |
| **6** | A27 | Set Day 90 targets after baseline review. | Process owner and executive sponsor | Approved scorecard and decision thresholds |

---

## 6. Recommended validation session

A **30-45 minute cross-functional walkthrough** should be sufficient for the first revision.

1. Confirm the workflow start and end points.
2. Walk through one recent opportunity from discovery to support.
3. Identify missing, duplicated, or incorrectly ordered steps.
4. Confirm the accountable role for each step and decision.
5. Mark A01-A27 as Confirmed, Revised, Rejected, or still Open.
6. Select the records needed to baseline P1-P5.
7. Decide whether Recommendation 1 is suitable for a 90-day pilot.

The process maps and recommendations should be revised immediately after the walkthrough rather than treated as final operating documentation.

---

## 7. Evidence boundaries

- No internal CRM, contract, deployment, customer, support, or financial data was available when this log was prepared.
- Public sources support the product and governance context but do not confirm InGen Dynamics' internal workflow, staffing model, controls, or cycle time.
- No customer-specific information should be added to a public portfolio version of this file.
- Any internal validation notes should be stored separately if they contain confidential information.

### Public references

1. [InGen Dynamics - Sentinel Prime AI](https://ingendynamics.com/sentinel.html)
2. [Object Management Group - BPMN 2.0](https://www.omg.org/spec/BPMN/2.0/)
3. [NIST - AI Risk Management Framework 1.0](https://www.nist.gov/itl/ai-risk-management-framework)
4. [NIST - Cybersecurity Framework 2.0](https://www.nist.gov/publications/nist-cybersecurity-framework-csf-20)
5. [ONVIF Profiles](https://www.onvif.org/profiles/)
6. [Cloud Security Alliance - Cloud Controls Matrix and CAIQ](https://cloudsecurityalliance.org/research/cloud-controls-matrix)

---

## 8. Revision log

| Version | Date | Change | Author |
|---|---|---|---|
| 1.0 | July 2026 | Initial assumptions log aligned to the Week 4 process maps and recommendation pack. | Tzu-Han Kao |
