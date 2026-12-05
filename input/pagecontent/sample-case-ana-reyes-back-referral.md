# Sample Case: Ana Reyes Back Referral — Closing the Referral Loop

> **Target Audience:** Connectathon participants and implementers who have worked through the [Ana Reyes forward referral tutorial](sample-case-ana-reyes.html) and now want to send the back referral.
>
> **Prerequisite:** The forward referral Bundle from the first tutorial has been posted, so the Patient, both facilities, and the forward referral ServiceRequest and Task already exist on the server.

**Test Server (REST API):** `https://cdr.fhirlab.net/fhir`  
**Terminology Server (Code Lookup):** `https://tx.fhirlab.net/fhir`

This tutorial continues Ana Reyes' story at Dr. Rafael S. Tumbokon Memorial Hospital (DRSTMH). You will close the forward referral, send a back referral to Kalibo Health Center (KHC) in one transaction Bundle, and record its receipt at KHC. It follows the CDG Back Referral Data Dictionary (BREF-01 to BREF-34) and decision [D-009](decision-log.html): the back referral is a new ServiceRequest whose `basedOn` points to the forward referral.

---

## Table of Contents

1. [The Case Scenario](#the-case-scenario)
2. [How the Back Referral Links to the Forward Referral](#how-the-back-referral-links-to-the-forward-referral)
3. [BREF Data Element Map](#bref-data-element-map)
4. [The Back Referral Bundle](#the-back-referral-bundle)
5. [Closing the Forward Referral](#closing-the-forward-referral)
6. [Receiving the Back Referral](#receiving-the-back-referral)
7. [Searching for Back Referrals](#searching-for-back-referrals)
8. [Links to Rendered Artifacts](#links-to-rendered-artifacts)

---

## The Case Scenario

### Clinical Summary

<div class="ph-table" markdown="1">

| Item | Detail |
| --- | --- |
| Patient | Ana Luisa Reyes, 38, married (BREF-15), G2P1, referred at 32 weeks AOG for severe pre-eclampsia |
| Admitted | 18 June 2026, 11:00 at DRSTMH (BREF-01) |
| Initial impression | Severe pre-eclampsia, 32 weeks AOG (BREF-17) |
| Management | Magnesium sulfate, IV hydralazine, betamethasone; emergency cesarean section on 19 June 2026 (BREF-19) |
| Test | Pre-discharge CBC on 23 June 2026: Hgb 105 g/L, platelets 182 x10^9/L (BREF-20, BREF-21) |
| Final diagnosis | ICD-10 O14.1 Severe pre-eclampsia, co-coded SNOMED CT 46764007 (BREF-18) |
| Discharged | 24 June 2026, 10:00 (BREF-02) |
| Attending physician | Dr. Teresa Santos, DRSTMH (BREF-04, BREF-05) |
| Discharge medications | Methyldopa 250 mg every 8 hours; ferrous sulfate 325 mg once a day (BREF-24, BREF-25) |
| Treatment regimen | Methyldopa started 19 June 2026; calcium carbonate not given during admission (BREF-26 to BREF-28) |
| Follow-up | Kalibo Health Center on 1 July 2026 (BREF-29 to BREF-31) |
| Back referral issued | 24 June 2026, 10:30 (BREF-14, BREF-33) |
| Back referral received at KHC | 25 June 2026, 09:15 (BREF-34) |

</div>

---

## How the Back Referral Links to the Forward Referral

<div class="ph-table" markdown="1">

| Resource | Element | Points to |
| --- | --- | --- |
| Back referral ServiceRequest | `basedOn` | Forward referral ServiceRequest |
| Back referral Encounter (DRSTMH stay) | `basedOn` | Forward referral ServiceRequest |
| Back referral ServiceRequest | `encounter` | Back referral Encounter |
| Back referral ServiceRequest | `performer` | Kalibo Health Center (destination facility) |
| Back referral Task | `focus` | Back referral ServiceRequest |
| Forward referral Task (completed) | `output.valueReference` | Back referral ServiceRequest |

</div>

The forward referral already exists on the server, so the Bundle references it with a literal reference such as `ServiceRequest/{forward-sr-id}`. In the IG example this is `ServiceRequest/ExampleERefServiceRequest`. **Replace it with the id the server assigned** when you posted the forward referral Bundle. Everything created in this Bundle uses `urn:uuid:` references, as in the first tutorial.

---

## BREF Data Element Map

<div class="ph-table" markdown="1">

| BREF | Data element | Required | FHIR location in the example |
| --- | --- | --- | --- |
| BREF-01 | Date of Admission | Yes | `Encounter.period.start` |
| BREF-02 | Date of Discharge | Yes | `Encounter.period.end` |
| BREF-04 | Attending Physician | Yes | `ServiceRequest.requester` → PractitionerRole → Practitioner; `Encounter.participant` (`ATND`) |
| BREF-05 | Attending Physician Role | Yes | `PractitionerRole.code` |
| BREF-07 | Professional Signature | No | In TDG review. Provenance records authorship only. |
| BREF-08 | Receiving Facility Address | No | `Encounter.serviceProvider` → `Organization.address` |
| BREF-10 | Receiving Facility PAN | No | `Organization.identifier` (system `http://nhdr.gov.ph/fhir/Identifier/philhealthaccreditationnumber`) |
| BREF-11 | Destination Facility | Yes | `ServiceRequest.performer` |
| BREF-12 | Destination Facility PAN | No | `ServiceRequest.performer` → `Organization.identifier` |
| BREF-14 | Date of Back Referral | Yes | `ServiceRequest.authoredOn` |
| BREF-15 | Civil Status | No | `Patient.maritalStatus` |
| BREF-16 | Physical Examination Findings | No | `ServiceRequest.supportingInfo` → Observation (`valueString`) |
| BREF-17 | Initial Impression | No | `ServiceRequest.supportingInfo` → Condition (`provisional`) |
| BREF-18 | Final Diagnosis | Yes | `ServiceRequest.reasonReference` → Condition (`confirmed`) |
| BREF-19 | Action Taken / Management | Yes | `ServiceRequest.supportingInfo` → `Procedure.note` |
| BREF-20 | Test Performed | No | `DiagnosticReport.code`, `DiagnosticReport.effectiveDateTime` |
| BREF-21 | Test Result | No | `DiagnosticReport.presentedForm` |
| BREF-22 | Recommendations | Yes | `ServiceRequest.patientInstruction` |
| BREF-23 | Remarks | No | `ServiceRequest.note` |
| BREF-24 | Discharge Medicine | No | `MedicationRequest.medicationCodeableConcept` |
| BREF-25 | Discharge Medication Instruction | No | `MedicationRequest.dosageInstruction.patientInstruction` |
| BREF-26 | Treatment Regimen | No | `MedicationStatement.medicationCodeableConcept` |
| BREF-27 | Date Treatment Started / Resumed | No | `MedicationStatement.effectivePeriod.start` |
| BREF-28 | Reason Treatment Not Given | No | `MedicationStatement.statusReason` with `status = not-taken` |
| BREF-29 | Home Instruction | Yes | `ServiceRequest.patientInstruction` |
| BREF-30 | Follow-up Visit Date | Yes | `ServiceRequest.patientInstruction` |
| BREF-31 | Follow-up Facility | Yes | `ServiceRequest.patientInstruction` |
| BREF-33 | Date Recorded in Registry | No | `ServiceRequest.authoredOn` |
| BREF-34 | Date Received by Destination Facility | Yes | Back referral `Task.lastModified` with `Task.status = received` |

</div>

BREF-03, BREF-06, BREF-09, BREF-13 and BREF-32 were rejected by TDG and are not carried.

---

## The Back Referral Bundle

DRSTMH sends one transaction Bundle with 18 entries:

- **Conditional PUT (5 entries):** Patient (now with civil status), Practitioner Dr. Teresa Santos, Organization KHC and Organization DRSTMH (both with PhilHealth PAN), and PractitionerRole for Dr. Santos at DRSTMH.
- **POST (13 entries):** back referral Encounter, 2 Conditions (initial impression and final diagnosis), physical exam Observation, Procedure, DiagnosticReport, 2 MedicationRequests, 2 MedicationStatements, back referral ServiceRequest, back referral Task, and Provenance.

The key resource is the back referral ServiceRequest:

```jsonc
{
  "resourceType": "ServiceRequest",
  "meta": {"profile": ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-back-referral-service-request"]},
  "status": "active",
  "intent": "order",
  "code": {"coding": [{"system": "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow", "code": "back-referral"}]},
  "basedOn": [{"reference": "ServiceRequest/{forward-sr-id}"}],          // D-009
  "subject": {"reference": "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"},
  "encounter": {"reference": "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"}, // BREF-01, 02
  "authoredOn": "2026-06-24T10:30:00+08:00",                              // BREF-14, 33
  "requester": {"reference": "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"}, // BREF-04, 05
  "performer": [{"reference": "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"}], // BREF-11, 12
  "reasonReference": [{"reference": "urn:uuid:2ce01785-7686-473d-ac6a-13cd58bc6edd"}], // BREF-18
  "supportingInfo": [ /* BREF-16, 17, 19 to 21, 24 to 28 */ ],
  "patientInstruction": "Recommendations: ...\nHome instructions: ...\nFollow-up visit date: 2026-07-01.\nFollow-up facility: Kalibo Health Center (NHFR 3056).", // BREF-22, 29 to 31
  "note": [{"text": "Baby remains in the DRSTMH NICU. ..."}]               // BREF-23
}
```

### Full Bundle Downloads

- **JSON**: [`Bundle-ExampleERefBackReferralBundle.json`](Bundle-ExampleERefBackReferralBundle.json)
- **Rendered**: [`Bundle-ExampleERefBackReferralBundle.html`](Bundle-ExampleERefBackReferralBundle.html)
- **FSH Source**: [`input/fsh/examples/ERefBackReferralBundle.fsh`](https://github.com/UPM-NTHC/ph-ereferral/blob/main/input/fsh/examples/ERefBackReferralBundle.fsh)

Save the JSON as `ana-reyes-back-referral-bundle.json`, replace `ServiceRequest/ExampleERefServiceRequest` with your forward referral id, then post it:

```bash
curl -s -X POST "https://cdr.fhirlab.net/fhir" \
  -H "Content-Type: application/fhir+json" \
  -H "Accept: application/fhir+json" \
  -d @ana-reyes-back-referral-bundle.json | jq '.entry[].response.location'
```

---

## Closing the Forward Referral

When DRSTMH issues the back referral, it completes the forward referral Task and points its output at the back referral. See [Example eReferral Task - Completed with Back Referral](Task-ExampleERefTaskCompleted.html).

```bash
curl -s -X PATCH "https://cdr.fhirlab.net/fhir/Task/{forward-task-id}" \
  -H "Content-Type: application/json-patch+json" \
  -H "Accept: application/fhir+json" \
  -d '[
    {"op": "replace", "path": "/status", "value": "completed"},
    {"op": "replace", "path": "/lastModified", "value": "2026-06-24T10:30:00+08:00"},
    {"op": "add", "path": "/executionPeriod", "value": {"start": "2026-06-18T09:50:00+08:00", "end": "2026-06-24T10:30:00+08:00"}},
    {"op": "add", "path": "/output", "value": [{
      "type": {"coding": [{"system": "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow", "code": "back-referral"}]},
      "valueReference": {"reference": "ServiceRequest/{back-referral-sr-id}"}
    }]}
  ]'
```

---

## Receiving the Back Referral

KHC records receipt by setting the back referral Task to `received`. `lastModified` is the date received (BREF-34). See [Example Back Referral Task - Received](Task-ExampleERefBackReferralTaskReceived.html).

```bash
curl -s -X PATCH "https://cdr.fhirlab.net/fhir/Task/{back-referral-task-id}" \
  -H "Content-Type: application/json-patch+json" \
  -H "Accept: application/fhir+json" \
  -d '[
    {"op": "replace", "path": "/status", "value": "received"},
    {"op": "add", "path": "/businessStatus", "value": {"coding": [{"system": "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow", "code": "received"}]}},
    {"op": "replace", "path": "/lastModified", "value": "2026-06-25T09:15:00+08:00"}
  ]'
```

This closes the referral loop.

---

## Searching for Back Referrals

<div class="ph-table" markdown="1">

| Question | Example search |
| --- | --- |
| Has my referral been answered with a back referral? | `GET /ServiceRequest?based-on=ServiceRequest/{forward-sr-id}` |
| Which back referrals are waiting at my facility? | `GET /Task?code=https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow%7Cback-referral&owner=Organization/{khc-id}&status=requested` |
| What did the receiving facility send back? | `GET /ServiceRequest/{back-referral-sr-id}?_include=ServiceRequest:supporting-info` (where supported) |

</div>

Search parameter support is a server capability decision; check the server CapabilityStatement.

---

## Links to Rendered Artifacts

### Profiles Used

- [PH eReferral Back Referral ServiceRequest](StructureDefinition-ereferral-back-referral-service-request.html)
- [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.html)
- [PH eReferral MedicationRequest](StructureDefinition-ereferral-medication-request.html)
- [PH eReferral MedicationStatement](StructureDefinition-ereferral-medication-statement.html)
- [PH eReferral Task](StructureDefinition-ereferral-task.html)
- [PH eReferral Condition](StructureDefinition-ereferral-condition.html), [PH eReferral Observation](StructureDefinition-ereferral-observation.html), [PH eReferral Procedure](StructureDefinition-ereferral-procedure.html), [PH eReferral DiagnosticReport](StructureDefinition-ereferral-diagnostic-report.html)

### Example Instances Used

- [Back Referral ServiceRequest](ServiceRequest-ExampleERefBackReferralServiceRequest.html)
- [Back Referral Encounter](Encounter-ExampleERefBackReferralEncounter.html)
- [Dr. Teresa Santos](Practitioner-ExampleERefPractitionerAttending.html) and [her PractitionerRole](PractitionerRole-ExampleERefPractitionerRoleAttending.html)
- [Initial Impression](Condition-ExampleERefBackReferralInitialImpression.html) and [Final Diagnosis](Condition-ExampleERefBackReferralFinalDiagnosis.html)
- [Physical Exam](Observation-ExampleERefBackReferralPhysicalExam.html), [Management](Procedure-ExampleERefBackReferralProcedure.html), [CBC](DiagnosticReport-ExampleERefBackReferralDiagnosticReport.html)
- [Methyldopa](MedicationRequest-ExampleERefDischargeMedicationMethyldopa.html) and [Ferrous Sulfate](MedicationRequest-ExampleERefDischargeMedicationFerrousSulfate.html)
- [Antihypertensive Regimen](MedicationStatement-ExampleERefTreatmentRegimenAntihypertensive.html) and [Calcium Not Given](MedicationStatement-ExampleERefTreatmentNotGivenCalcium.html)
- [Back Referral Task - Requested](Task-ExampleERefBackReferralTaskRequested.html), [Back Referral Task - Received](Task-ExampleERefBackReferralTaskReceived.html), [Forward Task - Accepted](Task-ExampleERefTaskAccepted.html), [Forward Task - Completed](Task-ExampleERefTaskCompleted.html)
- [Back Referral Provenance](Provenance-ExampleERefBackReferralProvenance.html)
- [Back Referral Bundle](Bundle-ExampleERefBackReferralBundle.html)
