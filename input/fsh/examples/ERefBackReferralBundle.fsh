// =============================================================================
// PH eReferral Back Referral — Ana Reyes Referral Journey (continued)
//
// Dr. Rafael S. Tumbokon Memorial Hospital (DRSTMH) → Kalibo Health Center (KHC)
//
// CDG Back Referral Data Dictionary (BREF-01 to BREF-34), rows marked
// "Final for IG Dev". The back referral is a NEW ServiceRequest whose basedOn
// points to the forward referral ExampleERefServiceRequest (decision D-009).
// =============================================================================

/**
 * ============================================================================================
 * BACK REFERRAL SUMMARY: ANA LUISA REYES
 * ============================================================================================
 * Admitted:          18 June 2026, 11:00 (DRSTMH, from the KHC eReferral)
 * Management:        Magnesium sulfate seizure prophylaxis, IV hydralazine, betamethasone.
 *                    Emergency cesarean section on 19 June 2026 at 32 weeks AOG.
 * Discharged:        24 June 2026, 10:00
 * Attending:         Dr. Teresa Santos, OB-GYN (DRSTMH)
 * Initial impression: Severe pre-eclampsia, 32 weeks AOG
 * Final diagnosis:   O14.1 Severe pre-eclampsia (delivered)
 * Discharge meds:    Methyldopa 250 mg TID; Ferrous sulfate 325 mg OD
 * Follow-up:         Kalibo Health Center, 1 July 2026 (BP check and wound check)
 * Back referral received at KHC: 25 June 2026, 09:15
 * ============================================================================================
 */

// --- PRACTITIONER — BREF-04 Back-referring attending physician ----------------
Instance: ExampleERefPractitionerAttending
InstanceOf: PHCorePractitioner
Usage: #example
Title: "Example Attending Physician — Dr. Teresa Santos"
Description: "Dr. Teresa Santos, attending obstetrician-gynecologist at Dr. Rafael S. Tumbokon Memorial Hospital, who completes Ana Reyes' back referral."

* name.use = #official
* name.family = "Santos"
* name.given[0] = "Teresa"
* name.prefix = "Dr."
// PH Core 0.2.1: the PRC license is a qualification (slice PRCLicense, invariant ph-prc-001).
* qualification[PRCLicense].code = $phcore-prc#2200 "Physician"
* qualification[PRCLicense].identifier.system = "https://www.prc.gov.ph"
* qualification[PRCLicense].identifier.value = "6123457"
// Searchable copy of the PRC number for the conditional PUT
* identifier.system = "https://www.prc.gov.ph"
* identifier.value = "6123457"


// --- PRACTITIONERROLE — BREF-04/05 Attending physician role at DRSTMH --------
Instance: ExampleERefPractitionerRoleAttending
InstanceOf: ERefPractitionerRole
Usage: #example
Title: "Example PractitionerRole — Dr. Teresa Santos at DRSTMH"
Description: "Links Dr. Teresa Santos to Dr. Rafael S. Tumbokon Memorial Hospital as the back-referring attending physician (BREF-04, BREF-05)."

* practitioner.reference = "urn:uuid:af76fd20-1a44-4ca5-a2c9-7f6fa37a9c2b"
* organization.reference = "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
// BREF-05: reuses the Practitioner Role value set from the forward referral
* code = $sct#158965000 "Medical practitioner"
// Facility-scoped role identifier: <NHFR code>-<PRC number> (see the submission Bundle notes)
* identifier.system = "https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role"
* identifier.value = "513-6123457"
// Proposed (pending team decision): facility-issued role identifier with assigner, per AU Base (https://build.fhir.org/ig/hl7au/au-fhir-base/StructureDefinition-au-localorderidentifier-definitions.html)
// * identifier.system = "https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/practitioner-role"
// * identifier.value = "ROLE-000103"
// * identifier.assigner.reference = "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"


