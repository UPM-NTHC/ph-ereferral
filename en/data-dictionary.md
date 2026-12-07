# Data Dictionary - PH eReferral Implementation Guide v0.2.0

## Data Dictionary

### PH eReferral Data Dictionary

This page provides the authoritative data dictionary for the Philippine eReferral Implementation Guide. It maps all Technical Development Group (TDG) forward referral data elements (REF) and the Clinical Design Group (CDG) back referral data elements (BREF) to their corresponding FHIR resources, elements, and value sets.

#### Data Dictionary

The table below shows the complete data dictionary mapping all TDG data elements to their corresponding FHIR resources and elements.

| | | | | | | | |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| Create Referral | REF-1 | Name of Referring Practitioner | Printed name of professional | 01 Sending Practitioner (requestor) | Yes | Practitioner.name | ServiceRequest.requester├─ PractitionerRole.practitioner // Initiating├─ Practitioner.name |
| Create Referral | REF-2 | Practitioner Role | Practitioner Role | 01 Sending Practitioner (requestor) | Yes | PractitionerRole.code | ServiceRequest.requester├─ PractitionerRole // Initiating├─ PractitionerRole.code |
| Create Referral | REF-3 | Date & Time of Signature | When signed | 01 Sending Practitioner (requestor) | No | Provenance.recorded // Initiating | Provenance.target├─ ServiceRequest |
| Create Referral | REF-4 | Professional Signature | Signature of the professional | 01 Sending Practitioner (requestor) | No | Provenance.signature // Initiating | Provenance.target├─ ServiceRequest |
| Create Referral | REF-5 | Initiating Facility Name | Referring facility official name.Imp: For pregnancy it is Brrangay Name | 02 Sending Facility (requestor) | Yes | Organization.name | ServiceRequest.requester├─ PractitionerRole.organization // Initiating├─ Organization.name // Initiating |
| Create Referral | REF-6 | Initiating Facility NHFR Code | DOH National Health Facility Registry code | 02 Sending Facility (requestor) | Yes | Organization.identifier(NHFR).value | ServiceRequest.requester├─ PractitionerRole.organization // Initiating├─ Organization.identifier(NHFR) // Initiating |
| Create Referral | REF-7 | Initiating Facility Address | Facility address | 02 Sending Facility (requestor) | No | Organization.address | ServiceRequest.requester├─ PractitionerRole.organization // Initiating├─ Organization.address // Initiating |
| Create Referral | REF-8 | Initiating Facility Contact Number | Facility phone number | 02 Sending Facility (requestor) | No | Organization.telecom | ServiceRequest.requester├─ PractitionerRole.organization // Initiating├─ Organization.telecom // Initiating |
| Create Referral | REF-9 | Care Navigator | Name of receiving staff/navigator | 03 Recieving Practitioner | No | Practitioner.name | Task.owner├─ PractitionerRole.practitioner // Receiving├─ Practitioner.name // Receiving |
| Create Referral | REF-10 | Receiving Facility Name | Intended receiving facility | 04 Receiving Facility | Yes | Organization.name | ServiceRequest.performer├─ PractitionerRole.organization // Receiving├─ Organization.name // ReceivingTask.owner├─ PractitionerRole.organization // Receiving├─ Organization.name // Receiving |
| Create Referral | REF-11 | Receiving Facility NHFR Code | DOH facility code of receiver | 04 Receiving Facility | Yes | Organization.identifier(NHFR).value | ServiceRequest.performer├─ PractitionerRole.organization // Receiving├─ Organization.identifier(NHFR) // ReceivingTask.owner├─ PractitionerRole.organization // Receiving├─ Organization.identifier(NHFR) // Receiving |
| Create Referral | REF-12 | Health Care Provider Network (HCPN) Name | Name of the Health Care Provider Network for Referrals. Referrals can only be be within Network | 05 Referral Request | No | Organization.identifier(HCPN).value├─ Slice by .url (new - cannonical) | ServiceRequest.performer├─ PractitionerRole.organization // Receiving├─ Organization.identifier(HCPN) // ReceivingTask.owner├─ PractitionerRole.organization // Receiving├─ Organization.identifier(HCPN) // Receiving |
| Create Referral | REF-13 | Date of Referral | Date the referral was created | 05 Referral Request | Yes | ServiceRequest.authoredOn |   |
| Create Referral | REF-14 | Referral Category | Urgency and setting indicated by the referrer (emergency vs outpatient/routine). | 05 Referral Request | Yes | ServiceRequest.category =$referral-category#emergency$referral-category#outpatient |   |
| Create Referral | REF-16 | Reason for Referral (service type) | Classification of the requested service | 05 Referral Request | Yes | ServiceRequest.reasonCode.code =$sct#11429006 "Consultation"$sct#165197003 "Diagnostics"$sct#71388002 "Procedure"$sct#3457005 "Others" |   |
| Create Referral | REF-15 | Time Called | This is the date and time when the sending facility called the receiving facility regarding initial inquiry of the referral | 05 Referral Request | No | Task.authoredOn | Task.focus├─ ServiceRequest |
| Referral Triage | REF-17 | Action Point: Received | Receiving facility confirms receipt | 05 Referral Request | No | Task.status =$task-status#received "Action Point Received" | Task.focus├─ ServiceRequest |
| Referral Triage | REF-18 | Action Point: Referred (Forwarded) | Case redirected to another facility | 05 Referral Request | No | Task.status =$task-status#rejected "Action Point Forwarded" | Task.focus├─ ServiceRequest |
| Presenting Patient | REF-21 | Patient Full Name | Patient legal name | 06 Patient Demographics | Yes | Patient.name |   |
| Presenting Patient | REF-22 | Sex (Administrative Gender) | Administrative gender of patient | 06 Patient Demographics | Yes | Patient.gender |   |
| Presenting Patient | REF-23 | Birth Date | Patient date of birth | 06 Patient Demographics | Yes | Patient.birthDate |   |
| Presenting Patient | REF-24 | Age (computed) | Derived age at referral | 06 Patient Demographics | No | Patient.birthDate |   |
| Presenting Patient | REF-25 | Identity Number (PhilSys) | PhilSys National ID number | 06 Patient Demographics | No | Patient.identifier(PHCorePhilSysID) |   |
| Presenting Patient | REF-26 | PhilHealth ID | PhilHealth membership number | 06 Patient Demographics | No | Patient.identifier(PHCorePhilHealthID) |   |
| Presenting Patient | REF-27 | Patient Address | Current residence address | 06 Patient Demographics | Yes | Patient.address |   |
| Presenting Patient | REF-28 | Contact Number | Patient phone | 06 Patient Demographics | No | Patient.telecom |   |
| Presenting Patient | REF-29 | Accompanied By / Next of Kin | Companion/guardian details | 06 Patient Demographics | No | Patient.contact├─ Patient.contact.name├─ Patient.contact.telecom |   |
| Presenting Patient | REF-30 | Patient Disability Registration | PWD registration status/ID | 06 Patient Demographics | No | Patient.extension[pwdDisability] |   |
| Assess Patient Condition | REF-31 | Chief Complaint | Presenting complaint | 07 Clinical Information | No | Condition // Chief Complaint├─ Condition.code.text├─ Condition.category = problem-list-item | Condition.encounter // Initiating├─ Encounter // InitiatingCondition.subject├─ Patient |
| Attach Clinical Summary | REF-32 | Clinical History | Pertinent history | 07 Clinical Information | No | Condition (see above)├─ Condition.note | Condition.encounter // Initiating├─ Encounter // InitiatingCondition.subject├─ Patient |
| Attach Clinical Summary | REF-33 | Vital Signs – Blood Pressure | Blood Pressure | 07 Clinical Information | No | Observation├─ Observation.code = SNOMED CT 75367002 (Blood pressure)├─ Observation.value[x]├─ Observation.category = vital-signs├─ Observation.component[0] Systolic = SNOMED CT 271649006 (Systolic blood pressure)├─ Observation.component[1] Diastolic = SNOMED CT 271650006 (Diastolic blood pressure) | Observation.encounter // Initiating├─ Encounter // InitiatingObservation.subject├─ Patient |
| Attach Clinical Summary | REF-34 | Vital Signs – Heart Rate | Pulse rate | 07 Clinical Information | No | Observation├─ Observation.code = SNOMED CT 78564009 (Heart rate measured at systemic artery)├─ Observation.value[x]├─ Observation.category = vital-signs | Observation.encounter // Initiating├─ Encounter // InitiatingObservation.subject├─ Patient |
| Attach Clinical Summary | REF-35 | Vital Signs – Respiratory Rate | Resp rate | 07 Clinical Information | No | Observation├─ Observation.code = SNOMED CT 86290005 (Respiratory rate)├─ Observation.value[x]├─ Observation.category = vital-signs | Observation.encounter // Initiating├─ Encounter // InitiatingObservation.subject├─ Patient |
| Attach Clinical Summary | REF-36 | Vital Signs – Oxygen Saturation | SpO2 | 07 Clinical Information | No | Observation├─ Observation.code = SNOMED CT 103228002 (Hemoglobin saturation with oxygen)├─ Observation.value[x]├─ Observation.category = vital-signs | Observation.encounter // Initiating├─ Encounter // InitiatingObservation.subject├─ Patient |
| Attach Clinical Summary | REF-37 | Vital Signs – Temperature | Body temperature | 07 Clinical Information | No | Observation├─ Observation.code = SNOMED CT 386725007 (Body temperature)├─ Observation.value[x]├─ Observation.category = vital-signs | Observation.encounter // Initiating├─ Encounter // InitiatingObservation.subject├─ Patient |
| Attach Clinical Summary | REF-38 | Vital Signs – Weight | Weight (kg) | 07 Clinical Information | No | Observation├─ Observation.code = SNOMED CT 27113001 (Body weight)├─ Observation.value[x]├─ Observation.category = vital-signs | Observation.encounter // Initiating├─ Encounter // InitiatingObservation.subject├─ Patient |
| Attach Clinical Summary | REF-39 | Treatment Given | Stabilization procedures/meds | 07 Clinical Information | No | Procedure.note | Procedure.encounter // Initiating├─ Encounter // InitiatingProcedure.subject├─ Patient |
| Attach Clinical Summary | REF-40 | Laboratory Results (attachments) | Labs supporting the referral | 07 Clinical Information | No | DiagnositicReport.presentedForm(Attachment.data) | DiagnosticReport.encounter // Initiating├─ Encounter // InitiatingDiagnosticReport.subject├─ Patient |
| Assess Patient | REF-41 | Working Impression (clinical reason) | Provisional diagnosis/assessment motivating referral | 07 Clinical Information | Yes | Condition // Working Impression├─ Condition.code.text├─ Condition.category = encounter-diagnosis | Condition.encounter // Initiating├─ Encounter // InitiatingCondition.subject├─ PatientServiceRequest.reasonReference├─ Condition // Working Impression |
| Decide to discharge patient | BREF-01 | Date of Admission | Date the patient was admitted at the receiving facility | 08 Discharge Information | Yes | Encounter.period.start | ServiceRequest.encounter Reference(ERefBackReferralEncounter) |
| Decide to discharge patient | BREF-02 | Date of Discharge | Date the patient was discharged from the receiving facility | 08 Discharge Information | Yes | Encounter.period.end | ServiceRequest.encounter Reference(ERefBackReferralEncounter) |
| Fill out back referral form | BREF-04 | Name of Back-Referring Practitioner Attending Physician | Printed name of the professional completing the back referral | 03 Recieving Practitioner | Yes | Practitioner.name | ServiceRequest.requester Reference(PractitionerRole.practitioner -> Practitioner)Encounter.participant.individual (type = ATND) |
| Fill out back referral form | BREF-05 | Back-Referring Attending Physician Practitioner Role | Designation of the professional completing the back referral | 03 Recieving Practitioner | Yes | PractitionerRole.code | ServiceRequest.requester Reference(PractitionerRole) |
| Fill out back referral form | BREF-07 | Professional Signature | Signature of the professional on the back referral | 03 Recieving Practitioner | No | Provenance.signature (in TDG review; not populated in examples) | Provenance.target Reference(ServiceRequest) |
| Fill out back referral form | BREF-08 | Receiving Facility Address | Address of the facility returning the patient | 04 Receiving Facility | No | Organization.address | Encounter.serviceProvider Reference(Organization)PractitionerRole.organization |
| Fill out back referral form | BREF-10 | Receiving Facility PhilHealth Accreditation Number (PAN) | PhilHealth Accreditation Number of the facility returning the patient | 04 Receiving Facility | No | Organization.identifier:PAN | Encounter.serviceProvider Reference(Organization) |
| Fill out back referral form | BREF-11 | Back Referral Destination Facility | Facility the patient is returned to | 02 Sending Facility (requestor) | Yes | ServiceRequest.performer | ServiceRequest.performer Reference(Organization)Task.owner |
| Fill out back referral form | BREF-12 | Destination Facility PhilHealth Accreditation Number (PAN) | PhilHealth Accreditation Number of the destination facility | 02 Sending Facility (requestor) | No | Organization.identifier:PAN | ServiceRequest.performer Reference(Organization) |
| Fill out back referral form | BREF-14 | Date of Back Referral | Date the back referral was issued | 09 Back Referral Record | Yes | ServiceRequest.authoredOn | ServiceRequest (ERefBackReferralServiceRequest) |
| Fill out back referral form | BREF-15 | Civil Status | Civil status of the patient | 06 Patient Demographics | No | Patient.maritalStatus | ServiceRequest.subject Reference(ERefPatient) |
| Fill out back referral form | BREF-16 | Physical Examination Findings | Findings of the physical examination | 07 Clinical Information | No | Observation.valueString (code LOINC 10210-3) | ServiceRequest.supportingInfo Reference(ERefObservation) |
| Fill out back referral form | BREF-17 | Initial Impression | Impression recorded before the final diagnosis | 07 Clinical Information | No | Condition.code (verificationStatus = provisional, category = encounter-diagnosis) | ServiceRequest.supportingInfo Reference(ERefCondition) |
| Fill out back referral form | BREF-18 | Final Diagnosis | Final diagnosis at the receiving facility | 07 Clinical Information | Yes | Condition.code (verificationStatus = confirmed, category = encounter-diagnosis) | ServiceRequest.reasonReference Reference(ERefCondition) |
| Fill out back referral form | BREF-19 | Action Taken / Management | Management provided at the receiving facility | 07 Clinical Information | Yes | Procedure.note | ServiceRequest.supportingInfo Reference(ERefProcedure) |
| Fill out back referral form | BREF-20 | Diagnostic / Laboratory Test Performed | Test performed at the receiving facility, and the date performed | 07 Clinical Information | No | DiagnosticReport.codeDiagnosticReport.effectiveDateTime | ServiceRequest.supportingInfo Reference(ERefDiagnosticReport) |
| Fill out back referral form | BREF-21 | Diagnostic / Laboratory Test Result | Result of the test performed | 07 Clinical Information | No | DiagnosticReport.presentedForm | ServiceRequest.supportingInfo Reference(ERefDiagnosticReport) |
| Fill out back referral form | BREF-22 | Recommendations for Further Care | Recommendations for the continuing care of the patient | 07 Clinical Information | Yes | ServiceRequest.patientInstruction | ServiceRequest (ERefBackReferralServiceRequest) |
| Fill out back referral form | BREF-23 | Remarks | Remarks of the back-referring facility | 07 Clinical Information | No | ServiceRequest.note | ServiceRequest (ERefBackReferralServiceRequest) |
| Fill out back referral form | BREF-24 | Discharge Medication - Medicine | Medicine prescribed on discharge | 10 Medication | No | MedicationRequest.medication[x] | ServiceRequest.supportingInfo Reference(ERefMedicationRequest) |
| Fill out back referral form | BREF-25 | Discharge Medication - Instruction | Dosing instruction for the medicine | 10 Medication | No | MedicationRequest.dosageInstruction.patientInstruction | ServiceRequest.supportingInfo Reference(ERefMedicationRequest) |
| Fill out back referral form | BREF-26 | Treatment Regimen | Regimen the patient was started or resumed on | 10 Medication | No | MedicationStatement.medication[x]MedicationStatement.identifierMedicationStatement.status | ServiceRequest.supportingInfo Reference(ERefMedicationStatement) |
| Fill out back referral form | BREF-27 | Date Treatment Started / Resumed | Date the patient was registered or resumed on treatment | 10 Medication | No | MedicationStatement.effectivePeriod.start | ServiceRequest.supportingInfo Reference(ERefMedicationStatement) |
| Fill out back referral form | BREF-28 | Reason Treatment Not Given | Reason the patient was not treated | 10 Medication | No | MedicationStatement.statusReason (status = not-taken) | ServiceRequest.supportingInfo Reference(ERefMedicationStatement) |
| Instruct patient about follow-up | BREF-29 | Home Instruction | Instructions for care at home after discharge | 11 Follow-up and Patient Instruction | Yes | ServiceRequest.patientInstruction | ServiceRequest (ERefBackReferralServiceRequest) |
| Instruct patient about follow-up | BREF-30 | Follow-up Visit Date | When the follow-up check-up is due | 11 Follow-up and Patient Instruction | Yes | ServiceRequest.patientInstruction | ServiceRequest (ERefBackReferralServiceRequest) |
| Instruct patient about follow-up | BREF-31 | Follow-up Facility | Facility where the follow-up check-up will take place | 11 Follow-up and Patient Instruction | Yes | ServiceRequest.patientInstruction | ServiceRequest (ERefBackReferralServiceRequest) |
| Record back referral in the registry | BREF-33 | Date and Time Recorded in Registry | When the back referral was logged at the receiving facility | 09 Back Referral Record | No | ServiceRequest.authoredOn | ServiceRequest (ERefBackReferralServiceRequest) |
| Receive back referral form | BREF-34 | Date Received by Destination Facility | Date the destination facility received the back referral | 09 Back Referral Record | Yes | Task.lastModified (Task.status = received) | Task.focus Reference(ERefBackReferralServiceRequest) |

