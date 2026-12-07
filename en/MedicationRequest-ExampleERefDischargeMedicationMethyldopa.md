# Example Discharge Medication — Methyldopa - PH eReferral Implementation Guide v0.2.0

## Example MedicationRequest: Example Discharge Medication — Methyldopa

Profile: [PH eReferral MedicationRequest](StructureDefinition-ereferral-medication-request.md)

**status**: Active

**intent**: Order

**medication**: Methyldopa 250 mg tablet, oral

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**encounter**: [Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --> 2026-06-24 10:00:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a)

**authoredOn**: 2026-06-24 09:45:00+0800

**requester**: [Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b)

### DosageInstructions

| | | |
| :--- | :--- | :--- |
| - | **Text** | **PatientInstruction** |
| * | 250 mg by mouth every 8 hours | Take 1 tablet three times a day. Do not stop unless told by your doctor at the health center. |



## Resource Content

```json
{
  "resourceType" : "MedicationRequest",
  "id" : "ExampleERefDischargeMedicationMethyldopa",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-medication-request"]
  },
  "status" : "active",
  "intent" : "order",
  "medicationCodeableConcept" : {
    "text" : "Methyldopa 250 mg tablet, oral"
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "encounter" : {
    "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
  },
  "authoredOn" : "2026-06-24T09:45:00+08:00",
  "requester" : {
    "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
  },
  "dosageInstruction" : [{
    "text" : "250 mg by mouth every 8 hours",
    "patientInstruction" : "Take 1 tablet three times a day. Do not stop unless told by your doctor at the health center."
  }]
}

```