// --- ENCOUNTER — BREF-01 Admission, BREF-02 Discharge -------------------------
Instance: ExampleERefBackReferralEncounter
InstanceOf: ERefBackReferralEncounter
Usage: #example
Title: "Example Back Referral Encounter — Ana Reyes DRSTMH Admission"
Description: "Inpatient stay at DRSTMH that followed the forward referral and ended in discharge and a back referral to Kalibo Health Center."

* status = #finished
* class = $v3-ActCode#IMP "inpatient encounter"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
// The forward referral that brought the patient in
* basedOn = Reference(ExampleERefServiceRequest)
// BREF-01, BREF-02 (Philippine offset +08:00)
* period.start = "2026-06-18T11:00:00+08:00"
* period.end = "2026-06-24T10:00:00+08:00"
// BREF-04, BREF-05: attending physician
* participant[0].type = http://terminology.hl7.org/CodeSystem/v3-ParticipationType#ATND "attender"
* participant[=].individual.reference = "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
// BREF-08, BREF-10: receiving facility returning the patient
* serviceProvider.reference = "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"


// --- CONDITION — BREF-17 Initial Impression -----------------------------------
Instance: ExampleERefBackReferralInitialImpression
InstanceOf: ERefCondition
Usage: #example
Title: "Example Condition — Initial Impression at DRSTMH"
Description: "Initial impression recorded on admission at DRSTMH before the final diagnosis (BREF-17)."

* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#provisional "Provisional"
* category = $condition-category#encounter-diagnosis "Encounter Diagnosis"
* code = $sct#398254007 "Pre-eclampsia"
  * text = "Severe pre-eclampsia, 32 weeks AOG, G2P1"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* encounter.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
* recordedDate = "2026-06-18T11:30:00+08:00"


// --- CONDITION — BREF-18 Final Diagnosis --------------------------------------
Instance: ExampleERefBackReferralFinalDiagnosis
InstanceOf: ERefCondition
Usage: #example
Title: "Example Condition — Final Diagnosis at DRSTMH"
Description: "Final diagnosis at discharge from DRSTMH, coded with ICD-10 as printed on the EMR form and co-coded with SNOMED CT (BREF-18)."

* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#confirmed "Confirmed"
* category = $condition-category#encounter-diagnosis "Encounter Diagnosis"
* code.coding[0] = http://hl7.org/fhir/sid/icd-10#O14.1 "Severe pre-eclampsia"
* code.coding[+] = $sct#46764007 "Severe pre-eclampsia"
* code.text = "O14.1 Severe pre-eclampsia, delivered by emergency cesarean section at 32 weeks AOG"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* encounter.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
* recordedDate = "2026-06-24T09:30:00+08:00"


// --- OBSERVATION — BREF-16 Physical Examination Findings ----------------------
Instance: ExampleERefBackReferralPhysicalExam
InstanceOf: ERefObservation
Usage: #example
Title: "Example Observation — Discharge Physical Examination"
Description: "Physical examination findings at discharge from DRSTMH (BREF-16)."

* status = #final
* category = $observation-category#exam "Exam"
* code = $loinc#10210-3 "Physical findings of General status Narrative"
* performer.reference = "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* encounter.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
* effectiveDateTime = "2026-06-24T08:00:00+08:00"
* valueString = "Conscious, coherent, ambulatory. BP 130/85 mmHg, HR 84/min, RR 18/min, afebrile. No headache or visual disturbance. Uterus well contracted. Cesarean wound clean and dry. No edema."


// --- PROCEDURE — BREF-19 Action Taken / Management ---------------------------
Instance: ExampleERefBackReferralProcedure
InstanceOf: ERefProcedure
Usage: #example
Title: "Example Procedure — Management at DRSTMH"
Description: "Emergency cesarean section and peripartum management of severe pre-eclampsia at DRSTMH (BREF-19)."

* status = #completed
* code = $sct#274130007 "Emergency cesarean section"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* encounter.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
* performedDateTime = "2026-06-19T14:00:00+08:00"
// BREF-19: Action Taken / Management -> Procedure.note
* note.text = "Magnesium sulfate seizure prophylaxis for 24 hours, IV hydralazine for BP control, betamethasone for fetal lung maturity. Emergency cesarean section on 19 June 2026 at 32 weeks AOG; live preterm baby admitted to NICU. Postpartum BP controlled on oral methyldopa."


