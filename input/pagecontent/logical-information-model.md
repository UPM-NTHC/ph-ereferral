# Referral Logical Information Model

## Purpose

This page describes the logical information model for the v0.2 PH eReferral
package, covering both the forward referral and the back referral. It defines the main groups of information that should be available for
a safe referral handover before describing how those groups relate to current
PeReF FHIR profiles, examples, and illustrative RESTful interactions.

The logical information model is not the workflow model, state model, final
data dictionary, or production API specification. It is a reviewer-facing bridge
between the referral dataset and the FHIR implementation artifacts. Future
use-case-specific datasets, such as pregnancy referral, should reuse this core
logical model structure and add approved clinical content where needed.

## Guiding Principle

For v0.2, PeReF uses the principle that a referral package should contain
enough core information for the receiving facility to:

- identify the patient;
- understand why the referral is needed;
- judge urgency and receiving-facility readiness;
- review the relevant clinical context;
- know what care, treatment, or coordination has already occurred;
- know who sent the referral and how to follow up;
- determine who is expected to receive, triage, or act on it;
- respond or redirect safely;
- who is making the referral or where the referral is coming from.

Use-case-specific referrals may require additional clinical details, but those
details should extend the core referral package rather than replace it.

## Use-Case Extensibility

The information groups below define the reusable referral envelope. Later use
cases should keep the same core groups for patient identity, sending and
receiving context, referral request, workflow tracking, response, and audit.

Specialty or program-specific datasets should add clinical content under the
clinical reason, clinical context, and prior care groups. For example, a future
pregnancy referral use case could add gestational age, estimated delivery date,
antenatal care history, maternal danger signs, fetal status, relevant
observations, procedures, and treatment already given without changing the core
referral envelope.

## Logical Information Groups

The groups below describe what the referral package needs to communicate before
considering the physical FHIR representation.

<!-- markdownlint-disable MD013 -->

| Logical group | What it answers | Why it matters | Current PeReF mapping |
| ------------- | --------------- | -------------- | --------------------- |
| Patient identity | Who is being referred? | Prevents misidentification and supports patient matching, contact, handover, and billing. | [PH eReferral Patient](StructureDefinition-ereferral-patient.html); `ServiceRequest.subject`; `Task.for`; `Encounter.subject`. |
| Sending context | Who created or sent the referral? | Supports accountability, callback, role, and originating facility context. | [PH eReferral PractitionerRole](StructureDefinition-ereferral-practitioner-role.html); Practitioner; Organization; `ServiceRequest.requester`; `Task.requester`. |
| Receiving context | Who is expected to receive, triage, or perform the requested service? | Supports routing, triage, receiving-facility preparation, and assignment of responsibility. | Organization; [PH eReferral PractitionerRole](StructureDefinition-ereferral-practitioner-role.html); `ServiceRequest.performer`; `Task.owner`. |
| Referral request | What service, consultation, procedure, or action is being requested? | Defines the operational purpose of the referral and the urgency of action. | [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html); `ServiceRequest.code`; `category`; `priority`; `authoredOn`; `occurrence[x]`; `replaces`. |
| Clinical reason | Why is the referral needed? | Helps the receiving side triage, accept, redirect, or prepare for the patient. | `ServiceRequest.reasonCode`; `ServiceRequest.reasonReference`; Condition; Observation. |
| Clinical context and prior care | What is the patient's current condition, and what has already been done? | Supports safe handover, continuity of care, and avoidance of duplicate or unsafe treatment. | `ServiceRequest.supportingInfo`; Observation; Condition; Procedure; [PH eReferral MedicationAdministration](StructureDefinition-ereferral-medication-administration.html); [PH eReferral Immunization](StructureDefinition-ereferral-immunization.html). |
| Workflow and response tracking | Where is the referral in the process, and what has the receiving side reported? | Tracks responsibility, response, redirection, and closure without changing the clinical referral request itself. | [PH eReferral Task](StructureDefinition-ereferral-task.html); `Task.focus`; `Task.status`; `Task.businessStatus`; `Task.statusReason`; `Task.output`. |
| Audit and provenance | Who submitted, signed, or changed referral information? | Supports traceability, trust, review, and medico-legal accountability. | [PH eReferral Provenance](StructureDefinition-ereferral-provenance.html); `ServiceRequest.relevantHistory`; `Provenance.target`; `Provenance.recorded`; `Provenance.agent`; `Provenance.signature`. |
| Discharge and outcome (back referral) | What happened at the receiving facility, and when was the patient discharged? | Lets the referring facility continue care without repeating work. | [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.html) `period`; final diagnosis in `ServiceRequest.reasonReference`; physical exam, initial impression, management, and tests in `ServiceRequest.supportingInfo`. |
| Discharge medication and treatment (back referral) | What should the patient keep taking, and what was started, held, or not given? | Supports medication continuity and avoids unsafe gaps or duplicates. | [PH eReferral MedicationRequest](StructureDefinition-ereferral-medication-request.html); [PH eReferral MedicationStatement](StructureDefinition-ereferral-medication-statement.html). |
| Follow-up (back referral) | Where and when should the patient be seen next, and what should they do at home? | Closes the referral loop and supports continuity of primary care. | [PH eReferral Back Referral ServiceRequest](StructureDefinition-ereferral-back-referral-service-request.html) `patientInstruction`, `performer`, and `basedOn`; back referral Task. |
{:.ph-table}

