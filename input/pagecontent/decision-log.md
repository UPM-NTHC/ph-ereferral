# Decision Log and ADR Status

This page records the decision status relevant to the v0.1 and v0.2 connectathon readiness guides. It is not a full architectural decision record system; it identifies accepted, provisional, and pending decisions that affect testing.

## Decision Summary

<div class="ph-table" markdown="1">

| ID | Decision area | Current status | Decision or working assumption | Reference |
|----|---------------|----------------|--------------------------------|-----------|
| D-001 | FHIR version | Accepted for v0.1 | v0.1 uses FHIR R4 `4.0.1`. | `sushi-config.yaml` |
| D-002 | PH Core dependency | Provisional | The IG depends on `fhir.ph.core: dev`. Local builds may fall back to a cached concrete/current PH Core package if `dev` is not available. | `sushi-config.yaml` |
| D-003 | Minimum referral request | Accepted for v0.1 testing | ServiceRequest is the primary referral request artifact and Task tracks workflow state. | [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html), [PH eReferral Task](StructureDefinition-ereferral-task.html) |
| D-004 | Minimum by-hand workflow | Accepted for v0.1 testing | The connectathon smoke test uses create, send, receive, respond, and close steps. | [Connectathon readiness guide](connectathon-readiness.html) |
| D-005 | Receiving-facility response states | Pending review | Current fixtures support requested, accepted, and completed. Richer received, accepted, rejected, and referred-onward semantics are under review. | Issue [#47](https://github.com/ph-ereferral-organization/ph-ereferral/issues/47), PR [#84](https://github.com/ph-ereferral-organization/ph-ereferral/pull/84) |
| D-006 | Non-response and SLA handling | Deferred | Non-response is out of scope until timing and escalation rules are formally defined. | Issue [#47](https://github.com/ph-ereferral-organization/ph-ereferral/issues/47) |
| D-007 | Versioned release deployment | Pending | No formal versioned v0.1 release URL or tag is available yet. | Issue [#73](https://github.com/ph-ereferral-organization/ph-ereferral/issues/73) |
| D-008 | Back-referral | Accepted for v0.2 testing (was deferred in v0.1) | Back referral is part of the v0.2 connectathon path, based on the CDG Back Referral Data Dictionary rows marked "Final for IG Dev". | [Referral Workflow](referral-workflow.html), [WHO SMART L1 Basis](who-smart-l1.html) |
| D-009 | Back-referral linkage | Accepted for v0.2 testing | A back referral is a new ServiceRequest authored by the receiving facility, with `basedOn` pointing to the forward referral. It has its own Task (`code = back-referral`). The forward referral Task is completed with `output` pointing to the back referral. This follows CDG mappings BREF-11 ("Facility in the Task & ServiceRequest"), BREF-14 (`ServiceRequest.authoredOn`) and BREF-34 (`Task.status = received`). | [PH eReferral Back Referral ServiceRequest](StructureDefinition-ereferral-back-referral-service-request.html) |
| D-010 | Back-referral document | Accepted for v0.2 testing | No Composition or document Bundle is defined for back referral in v0.2, although BREF-07 mentions an `ERefBackReferralComposition`. One representation (ServiceRequest plus referenced resources) keeps the connectathon path simple. A document form can be added later if a signed, printable record is required. | BREF-07 |
| D-011 | Medication content in referrals | Accepted for v0.2 testing | `ServiceRequest.supportingInfo` on the base PH eReferral ServiceRequest now also allows ERefMedicationRequest and ERefMedicationStatement, so the back referral can carry discharge medications (BREF-24, BREF-25) and treatment regimens (BREF-26 to BREF-28). Forward referrals may use them too. | [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html) |
| D-012 | Initial impression vs final diagnosis | Provisional | Both are ERefCondition with category `encounter-diagnosis`. Initial impression (BREF-17) uses `verificationStatus = provisional` and goes in `supportingInfo`; final diagnosis (BREF-18) uses `verificationStatus = confirmed` and goes in `reasonReference`. CDG note "Use RS Condition.category.code" needs confirmation. | BREF-17, BREF-18 |
| D-013 | Treatment regimen status | Provisional | CDG draft terms map to R4 `MedicationStatement.status`: active to `active`, hold to `on-hold`, inactive to `stopped`, noncompliant or not given to `not-taken`. A warning invariant asks for `statusReason` when `not-taken` (BREF-28). | [PH eReferral MedicationStatement](StructureDefinition-ereferral-medication-statement.html) |
| D-014 | Rejected and in-review BREF rows | Accepted for v0.2 testing | Not profiled: BREF-03 (time out of unit), BREF-06 (practitioner contact), BREF-09 (facility contact number), BREF-13 (destination health personnel), and BREF-32 (copy given to patient), all rejected by TDG. BREF-07 (signature) is in review; Provenance records authorship without a signature in the examples. | CDG Back Referral Data Dictionary |

</div>

## ADR Status

Formal ADR files are not yet present in this repository. Until ADR files are added, this page should be used as the release-readiness decision index for the v0.2 test pack.

Before tagging a release candidate, reviewers should either:

- confirm that this decision summary is sufficient for v0.2, or
- create formal ADR files and replace the provisional entries with links to those ADRs.