// --- DIAGNOSTIC REPORT — BREF-20 Test Performed, BREF-21 Result ---------------
Instance: ExampleERefBackReferralDiagnosticReport
InstanceOf: ERefDiagnosticReport
Usage: #example
Title: "Example Diagnostic Report — Pre-discharge CBC"
Description: "Complete blood count done before discharge at DRSTMH, with the formatted report attached (BREF-20, BREF-21)."

* status = #final
* code = $loinc#58410-2 "CBC panel - Blood by Automated count"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* encounter.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
// BREF-20: test and date performed
* effectiveDateTime = "2026-06-23T06:00:00+08:00"
* conclusion = "Hemoglobin 105 g/L, platelets 182 x10^9/L. Mild postpartum anemia; platelets normal."
// BREF-21: result as an attachment
* presentedForm.contentType = #application/pdf
* presentedForm.title = "CBC Results — DRSTMH, 23 June 2026"
* presentedForm.data = "JVBERi0xLjQKJSBFeGFtcGxlIENCQyByZXBvcnQK"


// --- MEDICATIONREQUEST — BREF-24/25 Discharge Medication ---------------------
Instance: ExampleERefDischargeMedicationMethyldopa
InstanceOf: ERefMedicationRequest
Usage: #example
Title: "Example Discharge Medication — Methyldopa"
Description: "Methyldopa prescribed on discharge from DRSTMH (BREF-24, BREF-25)."

* status = #active
* intent = #order
* medicationCodeableConcept.text = "Methyldopa 250 mg tablet, oral"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* encounter.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
* authoredOn = "2026-06-24T09:45:00+08:00"
* requester.reference = "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
* dosageInstruction.text = "250 mg by mouth every 8 hours"
* dosageInstruction.patientInstruction = "Take 1 tablet three times a day. Do not stop unless told by your doctor at the health center."


Instance: ExampleERefDischargeMedicationFerrousSulfate
InstanceOf: ERefMedicationRequest
Usage: #example
Title: "Example Discharge Medication — Ferrous Sulfate"
Description: "Ferrous sulfate prescribed on discharge from DRSTMH for postpartum anemia (BREF-24, BREF-25)."

* status = #active
* intent = #order
* medicationCodeableConcept.text = "Ferrous sulfate 325 mg tablet, oral"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* encounter.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
* authoredOn = "2026-06-24T09:45:00+08:00"
* requester.reference = "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
* dosageInstruction.text = "325 mg by mouth once a day"
* dosageInstruction.patientInstruction = "Take 1 tablet once a day after breakfast for 3 months."


// --- MEDICATIONSTATEMENT — BREF-26/27 Treatment Regimen started ---------------
Instance: ExampleERefTreatmentRegimenAntihypertensive
InstanceOf: ERefMedicationStatement
Usage: #example
Title: "Example Treatment Regimen — Postpartum Antihypertensive"
Description: "Antihypertensive regimen started at DRSTMH and continued after discharge (BREF-26, BREF-27)."

* status = #active
* medicationCodeableConcept.text = "Methyldopa 250 mg three times a day (postpartum antihypertensive regimen)"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* context.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
// BREF-27: date treatment started or resumed
* effectivePeriod.start = "2026-06-19"


// --- MEDICATIONSTATEMENT — BREF-28 Reason Treatment Not Given -----------------
Instance: ExampleERefTreatmentNotGivenCalcium
InstanceOf: ERefMedicationStatement
Usage: #example
Title: "Example Treatment Not Given — Calcium Carbonate"
Description: "Calcium carbonate from the referring facility's medication list was not given during the admission (BREF-28)."