<!-- markdownlint-enable MD013 -->

## Data Dictionary Traceability

The data dictionary remains the source of individual data elements. This page
groups the forward (REF) and back referral (BREF) elements into referral-package concepts so
reviewers and implementers can discuss the dataset without starting from FHIR
paths.

Current draft mapping references include these row clusters and gap
annotations so missing row numbers are not read as accidental omissions:

<!-- markdownlint-disable MD013 -->

| Data dictionary area | Draft row references | Logical group |
| -------------------- | -------------------- | ------------- |
| Referring practitioner and role | REF-1, REF-2 | Sending context |
| Signature and recorded activity | REF-3, REF-4 | Audit and provenance |
| Initiating facility | REF-5 to REF-8 | Sending context |
| Care navigator and receiving facility | REF-9 to REF-11 | Receiving context; workflow tracking |
| Health Care Provider Network name | REF-12 | Sending context; receiving context; referral routing |
| Referral date, category, priority, supporting information, and reason | REF-13 to REF-16 | Referral request; clinical reason; clinical context |
| Receiving action points | REF-17, REF-18 | Workflow and response tracking |
| Return referral slip attachment | REF-19 | Future work; attachment exchange |
| Removed data dictionary row | REF-20 | Removed in current data dictionary |
| Patient demographics and contact details | REF-21 to REF-30 | Patient identity |
| Treatment given | REF-39 | Clinical context and prior care |
| Admission and discharge dates | BREF-01, BREF-02 | Discharge and outcome |
| Back-referring attending physician and role | BREF-04, BREF-05 | Sending context (of the back referral) |
| Back referral signature | BREF-07 | Audit and provenance (in TDG review) |
| Receiving facility address and PAN | BREF-08, BREF-10 | Sending context (of the back referral) |
| Destination facility and PAN | BREF-11, BREF-12 | Receiving context (of the back referral) |
| Date of back referral and registry entry | BREF-14, BREF-33 | Referral request; workflow tracking |
| Civil status | BREF-15 | Patient identity |
| Physical exam, impression, diagnosis, management, tests | BREF-16 to BREF-21 | Discharge and outcome |
| Recommendations and remarks | BREF-22, BREF-23 | Follow-up |
| Discharge medications and treatment regimen | BREF-24 to BREF-28 | Discharge medication and treatment |
| Home instruction, follow-up date and facility | BREF-29 to BREF-31 | Follow-up |
| Date received by destination facility | BREF-34 | Workflow and response tracking |
| Rejected back referral rows | BREF-03, BREF-06, BREF-09, BREF-13, BREF-32 | Not profiled (see Decision Log D-014) |
{:.ph-table}

<!-- markdownlint-enable MD013 -->

These row references should be verified against the approved data dictionary
before release. Missing or changed rows should be updated from the source data
dictionary, not inferred from this page. Future use-case-specific datasets
should add their own approved row clusters and map them into the reusable
logical groups.

## eReferral Profile Relationships

The diagram shows the current v0.3 draft PeReF profile relationships. It is
not a complete catalogue of every future clinical profile that may be added for
specialty or program-specific referral use cases.

<!-- markdownlint-disable MD013 MD033 -->

<img src="peref-fhir-relationship-diagram.png"
     alt="PH eReferral FHIR Profile Relationship Diagram v0.3 (draft). ERefServiceRequest is the central resource, connected to ERefPractitionerRole (requester), PHCoreOrganization (performer), ERefPatient (subject), ERefTask (focus), ERefProvenance (relevantHistory), and ERefEncounter (basedOn). ServiceRequest.supportingInfo and reasonReference reference clinical summary resources: ERefObservation, ERefImmunization, ERefMedicationAdministration, PHCoreCondition, and PHCoreProcedure. ERefRelatedPerson links to ERefPatient."
     style="max-width:100%;height:auto;" />

