# Coverage Map - PH eReferral Implementation Guide v0.2.0

## Coverage Map

### Coverage Map

This page maps the v0.2 minimum referral workflow, forward and back referral, to the IG artifacts used by the connectathon readiness test.

#### Forward Referral Coverage

| | | | |
| :--- | :--- | :--- | :--- |
| Create referral | [Example eReferral ServiceRequest](ServiceRequest-ExampleERefServiceRequest.md) | [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.md), patient, practitioner role, organizations, condition, and observations | Covered. |
| Send referral | [Example eReferral Task - Requested State](Task-ExampleERefTaskRequested.md) | [PH eReferral Task](StructureDefinition-ereferral-task.md)and[Initial referral Bundle](Bundle-ExampleERefSubmissionBundle.md) | Covered. |
| Receive referral | [Example eReferral Task - Received State](Task-ExampleERefTaskReceived.md) | Receiving organization fixture and Task owner assignment | Covered. |
| Respond with receiving outcome | [Example eReferral Task - Accepted](Task-ExampleERefTaskAccepted.md) | [Rejected](Task-ExampleERefTaskRejected.md)and[Referred Onward](Task-ExampleERefTaskReferredOnward.md)Tasks, issue[#47](https://github.com/UPM-NTHC/ph-ereferral/issues/47), and PR[#84](https://github.com/UPM-NTHC/ph-ereferral/pull/84) | Covered for accepted, declined, and referred-onward responses. |
| Close referral | [Example eReferral Task - Completed with Back Referral](Task-ExampleERefTaskCompleted.md) | `Task.output`points to the back referral ServiceRequest | Covered. |

#### Back Referral Coverage

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| Decide to discharge patient | BREF-01, BREF-02 | [Example Back Referral Encounter](Encounter-ExampleERefBackReferralEncounter.md) | [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.md) | Covered. |
| Fill out back referral form | BREF-04, BREF-05, BREF-08, BREF-10 to BREF-12, BREF-14 to BREF-28 | [Example Back Referral ServiceRequest](ServiceRequest-ExampleERefBackReferralServiceRequest.md) | [Attending PractitionerRole](PractitionerRole-ExampleERefPractitionerRoleAttending.md),[physical exam](Observation-ExampleERefBackReferralPhysicalExam.md),[initial impression](Condition-ExampleERefBackReferralInitialImpression.md),[final diagnosis](Condition-ExampleERefBackReferralFinalDiagnosis.md),[management](Procedure-ExampleERefBackReferralProcedure.md),[tests](DiagnosticReport-ExampleERefBackReferralDiagnosticReport.md),[discharge medication](MedicationRequest-ExampleERefDischargeMedicationMethyldopa.md),[treatment regimen](MedicationStatement-ExampleERefTreatmentRegimenAntihypertensive.md),[treatment not given](MedicationStatement-ExampleERefTreatmentNotGivenCalcium.md) | Covered. |
| Instruct patient about follow-up | BREF-29 to BREF-31 | `ServiceRequest.patientInstruction`on the back referral |   | Covered as text. |
| Send patient home with back referral form | (BREF-32 rejected) | None |   | Not modeled by design. |
| Record back referral in the registry | BREF-33 | [Example Back Referral Task - Requested](Task-ExampleERefBackReferralTaskRequested.md) | [Back Referral Bundle](Bundle-ExampleERefBackReferralBundle.md),[Provenance](Provenance-ExampleERefBackReferralProvenance.md) | Covered. |
| Receive back referral form | BREF-34 | [Example Back Referral Task - Received](Task-ExampleERefBackReferralTaskReceived.md) |   | Covered. |

#### Profile Coverage

| | | |
| :--- | :--- | :--- |
| PH eReferral ServiceRequest | Forward referral request | [StructureDefinition-ereferral-service-request.html](StructureDefinition-ereferral-service-request.md) |
| PH eReferral Back Referral ServiceRequest | Back referral request | [StructureDefinition-ereferral-back-referral-service-request.html](StructureDefinition-ereferral-back-referral-service-request.md) |
| PH eReferral Task | Workflow state tracking for forward and back referral | [StructureDefinition-ereferral-task.html](StructureDefinition-ereferral-task.md) |
| ERefEncounter | Referring facility encounter context | [StructureDefinition-ereferral-encounter.html](StructureDefinition-ereferral-encounter.md) |
| ERefBackReferralEncounter | Receiving facility admission and discharge | [StructureDefinition-ereferral-back-referral-encounter.html](StructureDefinition-ereferral-back-referral-encounter.md) |
| ERefPatient | Patient, including civil status (BREF-15) | [StructureDefinition-ereferral-patient.html](StructureDefinition-ereferral-patient.md) |
| PH eReferral PractitionerRole | Referring practitioner, care navigator, and attending physician | [StructureDefinition-ereferral-practitioner-role.html](StructureDefinition-ereferral-practitioner-role.md) |
| PH eReferral Provenance | Audit and signature support | [StructureDefinition-ereferral-provenance.html](StructureDefinition-ereferral-provenance.md) |
| PH eReferral MedicationRequest | Discharge medication (BREF-24, BREF-25) | [StructureDefinition-ereferral-medication-request.html](StructureDefinition-ereferral-medication-request.md) |
| PH eReferral MedicationStatement | Treatment regimen (BREF-26 to BREF-28) | [StructureDefinition-ereferral-medication-statement.html](StructureDefinition-ereferral-medication-statement.md) |
| PH eReferral MedicationAdministration | Optional clinical summary support | [StructureDefinition-ereferral-medication-administration.html](StructureDefinition-ereferral-medication-administration.md) |
| ERefImmunization | Optional clinical summary support | [StructureDefinition-ereferral-immunization.html](StructureDefinition-ereferral-immunization.md) |
| PH eReferral DiagnosticReport | Diagnostic report and attachment support (REF-40, BREF-20, BREF-21) | [StructureDefinition-ereferral-diagnostic-report.html](StructureDefinition-ereferral-diagnostic-report.md) |

#### Example Coverage

| | | |
| :--- | :--- | :--- |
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

#### Gaps and Deferred Coverage

* No automated create/send/receive/respond/close scenario script is present.
* No multi-server exchange harness is present.
* Non-response and SLA escalation are deferred.
* The back referral signature (BREF-07) is under TDG review.

