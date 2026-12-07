# Referral Workflow Narrative and State Model

## Purpose and Scope

This page is informative implementation guidance for the v0.2 draft.

This page describes the minimum viable referral workflow for PH eReferral v0.2. It covers the complete referral loop: the **forward referral** from an initiating facility to a receiving facility, and the **back referral** from the receiving facility to the referring (or another destination) facility after the patient is discharged. It is intended for early implementation, validation, and connectathon-style testing so that implementers can exercise a shared baseline workflow while the broader clinical, operational, and policy decisions continue to mature.

This workflow is not a production policy implementation unless it is formally endorsed by the appropriate clinical, technical, and program owners. It is a testable implementation narrative for the current IG draft.

The minimum path on this page is separated from policy and background material. The workflow tables below are the concrete path expected to be usable for v0.2 authoring and testing; the policy references explain the context and should not, by themselves, be treated as additional test steps.

For v0.2, the workflow focuses on:

- creating a referral request from an initiating facility;
- sending the referral request to an intended receiving facility or service;
- tracking that referral through receipt, review, outcome, and closure;
- issuing a back referral at discharge with the discharge summary, medications, and follow-up instructions;
- recording receipt of the back referral at the destination facility, which closes the referral loop;
- demonstrating the workflow with the current eReferral request and task records, and the included examples.

The following topics are deferred or not fully resolved in this v0.2 workflow narrative:

- non-response and service-level agreement handling;
- full attachment and security handling;
- final facility and network identification rules;
- the professional signature on the back referral form (BREF-07 is still under TDG review).

## Policy and Narrative Basis

This workflow is grounded in the same national policy context summarized on the [WHO SMART Guidelines L1 Basis](who-smart-l1.html) page:

