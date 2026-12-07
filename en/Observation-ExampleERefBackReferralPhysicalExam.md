# Example Observation — Discharge Physical Examination - PH eReferral Implementation Guide v0.2.0

## Example Observation: Example Observation — Discharge Physical Examination

Profile: [PH eReferral Observation](StructureDefinition-ereferral-observation.md)

**status**: Final

**category**: Exam

**code**: Physical findings of General status Narrative

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**encounter**: [Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --> 2026-06-24 10:00:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a)

**effective**: 2026-06-24 08:00:00+0800

**performer**: [Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b)

**value**: Conscious, coherent, ambulatory. BP 130/85 mmHg, HR 84/min, RR 18/min, afebrile. No headache or visual disturbance. Uterus well contracted. Cesarean wound clean and dry. No edema.



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "ExampleERefBackReferralPhysicalExam",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-observation"]
  },
  "status" : "final",
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
      "code" : "exam",
      "display" : "Exam"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "10210-3",
      "display" : "Physical findings of General status Narrative"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "encounter" : {
    "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
  },
  "effectiveDateTime" : "2026-06-24T08:00:00+08:00",
  "performer" : [{
    "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
  }],
  "valueString" : "Conscious, coherent, ambulatory. BP 130/85 mmHg, HR 84/min, RR 18/min, afebrile. No headache or visual disturbance. Uterus well contracted. Cesarean wound clean and dry. No edema."
}

```