* status = #not-taken
* statusReason.text = "Held while on magnesium sulfate and nothing by mouth before surgery. Resume at the health center if still indicated."
* medicationCodeableConcept.text = "Calcium carbonate 500 mg three times a day"
* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* context.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"


// --- SERVICE REQUEST — Back referral (BREF-04/05, 11, 14, 18, 22, 23, 29–31) --
Instance: ExampleERefBackReferralServiceRequest
InstanceOf: ERefBackReferralServiceRequest
Usage: #example
Title: "Example Back Referral — Ana Reyes DRSTMH to Kalibo Health Center"
Description: "Back referral from Dr. Rafael S. Tumbokon Memorial Hospital to Kalibo Health Center after Ana Reyes' discharge, based on the forward referral ExampleERefServiceRequest."
// AU eRequesting order identifiers: https://build.fhir.org/ig/hl7au/au-fhir-erequesting/general-guidance.html

* identifier.system = "https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/service-request"
* identifier.value = "REF-2026-000124"
// Proposed (pending team decision): placer type and issuing facility, per HL7 AU eRequesting (https://build.fhir.org/ig/hl7au/au-fhir-erequesting/general-guidance.html) and AU Base (https://build.fhir.org/ig/hl7au/au-fhir-base/StructureDefinition-au-localorderidentifier-definitions.html)
// * identifier.type = http://terminology.hl7.org/CodeSystem/v2-0203#PLAC
// * identifier.assigner.reference = "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
* status = #active
* intent = #order
* code = EReferralWorkflowCS#back-referral "Back referral"
* category = $sct#440655000 "Outpatient environment"
* category.text = "Outpatient"
* priority = #routine
* reasonCode = $sct#11429006 "Consultation"
  * text = "Postpartum follow-up of severe pre-eclampsia"

// D-009: link to the forward referral
* basedOn = Reference(ExampleERefServiceRequest)

* subject.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* encounter.reference = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"

// BREF-14, BREF-33: Date of back referral / recorded in registry
* authoredOn = "2026-06-24T10:30:00+08:00"

// BREF-04, BREF-05: back-referring attending physician
* requester.reference = "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"

// BREF-11, BREF-12: destination facility (Kalibo Health Center, with PAN)
* performer.reference = "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"

// BREF-18: final diagnosis
* reasonReference.reference = "urn:uuid:2ce01785-7686-473d-ac6a-13cd58bc6edd"

// Discharge summary content
* supportingInfo[0].reference = "urn:uuid:ada613d3-7cce-432d-9cc6-9c6519eb7b42"
* supportingInfo[+].reference = "urn:uuid:bd89856b-cdfe-401b-a0f9-e574bdeaa5c0"
* supportingInfo[+].reference = "urn:uuid:648f36aa-9cb2-4da3-80eb-5900116dde81"
* supportingInfo[+].reference = "urn:uuid:8b0d2b42-3821-4f75-9854-a2b10498bfa3"
* supportingInfo[+].reference = "urn:uuid:6cb96424-180d-47b3-9d18-e0a34ef2e762"
* supportingInfo[+].reference = "urn:uuid:932277b6-8fdd-49fa-aa4a-651490f5e1f0"
* supportingInfo[+].reference = "urn:uuid:27f134dc-11d3-48e3-bd83-56b751d8144e"
* supportingInfo[+].reference = "urn:uuid:a163b82d-ba20-440f-a316-ee51f19b84bc"

// BREF-22, BREF-29, BREF-30, BREF-31
* patientInstruction = "Recommendations: Monitor BP twice a week; refer back if BP is 160/110 mmHg or higher. Continue methyldopa and ferrous sulfate.\nHome instructions: Keep the wound clean and dry. Return right away for severe headache, blurred vision, seizures, or heavy bleeding.\nFollow-up visit date: 2026-07-01.\nFollow-up facility: Kalibo Health Center (NHFR 3056)."

// BREF-23: Remarks
* note.text = "Baby remains in the DRSTMH NICU. Mother counselled on family planning and breastfeeding."