<!-- markdownlint-enable MD013 MD033 -->

<!-- markdownlint-disable MD013 -->

| Relationship | FHIR path | Meaning |
| ------------ | --------- | ------- |
| Patient to referral request | `ServiceRequest.subject` | The patient being referred. |
| Sending side to request | `ServiceRequest.requester` | The practitioner, role, or facility responsible for creating the referral. |
| Receiving side to request | `ServiceRequest.performer` | The intended receiving facility or role. |
| Clinical reason to request | `ServiceRequest.reasonCode`; `ServiceRequest.reasonReference` | The reason the receiving side should evaluate the referral. |
| Supporting clinical information to request | `ServiceRequest.supportingInfo` | Clinical observations, conditions, procedures, treatment, medications, or immunizations needed for handover. |
| Workflow tracking to request | `Task.focus` | The Task tracking status, receiving response, assignment, and closure for the ServiceRequest. |
| Audit record to request | `ServiceRequest.relevantHistory`; `Provenance.target` | The provenance record for signatures, submissions, and updates. |
| ServiceRequest to Encounter | `ServiceRequest.encounter` | The encounter associated with acting on or closing the referral. |
| Back referral to forward referral | `ServiceRequest.basedOn` | The back referral answers the forward referral. |
| Receiving-facility stay to forward referral | `Encounter.basedOn` | The admission or visit that the forward referral led to. |
| Forward referral closure | `Task.output.valueReference` | The completed forward referral Task points to the back referral. |
| Clinical Summary Resources to Encounter | `Condition.encounter`;  `Observation.encounter`; `Procedure.encounter`; `DiagnosticReport.encounter` | The encounter associated with the clinical summary resources. |
{:.ph-table}

<!-- markdownlint-enable MD013 -->

## Example FHIR RESTful Interaction Flow

The following flow is illustrative and non-normative. Do not treat it as a
required API contract. Actual supported searches, update methods, transaction
behavior, and security controls should be stated in the server
CapabilityStatement and exchange agreement.

Each interaction implies a corresponding FHIR REST response, such as `200 OK`,
`201 Created`, or an `OperationOutcome`. Standard HTTP responses are omitted
from the diagram for readability.

<!-- markdownlint-disable MD013 MD033 -->

