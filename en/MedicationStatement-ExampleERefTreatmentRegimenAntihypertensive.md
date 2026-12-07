# Example Treatment Regimen — Postpartum Antihypertensive - PH eReferral Implementation Guide v0.2.0

## Example MedicationStatement: Example Treatment Regimen — Postpartum Antihypertensive

Profile: [PH eReferral MedicationStatement](StructureDefinition-ereferral-medication-statement.md)

**status**: Active

**medication**: Methyldopa 250 mg three times a day (postpartum antihypertensive regimen)

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**context**: [Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --> 2026-06-24 10:00:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a)

**effective**: 2026-06-19 --> (ongoing)



## Resource Content

```json
{
  "resourceType" : "MedicationStatement",
  "id" : "ExampleERefTreatmentRegimenAntihypertensive",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-medication-statement"]
  },
  "status" : "active",
  "medicationCodeableConcept" : {
    "text" : "Methyldopa 250 mg three times a day (postpartum antihypertensive regimen)"
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "context" : {
    "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
  },
  "effectivePeriod" : {
    "start" : "2026-06-19"
  }
}

```