// --- TASK — Back referral sent (BREF-14) ---------------------------------------
Instance: ExampleERefBackReferralTaskRequested
InstanceOf: ERefTask
Usage: #example
Title: "Example Back Referral Task — Requested"
Description: "Task tracking the back referral from DRSTMH to Kalibo Health Center in 'requested' status."

// Facility-issued identifier with assigner, per AU Base (https://build.fhir.org/ig/hl7au/au-fhir-base/StructureDefinition-au-localorderidentifier-definitions.html).
// PGN on Task.groupIdentifier: https://build.fhir.org/ig/hl7au/au-fhir-erequesting/Bundle-bundle-pathology-multitest-1.html
// Proposed: * groupIdentifier.type = http://terminology.hl7.org/CodeSystem/v2-0203#PGN
// Proposed: * groupIdentifier.system = "https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/task"
// Proposed: * groupIdentifier.value = "REF-2026-000124"
// Proposed: * groupIdentifier.assigner.reference = "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
* status = #requested
* intent = #order
* code = EReferralWorkflowCS#back-referral "Back referral"
* focus.reference = "urn:uuid:ee086ca2-8d1d-46aa-a594-3a232a706970"
* for.reference = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* requester.reference = "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
* owner.reference = "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"
* authoredOn = "2026-06-24T10:30:00+08:00"
* lastModified = "2026-06-24T10:30:00+08:00"


// --- PROVENANCE — back referral authorship (BREF-07 signature is In-Review) ---
Instance: ExampleERefBackReferralProvenance
InstanceOf: ERefProvenance
Usage: #example
Title: "Example Provenance — Back Referral Authorship"
Description: "Records who issued Ana Reyes' back referral and when. No signature is included because BREF-07 is still under TDG review."

* recorded = "2026-06-24T10:30:00+08:00"
* target.reference = "urn:uuid:ee086ca2-8d1d-46aa-a594-3a232a706970"
* activity = $v3-DataOperation#CREATE "create"
* agent[0].type = $provenance-participant-type#author "Author"
* agent[=].who.reference = "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
* agent[=].onBehalfOf.reference = "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"


// =============================================================================
// Standalone workflow updates (not in the transaction Bundle)
// =============================================================================

// --- TASK — BREF-34 Back referral received at the destination facility -------
Instance: ExampleERefBackReferralTaskReceived
InstanceOf: ERefTask
Usage: #example
Title: "Example Back Referral Task — Received at Kalibo Health Center"
Description: "Kalibo Health Center has received Ana Reyes' back referral. Task.lastModified records the date received (BREF-34)."

* status = #received
* intent = #order
* code = EReferralWorkflowCS#back-referral "Back referral"
* businessStatus = EReferralWorkflowCS#received "Received"
* focus = Reference(ExampleERefBackReferralServiceRequest)
* for = Reference(ExampleERefPatient)
* requester = Reference(ExampleERefPractitionerRoleAttending)
* owner = Reference(ExampleERefOrganizationKaliboHC)
* authoredOn = "2026-06-24T10:30:00+08:00"
// BREF-34: Date received by destination facility
* lastModified = "2026-06-25T09:15:00+08:00"


// --- TASK — Forward referral accepted ------------------------------------------
Instance: ExampleERefTaskAccepted
InstanceOf: ERefTask
Usage: #example
Title: "Example eReferral Task — Accepted"
Description: "Forward referral Task in 'accepted' status: DRSTMH can take the case."

* status = #accepted
* intent = #order
* businessStatus = EReferralWorkflowCS#accepted "Accepted"
* focus = Reference(ExampleERefServiceRequest)
* for = Reference(ExampleERefPatient)
* requester = Reference(ExampleERefPractitionerRoleSubmission)
* owner = Reference(ExampleERefPractitionerRoleReceiving)
* authoredOn = "2026-06-18T08:30:00+08:00"
* lastModified = "2026-06-18T09:50:00+08:00"