<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-labelledby="flow-title flow-desc" width="100%" viewBox="0 0 1180 510" preserveAspectRatio="xMidYMin meet">
  <title id="flow-title">Example eReferral RESTful interaction flow</title>
  <desc id="flow-desc">Sequence-style diagram showing a referring system (Initiating Facility) creating referral resources, a FHIR server storing them, and a receiving system (Receiving Facility) searching, reading, updating, and closing referral workflow resources.</desc>
  <defs>
    <style>
      .flow-head { fill: #eef4fb; stroke: #2f5f8f; stroke-width: 2; rx: 8; }
      .flow-server { fill: #edf7f0; stroke: #28724a; stroke-width: 2; rx: 8; }
      .flow-line { stroke: #8894a0; stroke-width: 2; }
      .flow-arrow { stroke: #2f4050; stroke-width: 2.4; marker-end: url(#flow-arrow); fill: none; }
      .flow-text { font-family: Arial, sans-serif; font-size: 18px; fill: #1b1f24; }
      .flow-small { font-family: Arial, sans-serif; font-size: 14px; fill: #1b1f24; }
      .flow-note { font-family: Arial, sans-serif; font-size: 13px; fill: #44515f; }
    </style>
    <marker id="flow-arrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto" markerUnits="strokeWidth">
      <path d="M0,0 L0,6 L9,3 z" fill="#2f4050"/>
    </marker>
  </defs>

  <rect x="55" y="34" width="260" height="58" class="flow-head"/>
  <text x="185" y="70" text-anchor="middle" class="flow-text">Referring system</text>
  <rect x="460" y="34" width="260" height="58" class="flow-server"/>
  <text x="590" y="70" text-anchor="middle" class="flow-text">FHIR server</text>
  <rect x="865" y="34" width="260" height="58" class="flow-head"/>
  <text x="995" y="70" text-anchor="middle" class="flow-text">Receiving system</text>

  <line x1="185" y1="100" x2="185" y2="460" class="flow-line"/>
  <line x1="590" y1="100" x2="590" y2="460" class="flow-line"/>
  <line x1="995" y1="100" x2="995" y2="460" class="flow-line"/>

  <line x1="190" y1="138" x2="585" y2="138" class="flow-arrow"/>
  <text x="205" y="125" class="flow-small">1. POST/PUT patient, facility, practitioner, and clinical evidence resources</text>

  <line x1="190" y1="198" x2="585" y2="198" class="flow-arrow"/>
  <text x="205" y="185" class="flow-small">2. POST ServiceRequest using ERefServiceRequest</text>

  <line x1="190" y1="258" x2="585" y2="258" class="flow-arrow"/>
  <text x="205" y="245" class="flow-small">3. POST Task with focus = ServiceRequest and status = requested</text>

  <line x1="990" y1="318" x2="598" y2="318" class="flow-arrow"/>
  <text x="608" y="305" class="flow-small">4. SEARCH/READ referral Task or ServiceRequest</text>

  <line x1="990" y1="378" x2="598" y2="378" class="flow-arrow"/>
  <text x="608" y="365" class="flow-small">5. PUT/PATCH Task response, businessStatus, statusReason, or output</text>

  <line x1="990" y1="438" x2="598" y2="438" class="flow-arrow"/>
  <text x="608" y="425" class="flow-small">6. POST Provenance, Encounter, onward ServiceRequest, or close Task as needed</text>

  <text x="590" y="492" text-anchor="middle" class="flow-note">Exact supported searches, transaction use, update style, and security controls are server capability decisions.</text>
</svg>

<!-- markdownlint-enable MD013 MD033 -->

<!-- markdownlint-disable MD013 -->

| Interaction | Example REST operation | Main artifacts | Notes |
| ----------- | ---------------------- | -------------- | ----- |
| Create or update shared reference data | `POST /Patient`, `PUT /Patient/{id}`, `POST /Organization`, `POST /PractitionerRole` | ERefPatient, Organization, Practitioner, PractitionerRole | Use existing records when available. Create or update only when the exchange agreement allows it. |
| Create the referral request | `POST /ServiceRequest` | ERefServiceRequest | Carries patient, requester, receiving performer, requested service, urgency, reason, and supporting clinical references. |
| Create workflow tracking | `POST /Task` | ERefTask | `Task.focus` points to the ServiceRequest. Initial v0.1 exchange normally starts with a requested Task. |
| Read or search for referrals | `GET /Task?focus=ServiceRequest/{id}`, `GET /ServiceRequest?performer:PractitionerRole.organization=Organization/{id}&status=active` | Task, ServiceRequest | These are example searches. Actual support belongs in the server CapabilityStatement. |
| Record receiving response | `PUT /Task/{id}` or `PATCH /Task/{id}` | ERefTask | Updates `Task.status`, `Task.businessStatus`, `Task.statusReason`, and/or `Task.output` depending on the response. |
| Record onward referral | `POST /ServiceRequest`; `PUT/PATCH /Task/{id}` | ServiceRequest, Task | An onward ServiceRequest can use `ServiceRequest.replaces` to link back to the previous referral request. |
| Record audit event or signature | `POST /Provenance` | ERefProvenance | Provenance can target the ServiceRequest and record signer, author, update, or other auditable activity. |
| Record encounter or closure context | `POST /Encounter`; `PUT/PATCH /Task/{id}` | ERefEncounter, Task | Encounter can point back to the referral using `Encounter.basedOn`. Task completion records closure of the workflow tracking item. |
| Send the back referral | `POST /` with a transaction Bundle, or `POST /ServiceRequest` then `POST /Task` | ERefBackReferralEncounter, ERefBackReferralServiceRequest, ERefTask | `ServiceRequest.basedOn` points to the forward referral. Close the forward referral Task with `PUT/PATCH /Task/{id}` (`status = completed`, `output` = back referral). |
| Receive the back referral | `GET /ServiceRequest?based-on=ServiceRequest/{id}`; `PUT/PATCH /Task/{id}` | ServiceRequest, Task | The destination facility finds the back referral and sets its Task to `received` (BREF-34). |
| Submit as one package when supported | `POST /` with a transaction Bundle | Bundle containing the referral package resources | Transaction Bundles are useful for keeping references consistent, but server support and security rules must be confirmed. |
{:.ph-table}

<!-- markdownlint-enable MD013 -->

## Review Expectations

Reviewers should confirm:

- the logical groups match clinical and operational expectations for v0.2;
- the data dictionary row clusters are accurate;
- the profile relationships are consistent with the current PeReF profiles;
- REST interaction examples match the intended server CapabilityStatement;
- future use cases can extend clinical content without replacing the core
  referral envelope;
- production topics such as routing, consent, security, attachments, and
  exchange hosting are handled in the appropriate implementation guidance.
