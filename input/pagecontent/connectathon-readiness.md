# Connectathon Quick-Start, Test Pack, and Release Readiness

This page gives implementers and reviewers a minimum, repeatable path for testing the draft PH eReferral IG v0.2 content, forward and back referral, from a clean checkout. It separates the testable minimum path from background reference material so connectathon participants can tell the difference between an IG defect, a fixture defect, and a missing instruction.

## v0.2 Quick-Start

<div class="ph-table" markdown="1">

| Item | v0.2 expectation |
|------|------------------|
| Purpose | Validate the complete PH eReferral loop (forward referral and back referral) using the IG profiles and examples. |
| Intended users | IG authors, implementers, vendors, validators, and connectathon testers. |
| FHIR version | FHIR R4, version `4.0.1`. |
| IG version | `0.2.0`, release label `ci-build`. |
| Required dependency | PH Core package `fhir.ph.core` as configured in `sushi-config.yaml`. |
| Current continuous build | [PH eReferral continuous build](https://build.fhir.org/ig/UPM-NTHC/ph-ereferral/). Treat this as a CI build, not a versioned IG publication. |
| Source release tag | [Release `0.1.0`](https://github.com/UPM-NTHC/ph-ereferral/releases/tag/0.1.0). Issue [#73](https://github.com/UPM-NTHC/ph-ereferral/issues/73) tracks versioned IG deployment paths. |

</div>

Minimum implementer setup:

1. Git client for cloning the repository.
2. Node.js and SUSHI for compiling FSH.
3. Java runtime compatible with the IG Publisher used by this repository.
4. Ruby/Jekyll where required by the local or CI publisher template.
5. Network access for first-time package and publisher downloads unless the needed packages are already cached.

## Build and Validate the IG

Clone the repository:

```bash
git clone https://github.com/UPM-NTHC/ph-ereferral.git
cd ph-ereferral
```

Compile FSH only:

```bash
sushi .
```

Expected SUSHI result:

- `fsh-generated/resources/ImplementationGuide-fhir.ph.ereferral.json` is generated.
- The summary reports `0 Errors`.
- If `fhir.ph.core#dev` is not cached locally, SUSHI may fall back to the locally available PH Core package. Record that package state in test evidence.

Download the IG Publisher (use `curl.exe` in Windows PowerShell):

```bash
curl -L https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar -o input-cache/publisher.jar --create-dirs
```

Run the full IG build:

```bash
java -jar input-cache/publisher.jar -ig .
```

Run the Publisher directly in offline terminology mode:

```bash
java -jar input-cache/publisher.jar -ig . -tx n/a
```

Expected Publisher result:

- `output/index.html` and `output/qa.html` are produced.
- The command exits successfully.
- `output/qa.html` is reviewed for errors, warnings, broken links, and terminology limitations before claiming release readiness.

Known build limitations:

- Issue [#73](https://github.com/UPM-NTHC/ph-ereferral/issues/73) tracks versioned IG deployment paths. The source repository has a `0.1.0` release tag, but a versioned publication URL is not yet available; cite commit hashes or branch build URLs for CI builds.
- Offline terminology mode can report terminology expansion limitations that must be distinguished from profile or example defects.
- If the local build uses a cached PH Core package instead of `fhir.ph.core#dev`, record the actual package used in the evidence table.

## Minimum By-Hand Test

Use this as the connectathon smoke test from a clean checkout with the listed fixtures. The expected result is a traceable referral request that moves from creation, to receiving-facility response, to closure by a back referral that the referring facility receives.

<div class="ph-table" markdown="1">

| Step | Action | Fixture or artifact | Expected result |
|------|--------|---------------------|-----------------|
| 1 | Create referral | [Example eReferral ServiceRequest](ServiceRequest-ExampleERefServiceRequest.html) | A referral request exists with `status = active`, `intent = order`, a patient subject, a requester, a receiving facility, and a clinical reason. |
| 2 | Send referral | [Example eReferral Task - Requested State](Task-ExampleERefTaskRequested.html) | A workflow Task exists with `status = requested`, focused on the ServiceRequest. The requester is populated and the receiving owner is not yet assigned. |
| 3 | Receive referral | [Example eReferral Task - Received State](Task-ExampleERefTaskReceived.html) | The receiving facility has acknowledged the referral Task and `owner` is populated. |
| 4 | Respond with receiving-facility outcome | [Example eReferral Task - Accepted](Task-ExampleERefTaskAccepted.html), [Rejected](Task-ExampleERefTaskRejected.html), and [Referred Onward](Task-ExampleERefTaskReferredOnward.html) | `status = accepted` when the receiving facility takes the case; `status = rejected` with `statusReason` for a declined referral; or `status = rejected` plus `businessStatus = referred-onward` when the case is redirected. |
| 5 | Treat and discharge | [Example Back Referral Encounter](Encounter-ExampleERefBackReferralEncounter.html) | A new receiving-facility Encounter with `basedOn` = forward referral, admission and discharge dates (BREF-01, BREF-02), and the attending physician (BREF-04, BREF-05). |
| 6 | Send back referral | [Example Back Referral Bundle](Bundle-ExampleERefBackReferralBundle.html) | The transaction creates the [back referral ServiceRequest](ServiceRequest-ExampleERefBackReferralServiceRequest.html) with `basedOn` = forward referral, the final diagnosis, discharge summary, discharge medications, follow-up instructions, and a [back referral Task](Task-ExampleERefBackReferralTaskRequested.html) with `status = requested`. |
| 7 | Close forward referral | [Example eReferral Task - Completed with Back Referral](Task-ExampleERefTaskCompleted.html) | The forward referral Task has `status = completed` and `output.valueReference` = back referral ServiceRequest. |
| 8 | Receive back referral | [Example Back Referral Task - Received](Task-ExampleERefBackReferralTaskReceived.html) | The destination facility sets the back referral Task to `status = received`; `lastModified` is the date received (BREF-34). |

</div>

See [Capturing Referral State](referral-state.html) for the update requests and polling queries.

Pass criteria for the by-hand test:

- Required examples render in the IG.
- The ServiceRequest references the patient, requester, receiving facility, and clinical reason needed for the scenario.
- The Task examples preserve a coherent state progression from requested to received, accepted, and completed.
- The back referral ServiceRequest can be found from the forward referral with `ServiceRequest?based-on=ServiceRequest/{id}`, and from the completed forward Task through `Task.output`.
- The back referral carries all BREF rows marked Required (BREF-01, 02, 04, 05, 11, 14, 18, 19, 22, 29 to 31, 34).

Fail criteria:

- A required fixture is missing from the rendered IG.
- A required reference cannot be followed.
- The state progression cannot be explained using the current v0.2 artifacts.
- QA reports a broken link for a required profile, example, or page used in this test.

## Test Data Pack

Required fixtures for the minimum test:

<div class="ph-table" markdown="1">

| Fixture | Link | Test role |
|---------|------|-----------|
| Referral request | [Example eReferral ServiceRequest](ServiceRequest-ExampleERefServiceRequest.html) | Primary referral order under test. |
| Patient | [Example eReferral Patient](Patient-ExampleERefPatient.html) | Referral subject. |
| Referring practitioner | [Example Referring Practitioner](Practitioner-ExampleERefPractitionerSubmission.html) | Clinician creating the referral. |
| Referring practitioner role | [Example Referring Practitioner Role](PractitionerRole-ExampleERefPractitionerRoleSubmission.html) | Links practitioner to referring facility. |
| Referring facility | [Example Referring Facility](Organization-ExampleERefOrganizationKaliboHC.html) | Initiating facility. |
| Receiving facility | [Example Receiving Hospital](Organization-ExampleERefOrganizationDRSTMH.html) | Intended receiving facility. |
| Clinical condition | [Example Condition - Severe Pre-eclampsia](Condition-ExampleERefCondition.html) | Referral reason evidence. |
| Blood pressure observation | [Example Blood Pressure Observation](Observation-ExampleERefObservationBP.html) | Supporting clinical information. |
| Requested Task | [Example eReferral Task - Requested State](Task-ExampleERefTaskRequested.html) | Sent referral workflow state. |
| Received Task | [Example eReferral Task - Received State](Task-ExampleERefTaskReceived.html) | Receiving-facility acknowledgement state. |
| Encounter context | [Example eReferral Encounter - Initiated Facility Visit](Encounter-ExampleERefSubmissionEncounter.html) | Encounter context for the referral episode (initiating facility visit). |
| Accepted Task | [Example eReferral Task - Accepted](Task-ExampleERefTaskAccepted.html) | Receiving facility takes the case. |
| Completed Task | [Example eReferral Task - Completed with Back Referral](Task-ExampleERefTaskCompleted.html) | Forward referral closed by the back referral. |
| Back referral encounter | [Example Back Referral Encounter](Encounter-ExampleERefBackReferralEncounter.html) | Admission and discharge at the receiving facility. |
| Back referral request | [Example Back Referral ServiceRequest](ServiceRequest-ExampleERefBackReferralServiceRequest.html) | Back referral under test. |
| Attending physician role | [Example PractitionerRole - Dr. Teresa Santos](PractitionerRole-ExampleERefPractitionerRoleAttending.html) | Back-referring attending physician. |
| Final diagnosis | [Example Condition - Final Diagnosis](Condition-ExampleERefBackReferralFinalDiagnosis.html) | BREF-18. |
| Discharge medication | [Example Discharge Medication - Methyldopa](MedicationRequest-ExampleERefDischargeMedicationMethyldopa.html) | BREF-24, BREF-25. |
| Treatment regimen | [Example Treatment Regimen](MedicationStatement-ExampleERefTreatmentRegimenAntihypertensive.html) | BREF-26, BREF-27. |
| Back referral Tasks | [Requested](Task-ExampleERefBackReferralTaskRequested.html) and [Received](Task-ExampleERefBackReferralTaskReceived.html) | Back referral delivery and receipt. |
| Back referral bundle | [Example Back Referral Bundle](Bundle-ExampleERefBackReferralBundle.html) | Single transaction for the back referral. |

</div>

Optional fixtures:

<div class="ph-table" markdown="1">

| Fixture | Link | Optional use |
|---------|------|--------------|
| Provenance signature | [Example eReferral Provenance with Signature](Provenance-ExampleERefProvenanceSubmission.html) | Demonstrates signature attestation. |
| Medication administration | [Example Chronic Medication Administration](MedicationAdministration-ExampleERefMedicationAdministrationChronic.html) | Clinical summary support. |
| Antibiotic administration | [Example Antibiotic Administration](MedicationAdministration-ExampleERefMedicationAdministrationAntibiotic.html) | Treatment-given support. |
| Immunization | [ERefImmunization Example - Routine Immunization](Immunization-ExampleERefImmunizationRoutine.html) | Immunization support. |

</div>

## Automated or Semi-Automated Testing

Available checks:

- `sushi .` checks FSH syntax, generates JSON resources, and catches duplicate instance names.
- `java -jar input-cache/publisher.jar -ig .` runs the full project build.
- `java -jar input-cache/publisher.jar -ig . -tx n/a` runs an offline Publisher build that can be used when terminology server access is slow or unavailable.
- GitHub Actions runs repository validation on pull requests according to `.github/workflows/validate-docs.yml`.

Not yet available:

- There is no executable connectathon workflow test script that automatically performs create/send/receive/respond/close assertions.
- There is no multi-server exchange test harness in this repository.

For v0.2, passing the automated build does not replace the by-hand test. It only proves that the IG artifacts can be generated and validated by the available build tooling.

## Test Evidence Summary

Record one row per connectathon run, release candidate, or reviewer verification.

<div class="ph-table" markdown="1">

| Evidence field | Value to record |
|----------------|-----------------|
| What was tested | Minimum create, send, receive, respond, close, back-refer, and receive-back-referral path using the fixtures listed above. |
| Who tested it | Tester name, organization, and role. |
| Date tested | Calendar date in `YYYY-MM-DD` format. |
| Build or commit tested | Release tag, branch build URL, or commit SHA. |
| Build result | SUSHI result, Publisher result, and QA summary. |
| By-hand test result | Pass, fail, or pass with limitations. |
| Known unresolved issues | Links to unresolved issues that affect interpretation of the result. |

</div>

Current v0.2 readiness status:

- The minimum test path is documented.
- The fixture set is identified.
- Formal connectathon execution evidence has not yet been recorded in this repository.

## Known Limitations for v0.2

- The back referral signature (BREF-07) is under TDG review, so the back referral Provenance has no signature.
- Follow-up date and facility (BREF-30, BREF-31) are text inside `ServiceRequest.patientInstruction`.
- Non-response and SLA handling are deferred until timing and escalation rules are formally defined.
- Facility and network identification examples use facility identifiers for testing, but operational registry lookup, HCPN membership, and routing rules are not fully specified in this v0.2 test pack.
- Attachment exchange, consent, authentication, authorization, transport security, and data-protection controls are outside the current by-hand test.
- Multi-server testing has not yet been completed.
- Versioned IG deployment paths are pending issue [#73](https://github.com/UPM-NTHC/ph-ereferral/issues/73); source release tag `0.1.0` is available.

## Release Readiness Documentation

Use these linked pages when preparing or reviewing a v0.2 release candidate:

- [Scope and Release Notes](v01-scope.html)
- [Coverage Map](coverage-map.html)
- [Decision Log and ADR Status](decision-log.html)

Release-readiness checklist for v0.2:

- SUSHI completes with `0 Errors`.
- The IG Publisher completes and `output/qa.html` is reviewed.
- Required fixtures in the test data pack render and links are valid.
- The by-hand test is executed and evidence is recorded.
- Known limitations are accepted or converted into release blockers.
- TDG technical review confirms the workflow and terminology interpretation.
- Product owner review confirms the v0.2 release scope.
