# Example Treatment Not Given — Calcium Carbonate - PH eReferral Implementation Guide v0.2.0

## Example MedicationStatement: Example Treatment Not Given — Calcium Carbonate

Profile: [PH eReferral MedicationStatement](StructureDefinition-ereferral-medication-statement.md)

**status**: Not Taken

**statusReason**: Held while on magnesium sulfate and nothing by mouth before surgery. Resume at the health center if still indicated.

**medication**: Calcium carbonate 500 mg three times a day

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**context**: [Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --> 2026-06-24 10:00:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a)



## Resource Content

```json
{
  "resourceType" : "MedicationStatement",
  "id" : "ExampleERefTreatmentNotGivenCalcium",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-medication-statement"]
  },
  "status" : "not-taken",
  "statusReason" : [{
    "text" : "Held while on magnesium sulfate and nothing by mouth before surgery. Resume at the health center if still indicated."
  }],
  "medicationCodeableConcept" : {
    "text" : "Calcium carbonate 500 mg three times a day"
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "context" : {
    "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
  }
}

```
