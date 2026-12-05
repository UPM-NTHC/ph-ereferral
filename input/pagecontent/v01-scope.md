# Scope and Release Notes

This page records the draft release scope, deferred items, and release-note content used by the [connectathon readiness guide](connectathon-readiness.html).

## v0.2 Scope Statement

PH eReferral IG v0.2 defines a minimum FHIR R4 path for testing the complete referral loop: an electronic **forward referral** from an initiating facility to a receiving facility, and a **back referral** from the receiving facility to the referring or destination facility after discharge. Both directions use ServiceRequest for the request and Task for workflow state tracking. The back referral ServiceRequest points to the forward referral with `basedOn`.

v0.2 is a draft testing baseline. It is not a production deployment specification.

## In-Scope Artifacts

<div class="ph-table" markdown="1">

| Artifact type | In-scope v0.2 content |
|---------------|-----------------------|
| Forward referral request | [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html) |
| Back referral request | [PH eReferral Back Referral ServiceRequest](StructureDefinition-ereferral-back-referral-service-request.html) (new in v0.2) |
| Workflow tracking | [PH eReferral Task](StructureDefinition-ereferral-task.html) |
| Encounter context | [PH eReferral Encounter](StructureDefinition-ereferral-encounter.html) and [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.html) (new in v0.2) |
| Patient | [PH eReferral Patient](StructureDefinition-ereferral-patient.html), now with civil status |
| Practitioner role | [PH eReferral PractitionerRole](StructureDefinition-ereferral-practitioner-role.html) |
| Provenance | [PH eReferral Provenance](StructureDefinition-ereferral-provenance.html) |
| Medication support | [PH eReferral MedicationAdministration](StructureDefinition-ereferral-medication-administration.html), [PH eReferral MedicationRequest](StructureDefinition-ereferral-medication-request.html) and [PH eReferral MedicationStatement](StructureDefinition-ereferral-medication-statement.html) (new in v0.2) |
| Diagnostic reports | [PH eReferral DiagnosticReport](StructureDefinition-ereferral-diagnostic-report.html) |
| Immunization support | [PH eReferral Immunization](StructureDefinition-ereferral-immunization.html) |
| Referral terminology | [PH eReferral Referral Category Value Set](ValueSet-vs-referral-category.html), [PH eReferral Reason for Referral (Service Type) Value Set](ValueSet-vs-reason-for-referral-service-type.html), and the [PH eReferral Workflow Code System](CodeSystem-ereferral-workflow.html), which now includes `back-referral` |
| Test fixtures | Required and optional examples listed in the [connectathon readiness guide](connectathon-readiness.html) and the [Coverage Map](coverage-map.html). |

</div>

## Out of Scope or Deferred

<div class="ph-table" markdown="1">

| Deferred item | Current handling |
|---------------|------------------|
| Versioned IG publication | Pending issue [#73](https://github.com/UPM-NTHC/ph-ereferral/issues/73). |
| Back referral signature (BREF-07) | Under TDG review. Provenance records authorship without a signature. |
| Back referral as a document (Composition) | Not defined in v0.2. See decision D-010. |
| Non-response and SLA escalation | Deferred until timing and escalation rules are formally defined. |
| Multi-server connectathon harness | Not yet available. |
| Attachment exchange and security workflow | Outside the current by-hand test. |
| Operational facility directory and HCPN routing | Not fully specified in this test pack. |

</div>

## Change Log

<div class="ph-table" markdown="1">

| Version or build | Status | Notes |
|------------------|--------|-------|
| `0.2.0` / `ci-build` | Draft | Adds back referral from the CDG Back Referral Data Dictionary (BREF-01 to BREF-34). New profiles: PH eReferral Back Referral ServiceRequest, PH eReferral Back Referral Encounter, PH eReferral MedicationRequest, PH eReferral MedicationStatement. Changed profiles: PH eReferral ServiceRequest (`supportingInfo` allows MedicationRequest and MedicationStatement), PH eReferral Patient (`maritalStatus` Must Support), PH eReferral DiagnosticReport (`effective[x]` and `encounter` Must Support). New code `back-referral` in the PH eReferral Workflow Code System. New examples: Ana Reyes back referral Bundle, accepted and completed forward Tasks, and back referral Tasks. Decisions D-008 to D-014. |
| `0.1.0` | Draft | Initial connectathon readiness baseline with build instructions, by-hand test path, fixture list, known limitations, and release-readiness references. Forward referral only. |

</div>

## Release Tag

No formal v0.2 release tag is available yet. When the release management work is complete, link the tagged release from this page and update the [connectathon readiness guide](connectathon-readiness.html).

## Release Candidate Checklist

- Release branch or tag exists and is recorded.
- `sushi .` completes with `0 Errors`.
- Full IG Publisher build completes and `output/qa.html` is reviewed.
- Required test fixtures render and links are valid.
- Connectathon by-hand test evidence is recorded for both forward and back referral.
- Known limitations are accepted by reviewers or moved to release blockers.
- CDG review of the back referral mapping is complete.
- TDG technical review is complete.
- Product owner release-readiness review is complete.