> **Note:** The source CSV can also be downloaded for offline use or integration with other tools. See the [Download](#download) section below.

-------

#### Download

The source CSV (TDG FHIR Mapping.csv) is available in the [repository root](https://github.com/ph-ereferral-organization/ph-ereferral/blob/main/TDG%20FHIR%20Mapping.csv).

-------

#### Data Dictionary Structure

The data dictionary covers all profiles defined in the PH eReferral IG and includes the following columns:

| | |
| :--- | :--- |
| **Workflow Task** | Referral workflow phase (e.g. Create Referral, Presenting Patient, Referral Triage) |
| **Element ID** | Technical Development Group identifier (e.g. REF-1, REF-9, REF-21) |
| **Data Element** | Human-readable name of the data element |
| **Description/Definition** | Clinical or business definition |
| **Clinical Information Group** | Category grouping for the element (e.g. Sending Practitioner, Receiving Facility) |
| **Is Required** | Whether the element is required, conditional, or optional (Yes/No) |
| **FHIR Element** | The FHIR resource element path carrying this data |
| **Linked By** | How the element is reached from the bundle root (reference chain) |

-------

#### Profile Coverage

The data dictionary covers the following eReferral profiles:

| | | |
| :--- | :--- | :--- |
| [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.md) | REF-1 to REF-21, REF-41 | ServiceRequest |
| [PH eReferral Back Referral ServiceRequest](StructureDefinition-ereferral-back-referral-service-request.md) | BREF-04, BREF-05, BREF-11, BREF-14, BREF-18, BREF-22, BREF-23, BREF-29 to BREF-31, BREF-33 | ServiceRequest |
| [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.md) | BREF-01, BREF-02, BREF-04, BREF-08, BREF-10 | Encounter |
| [PH eReferral MedicationRequest](StructureDefinition-ereferral-medication-request.md) | BREF-24, BREF-25 | MedicationRequest |
| [PH eReferral MedicationStatement](StructureDefinition-ereferral-medication-statement.md) | BREF-26 to BREF-28 | MedicationStatement |
| [PH eReferral Patient](StructureDefinition-ereferral-patient.md) | REF-21 to REF-30, BREF-15 | Patient |
| [PH eReferral Task](StructureDefinition-ereferral-task.md) | REF-9, REF-15, REF-17, REF-18, BREF-34 | Task |
| [PH eReferral Provenance](StructureDefinition-ereferral-provenance.md) | REF-3, REF-4 | Provenance |
| [PH eReferral Encounter](StructureDefinition-ereferral-encounter.md) | (linking resource) | Encounter |
| [ERefObservation](StructureDefinition-ereferral-observation.md) | REF-33 to REF-38, BREF-16 | Observation |
| PHCorePractitioner (from fhir.ph.core) | REF-1, REF-9 | Practitioner |
| [ERefPractitionerRole](StructureDefinition-ereferral-practitioner-role.md) | REF-1, REF-2, REF-5 to REF-11 | PractitionerRole |
| PHCoreOrganization (from fhir.ph.core) | REF-5 to REF-8, REF-10 to REF-12, BREF-08, BREF-10, BREF-12 | Organization |
| [ERefProcedure](StructureDefinition-ereferral-procedure.md) | REF-39, BREF-19 | Procedure |
| [PH eReferral Condition](StructureDefinition-ereferral-condition.md) | REF-31, REF-32, REF-41, BREF-17, BREF-18 | Condition |
| [PH eReferral DiagnosticReport](StructureDefinition-ereferral-diagnostic-report.md) | REF-40, BREF-20, BREF-21 | DiagnosticReport |

-------

#### How to Use the Data Dictionary

##### For Implementers

* Use the **Element ID** column to trace requirements back to the original TDG specification
* Check the **Is Required** column to identify which elements your system must implement
* Review the **FHIR Element** column to see exactly which FHIR element path carries each data element

##### For IG Authors

* The CSV file at the repo root serves as the single source of truth for TDG-to-FHIR mappings
* Run `python input/generate_data_dictionary_table.py` to regenerate the table from the CSV
* Updates to the CSV should be reflected in the FSH profile definitions

##### For Connectathon Testers

* Reference the data dictionary when validating that test fixtures include all required elements
* Use the **Linked By** column to verify that reference chains in the bundle resolve correctly

-------

#### Maintenance

The data dictionary is maintained by the PH eReferral IG authoring team. Updates are driven by:

* TDG Technical Working Group on Digital Health decisions
* PH Core profile updates
* Connectathon feedback and implementation experience
* National health data standards revisions

For questions or corrections please open an issue in the [PH eReferral repository](https://github.com/ph-ereferral-organization/ph-ereferral/issues).

-------

#### See Also

* [PH eReferral ServiceRequest Profile](StructureDefinition-ereferral-service-request.md)
* [ERefPatient Profile](StructureDefinition-ereferral-patient.md)
* [PH eReferral Task Profile](StructureDefinition-ereferral-task.md)
* [Sample Case: Ana Reyes eReferral](sample-case-ana-reyes.md)
* [Scope and Release Notes](v01-scope.md)
* [Sample Case: Ana Reyes Back Referral](sample-case-ana-reyes-back-referral.md)