- [DOH Administrative Order No. 2020-0019](https://drive.google.com/file/d/1Uri9Iov3YPw3rc3AidV6dXjv8y_W7ydr/view), *Guidelines on the Service Delivery Design of Health Care Provider Networks*, describes the HCPN context in which referral coordination and service delivery operate, and calls for a uniform referral form and a back-referral form with follow-up and home instructions.
- [DOH Administrative Order No. 2020-0024](https://law.upd.edu.ph/wp-content/uploads/2020/06/DOH-AO-No-2020-0024.pdf), *Primary Care Policy Framework and Sectoral Strategies*, clarifies the primary care role as navigator, coordinator, and continuing point of contact, and emphasizes continuity and coordination of care.
- [DOH Administrative Order No. 2020-0021](https://law.upd.edu.ph/wp-content/uploads/2020/05/DOH-AO-No_2020-0021.pdf), *Guidelines on Integration of the Local Health Systems into Province-wide and City-wide Health Systems (P/CWHS)*, situates HCPNs and PCPNs within integrated local health-system delivery and includes two-way referrals, patient navigation, records access, and digital technologies for health.

These references inform the workflow scope, especially the emphasis on two-way referral, coordinated care, patient navigation, and records exchange. The v0.2 workflow still remains a draft implementation path until formally endorsed.

## Minimum Viable Workflow Diagram

The following diagram is the Clinical Design Group (CDG) minimum viable workflow for the complete referral loop, including back referral.

<div class="ph-scroll" markdown="1">

![Complete minimum viable referral workflow with back referral](complete-referral-workflow.png)

</div>

The diagram uses the lanes `Initiator`, `Receiving Service`, and `Recipient`. The `Accept` and `Reject` labels shown in the decision point map to the receiving-facility response terms resolved in [Issue #47](https://github.com/ph-ereferral-organization/ph-ereferral/issues/47) by [PR #84](https://github.com/ph-ereferral-organization/ph-ereferral/pull/84): `received`, `accepted`, `rejected`, and `referred-onward`. In this IG, `rejected` is limited to cases where the receiving facility cannot take the case and no onward facility is identified in the same response; capacity-full rerouting is represented as `referred-onward`.

The back referral steps run along the `Recipient` lane, from `Decide to discharge patient` to `Record back referral in the registry`, and end in the `Initiator` lane at `Receive back referral form`. The earlier v0.1 forward-only diagram is kept at [minimum-viable-workflow.png](minimum-viable-workflow.png) for reference.

## Actors and Systems

<div class="ph-table" markdown="1">

| Actor or system | Minimum v0.2 role |
| --- | --- |
| Referring facility / initiating facility | Assesses the patient, creates the referral request, and sends it to a receiving facility or service. Usually also the destination of the back referral. |
| Referring practitioner | Acts as the requester for the referral and provides the clinical reason and supporting information. |
| Receiving facility / receiving service | Receives and evaluates the referral, then records the receiving-facility outcome or update. Returns the patient with a back referral after discharge. |
| Recipient / receiving clinician or team | Performs clinical triage or review, treats the patient, decides on discharge, and completes the back referral form. |
| Attending physician | The receiving-facility clinician who signs off the back referral (BREF-04, BREF-05). Recorded as the back referral `requester` and as the `ATND` participant of the receiving-facility encounter. |
| Destination facility | The facility the patient is returned to (BREF-11). Normally the referring facility, but may be another primary care provider, such as a YAKAP provider. |
| Care navigator | May be assigned to coordinate the referral when the local workflow includes this role. |
| Referral management system / FHIR server / exchange layer | Stores, exchanges, and updates the electronic records used to represent the referral request and workflow state. |

</div>

## Forward Referral Steps

<div class="ph-table" markdown="1">

| Step | Workflow activity | FHIR traceability |
| --- | --- | --- |
| 1 | Patient arrives and presents with a complaint or problem. | Patient demographics are captured and linked to the referral request. |
| 2 | Initiator assesses the patient condition and determines whether referral criteria are satisfied. | Relevant clinical context may be captured as supporting information and linked to the referral request. |
| 3 | If referral criteria are not satisfied, the workflow ends. | No eReferral request record is required. |
| 4 | If referral criteria are satisfied, initiator discusses referral and next steps with the patient, including consent where applicable. | Consent capture is not profiled. Any consent-related detail should be handled by local policy or a future profile decision. |
| 5 | Initiator creates the referral request and attaches clinical summary or notes. | Create an [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html) with status, intent, patient, requester, performer, date authored, priority, reason, supporting information, and notes as applicable. |
| 6 | Initiator reviews candidate receiving facilities and sends the referral. | The referral request identifies the intended receiving facility, service, practitioner role, or navigator pattern used by the implementation. |
| 7 | Receiving service receives, registers, or logs the referral and performs referral evaluation. | Create or update the [PH eReferral Task](StructureDefinition-ereferral-task.html) so it references the request (`Task.focus`) and reflects the current workflow state. |
| 8 | Receiving service records the receiving-facility decision or outcome. | Record the outcome using the receiving-response terminology: `received`, `accepted`, `rejected`, or `referred-onward`. |
| 9 | If the referral is accepted, route for clinical triage or review by the recipient and send updates to the sender. | The Task shows who is assigned (`owner`), when it was last updated (`lastModified`), notes, and resulting information. |
| 10 | Recipient treats the patient. | Create an [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.html) for the stay at the receiving facility, with `Encounter.basedOn` pointing to the forward referral. |

</div>

## Back Referral Steps

The back referral steps follow the CDG Back Referral Data Dictionary (BREF-01 to BREF-34). Only rows marked "Final for IG Dev" are profiled; see the [Decision Log](decision-log.html) for rejected and in-review rows.

<div class="ph-table" markdown="1">

| Step | Workflow activity | BREF rows | FHIR traceability |
| --- | --- | --- | --- |
| 11 | Decide to discharge the patient. | BREF-01, BREF-02 | Set `Encounter.period.start` (admission) and `Encounter.period.end` (discharge) on the [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.html) and set `status = finished`. |
| 12 | Fill out the back referral form. | BREF-04 to BREF-28 | Create an [PH eReferral Back Referral ServiceRequest](StructureDefinition-ereferral-back-referral-service-request.html) with `basedOn` = forward referral, `requester` = attending physician role, `performer` = destination facility, `reasonReference` = final diagnosis, and `supportingInfo` = physical exam, initial impression, management, tests, discharge medications, and treatment regimen. |
| 13 | Instruct the patient about follow-up. | BREF-22, BREF-29 to BREF-31 | Write recommendations, home instructions, the follow-up visit date, and the follow-up facility in `ServiceRequest.patientInstruction`. |
| 14 | Send the patient home with the back referral form. | (BREF-32 rejected) | No FHIR record is required. The printed form is generated from the back referral ServiceRequest. |
| 15 | Record the back referral in the registry. | BREF-14, BREF-33 | `ServiceRequest.authoredOn` records when the back referral was issued and logged. Create an [PH eReferral Task](StructureDefinition-ereferral-task.html) with `code = back-referral`, `status = requested`, `focus` = back referral, and `owner` = destination facility. Close the forward referral Task: `status = completed`, `output.type = back-referral`, `output.valueReference` = back referral. |
| 16 | Receive the back referral form at the destination facility. | BREF-34 | Update the back referral Task to `status = received`. `Task.lastModified` is the date received. This closes the referral loop. |

</div>

### How the loop links together

<div class="ph-table" markdown="1">

| From | Element | To | Meaning |
| --- | --- | --- | --- |
| Back referral ServiceRequest | `basedOn` | Forward referral ServiceRequest | This back referral answers that referral. |
| Back referral Encounter | `basedOn` | Forward referral ServiceRequest | The receiving-facility stay was the result of that referral. |
| Back referral ServiceRequest | `encounter` | Back referral Encounter | Admission and discharge dates for the back referral. |
| Forward referral Task | `output.valueReference` | Back referral ServiceRequest | The forward referral was closed by this back referral. |
| Back referral Task | `focus` | Back referral ServiceRequest | Tracks delivery and receipt of the back referral. |

</div>

A destination facility can find back referrals for its own referrals with `GET ServiceRequest?based-on=ServiceRequest/{id}` or `GET Task?code=https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow|back-referral&owner=Organization/{id}`. Actual search support belongs in the server CapabilityStatement.

For which side writes each Task state and how to query it, see [Capturing Referral State](referral-state.html).

## Known Limitations

This workflow page intentionally documents unresolved areas rather than silently making them normative.

- The back referral professional signature (BREF-07) is under TDG review; the examples record authorship with Provenance but carry no signature.
- `ServiceRequest.patientInstruction` is a single string in FHIR R4, so follow-up date and facility (BREF-30, BREF-31) are carried as text, not as discrete elements.
- Attachment and security handling are not fully resolved in the current workflow narrative.
- Facility and network identification rules are not finalized here. See [Issue #4](https://github.com/ph-ereferral-organization/ph-ereferral/issues/4) for the facility identification discussion.
- Transport behavior is not defined by this page; implementations may use a referral management system, shared server, or exchange layer pattern agreed for the test event.
- Receiving-facility response terms are defined for testing, but production policy endorsement remains outside this informative page.
- Hypertensive Emergency Referral wording is pending terminology sync in [Issue #41](https://github.com/ph-ereferral-organization/ph-ereferral/issues/41).
- Consent and candidate receiving-facility selection rules are not fully specified.
- Non-response and SLA handling are deferred.
- Implementers should not infer production policy requirements from this page without formal endorsement.
