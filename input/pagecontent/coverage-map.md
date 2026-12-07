# Coverage Map

This page maps the v0.2 minimum referral workflow, forward and back referral, to the IG artifacts used by the connectathon readiness test.

## Forward Referral Coverage

<div class="ph-table" markdown="1">

| Workflow step | Primary artifact | Supporting artifacts | Coverage status |
|---------------|------------------|----------------------|-----------------|
| Create referral | [Example eReferral ServiceRequest](ServiceRequest-ExampleERefServiceRequest.html) | [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html), patient, practitioner role, organizations, condition, and observations | Covered. |
| Send referral | [Example eReferral Task - Requested State](Task-ExampleERefTaskRequested.html) | [PH eReferral Task](StructureDefinition-ereferral-task.html) and [Initial referral Bundle](Bundle-ExampleERefSubmissionBundle.html) | Covered. |
| Receive referral | [Example eReferral Task - Received State](Task-ExampleERefTaskReceived.html) | Receiving organization fixture and Task owner assignment | Covered. |
| Respond with receiving outcome | [Example eReferral Task - Accepted](Task-ExampleERefTaskAccepted.html) | [Rejected](Task-ExampleERefTaskRejected.html) and [Referred Onward](Task-ExampleERefTaskReferredOnward.html) Tasks, issue [#47](https://github.com/UPM-NTHC/ph-ereferral/issues/47), and PR [#84](https://github.com/UPM-NTHC/ph-ereferral/pull/84) | Covered for accepted, declined, and referred-onward responses. |
| Close referral | [Example eReferral Task - Completed with Back Referral](Task-ExampleERefTaskCompleted.html) | `Task.output` points to the back referral ServiceRequest | Covered. |

</div>

## Back Referral Coverage

<div class="ph-table" markdown="1">

| Workflow step | BREF rows | Primary artifact | Supporting artifacts | Coverage status |
|---------------|-----------|------------------|----------------------|-----------------|
| Decide to discharge patient | BREF-01, BREF-02 | [Example Back Referral Encounter](Encounter-ExampleERefBackReferralEncounter.html) | [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.html) | Covered. |
| Fill out back referral form | BREF-04, BREF-05, BREF-08, BREF-10 to BREF-12, BREF-14 to BREF-28 | [Example Back Referral ServiceRequest](ServiceRequest-ExampleERefBackReferralServiceRequest.html) | [Attending PractitionerRole](PractitionerRole-ExampleERefPractitionerRoleAttending.html), [physical exam](Observation-ExampleERefBackReferralPhysicalExam.html), [initial impression](Condition-ExampleERefBackReferralInitialImpression.html), [final diagnosis](Condition-ExampleERefBackReferralFinalDiagnosis.html), [management](Procedure-ExampleERefBackReferralProcedure.html), [tests](DiagnosticReport-ExampleERefBackReferralDiagnosticReport.html), [discharge medication](MedicationRequest-ExampleERefDischargeMedicationMethyldopa.html), [treatment regimen](MedicationStatement-ExampleERefTreatmentRegimenAntihypertensive.html), [treatment not given](MedicationStatement-ExampleERefTreatmentNotGivenCalcium.html) | Covered. |
| Instruct patient about follow-up | BREF-29 to BREF-31 | `ServiceRequest.patientInstruction` on the back referral | | Covered as text. |
| Send patient home with back referral form | (BREF-32 rejected) | None | | Not modeled by design. |
| Record back referral in the registry | BREF-33 | [Example Back Referral Task - Requested](Task-ExampleERefBackReferralTaskRequested.html) | [Back Referral Bundle](Bundle-ExampleERefBackReferralBundle.html), [Provenance](Provenance-ExampleERefBackReferralProvenance.html) | Covered. |
| Receive back referral form | BREF-34 | [Example Back Referral Task - Received](Task-ExampleERefBackReferralTaskReceived.html) | | Covered. |

</div>

## Profile Coverage

<div class="ph-table" markdown="1">

| Profile | Test role | Link |
|---------|-----------|------|
| PH eReferral ServiceRequest | Forward referral request | [StructureDefinition-ereferral-service-request.html](StructureDefinition-ereferral-service-request.html) |
| PH eReferral Back Referral ServiceRequest | Back referral request | [StructureDefinition-ereferral-back-referral-service-request.html](StructureDefinition-ereferral-back-referral-service-request.html) |
| PH eReferral Task | Workflow state tracking for forward and back referral | [StructureDefinition-ereferral-task.html](StructureDefinition-ereferral-task.html) |
| ERefEncounter | Referring facility encounter context | [StructureDefinition-ereferral-encounter.html](StructureDefinition-ereferral-encounter.html) |
| ERefBackReferralEncounter | Receiving facility admission and discharge | [StructureDefinition-ereferral-back-referral-encounter.html](StructureDefinition-ereferral-back-referral-encounter.html) |
| ERefPatient | Patient, including civil status (BREF-15) | [StructureDefinition-ereferral-patient.html](StructureDefinition-ereferral-patient.html) |
| PH eReferral PractitionerRole | Referring practitioner, care navigator, and attending physician | [StructureDefinition-ereferral-practitioner-role.html](StructureDefinition-ereferral-practitioner-role.html) |
| PH eReferral Provenance | Audit and signature support | [StructureDefinition-ereferral-provenance.html](StructureDefinition-ereferral-provenance.html) |
| PH eReferral MedicationRequest | Discharge medication (BREF-24, BREF-25) | [StructureDefinition-ereferral-medication-request.html](StructureDefinition-ereferral-medication-request.html) |
| PH eReferral MedicationStatement | Treatment regimen (BREF-26 to BREF-28) | [StructureDefinition-ereferral-medication-statement.html](StructureDefinition-ereferral-medication-statement.html) |
| PH eReferral MedicationAdministration | Optional clinical summary support | [StructureDefinition-ereferral-medication-administration.html](StructureDefinition-ereferral-medication-administration.html) |
| ERefImmunization | Optional clinical summary support | [StructureDefinition-ereferral-immunization.html](StructureDefinition-ereferral-immunization.html) |
| PH eReferral DiagnosticReport | Diagnostic report and attachment support (REF-40, BREF-20, BREF-21) | [StructureDefinition-ereferral-diagnostic-report.html](StructureDefinition-ereferral-diagnostic-report.html) |

</div>

## Example Coverage

<div class="ph-table" markdown="1">

| Example group | Required for minimum path | Notes |
|---------------|---------------------------|-------|
| Forward referral ServiceRequest and Bundle | Yes | Primary referral request. |
| Task requested, received, accepted, completed fixtures | Yes | Forward referral state progression. |
| Back referral ServiceRequest and Bundle | Yes | Back referral request with discharge summary. |
| Back referral Task requested and received fixtures | Yes | Back referral delivery and receipt (BREF-34). |
| Patient, practitioners, practitioner roles, referring facility, receiving facility | Yes | Actor and organization context, with PhilHealth PAN on both facilities. |
| Condition and observations | Yes | Clinical reason, final diagnosis, and supporting information. |
| Encounters | Yes | Referring-facility visit and receiving-facility admission. |
| MedicationRequest and MedicationStatement | Yes for back referral | Discharge medications and treatment regimen. |
| Provenance | Optional | Audit trail and signature support. |
| MedicationAdministration and Immunization | Optional | Additional clinical summary examples. |

</div>

## Gaps and Deferred Coverage

- No automated create/send/receive/respond/close scenario script is present.
- No multi-server exchange harness is present.
- Non-response and SLA escalation are deferred.
- The back referral signature (BREF-07) is under TDG review.
