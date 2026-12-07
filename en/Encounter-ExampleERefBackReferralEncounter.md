# Example Back Referral Encounter — Ana Reyes DRSTMH Admission - PH eReferral Implementation Guide v0.2.0

## Example Encounter: Example Back Referral Encounter — Ana Reyes DRSTMH Admission

Profile: [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.md)

**status**: Finished

**class**: [ActCode: IMP](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-IMP) (inpatient encounter)

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**basedOn**: [ServiceRequest: identifier = https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/3056/service-request#REF-2026-000123; requisition = urn:oid:1.2.840.113619.21.1.2#REF-2026-001234; status = active; intent = order; category = Emergency; occurrence[x] = 2026-06-18 08:30:00+0800; authoredOn = 2026-06-18 08:30:00+0800; reasonCode = Severe pre-eclampsia requiring IV antihypertensive, seizure prophylaxis, and maternal-fetal monitoring; note = Ana Reyes, 38-year-old G2P1, 32 weeks AOG. BP 180/110 mmHg with severe headache, dizziness, and blurring of vision. Proteinuria 3+. Referred for urgent management of severe pre-eclampsia.](ServiceRequest-ExampleERefServiceRequest.md)

### Participants

| | | |
| :--- | :--- | :--- |
| - | **Type** | **Individual** |
| * | attender | [Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b) |

**period**: 2026-06-18 11:00:00+0800 --> 2026-06-24 10:00:00+0800

**serviceProvider**: [Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-8c97c63e-4dbf-45d5-894e-f671e385a126)



## Resource Content

```json
{
  "resourceType" : "Encounter",
  "id" : "ExampleERefBackReferralEncounter",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-back-referral-encounter"]
  },
  "status" : "finished",
  "class" : {
    "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
    "code" : "IMP",
    "display" : "inpatient encounter"
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "basedOn" : [{
    "reference" : "ServiceRequest/ExampleERefServiceRequest"
  }],
  "participant" : [{
    "type" : [{
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ParticipationType",
        "code" : "ATND",
        "display" : "attender"
      }]
    }],
    "individual" : {
      "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
    }
  }],
  "period" : {
    "start" : "2026-06-18T11:00:00+08:00",
    "end" : "2026-06-24T10:00:00+08:00"
  },
  "serviceProvider" : {
    "reference" : "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
  }
}

```