// --- TASK — Forward referral completed, closed by the back referral -----------
Instance: ExampleERefTaskCompleted
InstanceOf: ERefTask
Usage: #example
Title: "Example eReferral Task — Completed with Back Referral"
Description: "Forward referral Task closed by DRSTMH at discharge. Task.output points to the back referral ServiceRequest so the referring facility can follow the loop."

* status = #completed
* intent = #order
* businessStatus = EReferralWorkflowCS#accepted "Accepted"
* focus = Reference(ExampleERefServiceRequest)
* for = Reference(ExampleERefPatient)
* requester = Reference(ExampleERefPractitionerRoleSubmission)
* owner = Reference(ExampleERefPractitionerRoleReceiving)
* authoredOn = "2026-06-18T08:30:00+08:00"
* lastModified = "2026-06-24T10:30:00+08:00"
* executionPeriod.start = "2026-06-18T09:50:00+08:00"
* executionPeriod.end = "2026-06-24T10:30:00+08:00"
* output[0].type = EReferralWorkflowCS#back-referral "Back referral"
* output[=].valueReference = Reference(ExampleERefBackReferralServiceRequest)


// =============================================================================
// BACK REFERRAL BUNDLE: Receiving facility (DRSTMH → KHC)
//
// Same pattern as the initiating bundle:
// eReferral design choice (no external precedent): conditional create on ServiceRequest; semantics per PH Core client-server conformance https://build.fhir.org/ig/UPM-NTHC/ph-core/branches/0.2.1/en/client-server-conformance.html
//   PUT  + identifier → master/reference data (upsert)
//   POST             → clinical/business data; ServiceRequest uses conditional create
//
// The forward referral already exists on the server, so basedOn uses a
// literal reference (ServiceRequest/ExampleERefServiceRequest) rather than a
// urn:uuid. Conditional PUT identifiers follow PH Core 0.2.1 (see the submission
// Bundle notes). Entry order is for readability only.
// =============================================================================

Instance: ExampleERefBackReferralBundle
InstanceOf: Bundle
Usage: #example
Title: "Example Back Referral Bundle — DRSTMH → KHC"
Description: "Transaction bundle for Ana Reyes' back referral from Dr. Rafael S. Tumbokon Memorial Hospital to Kalibo Health Center. Master data uses conditional PUT; clinical data uses POST."
* type = #transaction
* timestamp = "2026-06-24T10:30:00+08:00"

// ---- Master data: conditional PUT -------------------------------------------
* entry[+].fullUrl = "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
* entry[=].resource = ExampleERefPatient
* entry[=].request.method = #PUT
* entry[=].request.url = "Patient?identifier=http://philsys.gov.ph/fhir/Identifier/philsys-id|7731-0812-4491-0326"

* entry[+].fullUrl = "urn:uuid:af76fd20-1a44-4ca5-a2c9-7f6fa37a9c2b"
* entry[=].resource = ExampleERefPractitionerAttending
* entry[=].request.method = #PUT
* entry[=].request.url = "Practitioner?identifier=https://www.prc.gov.ph|6123457"

* entry[+].fullUrl = "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"
* entry[=].resource = ExampleERefOrganizationKaliboHC
* entry[=].request.method = #PUT
* entry[=].request.url = "Organization?identifier=https://nhfr.doh.gov.ph/|3056"

* entry[+].fullUrl = "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
* entry[=].resource = ExampleERefOrganizationDRSTMH
* entry[=].request.method = #PUT
* entry[=].request.url = "Organization?identifier=https://nhfr.doh.gov.ph/|513"

* entry[+].fullUrl = "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
* entry[=].resource = ExampleERefPractitionerRoleAttending
* entry[=].request.method = #PUT
* entry[=].request.url = "PractitionerRole?identifier=https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role|513-6123457"
// Proposed: * entry[=].request.url = "PractitionerRole?identifier=https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/practitioner-role|ROLE-000103"

// ---- Clinical / business data: POST -----------------------------------------
* entry[+].fullUrl = "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
* entry[=].resource = ExampleERefBackReferralEncounter
* entry[=].request.method = #POST
* entry[=].request.url = "Encounter"

