# Example Condition — Final Diagnosis at DRSTMH - PH eReferral Implementation Guide v0.2.0

## Example Condition: Example Condition — Final Diagnosis at DRSTMH

Profile: [PH eReferral Condition](StructureDefinition-ereferral-condition.md)

**clinicalStatus**: Active

**verificationStatus**: Confirmed

**category**: Encounter Diagnosis

**code**: O14.1 Severe pre-eclampsia, delivered by emergency cesarean section at 32 weeks AOG

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**encounter**: [Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --> 2026-06-24 10:00:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a)

**recordedDate**: 2026-06-24 09:30:00+0800



## Resource Content

```json
{
  "resourceType" : "Condition",
  "id" : "ExampleERefBackReferralFinalDiagnosis",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-condition"]
  },
  "clinicalStatus" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
      "code" : "active"
    }]
  },
  "verificationStatus" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
      "code" : "confirmed",
      "display" : "Confirmed"
    }]
  },
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
      "code" : "encounter-diagnosis",
      "display" : "Encounter Diagnosis"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://hl7.org/fhir/sid/icd-10",
      "code" : "O14.1",
      "display" : "Severe pre-eclampsia"
    },
    {
      "system" : "http://snomed.info/sct",
      "code" : "46764007",
      "display" : "Severe pre-eclampsia"
    }],
    "text" : "O14.1 Severe pre-eclampsia, delivered by emergency cesarean section at 32 weeks AOG"
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "encounter" : {
    "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
  },
  "recordedDate" : "2026-06-24T09:30:00+08:00"
}

```