* entry[+].fullUrl = "urn:uuid:bd89856b-cdfe-401b-a0f9-e574bdeaa5c0"
* entry[=].resource = ExampleERefBackReferralInitialImpression
* entry[=].request.method = #POST
* entry[=].request.url = "Condition"

* entry[+].fullUrl = "urn:uuid:2ce01785-7686-473d-ac6a-13cd58bc6edd"
* entry[=].resource = ExampleERefBackReferralFinalDiagnosis
* entry[=].request.method = #POST
* entry[=].request.url = "Condition"

* entry[+].fullUrl = "urn:uuid:ada613d3-7cce-432d-9cc6-9c6519eb7b42"
* entry[=].resource = ExampleERefBackReferralPhysicalExam
* entry[=].request.method = #POST
* entry[=].request.url = "Observation"

* entry[+].fullUrl = "urn:uuid:648f36aa-9cb2-4da3-80eb-5900116dde81"
* entry[=].resource = ExampleERefBackReferralProcedure
* entry[=].request.method = #POST
* entry[=].request.url = "Procedure"

* entry[+].fullUrl = "urn:uuid:8b0d2b42-3821-4f75-9854-a2b10498bfa3"
* entry[=].resource = ExampleERefBackReferralDiagnosticReport
* entry[=].request.method = #POST
* entry[=].request.url = "DiagnosticReport"

* entry[+].fullUrl = "urn:uuid:6cb96424-180d-47b3-9d18-e0a34ef2e762"
* entry[=].resource = ExampleERefDischargeMedicationMethyldopa
* entry[=].request.method = #POST
* entry[=].request.url = "MedicationRequest"

* entry[+].fullUrl = "urn:uuid:932277b6-8fdd-49fa-aa4a-651490f5e1f0"
* entry[=].resource = ExampleERefDischargeMedicationFerrousSulfate
* entry[=].request.method = #POST
* entry[=].request.url = "MedicationRequest"

* entry[+].fullUrl = "urn:uuid:27f134dc-11d3-48e3-bd83-56b751d8144e"
* entry[=].resource = ExampleERefTreatmentRegimenAntihypertensive
* entry[=].request.method = #POST
* entry[=].request.url = "MedicationStatement"

* entry[+].fullUrl = "urn:uuid:a163b82d-ba20-440f-a316-ee51f19b84bc"
* entry[=].resource = ExampleERefTreatmentNotGivenCalcium
* entry[=].request.method = #POST
* entry[=].request.url = "MedicationStatement"

* entry[+].fullUrl = "urn:uuid:ee086ca2-8d1d-46aa-a594-3a232a706970"
* entry[=].resource = ExampleERefBackReferralServiceRequest
* entry[=].request.method = #POST
* entry[=].request.url = "ServiceRequest"
// eReferral design choice (no external precedent): conditional create per PH Core conformance (https://build.fhir.org/ig/UPM-NTHC/ph-core/branches/0.2.1/en/client-server-conformance.html).
// Matching facility-issued identifier follows AU eRequesting (https://build.fhir.org/ig/hl7au/au-fhir-erequesting/general-guidance.html) and AU Base (https://build.fhir.org/ig/hl7au/au-fhir-base/StructureDefinition-au-localorderidentifier-definitions.html).
* entry[=].request.ifNoneExist = "identifier=https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/service-request|REF-2026-000124"

* entry[+].fullUrl = "urn:uuid:87bedcd1-2528-43c5-aa14-fb82802574dd"
* entry[=].resource = ExampleERefBackReferralTaskRequested
* entry[=].request.method = #POST
* entry[=].request.url = "Task"
// Proposed: * entry[=].request.ifNoneExist = "group-identifier=https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/task|REF-2026-000124"

* entry[+].fullUrl = "urn:uuid:db836657-f2d5-4123-bb33-b42b563143f3"
* entry[=].resource = ExampleERefBackReferralProvenance
* entry[=].request.method = #POST
* entry[=].request.url = "Provenance"
