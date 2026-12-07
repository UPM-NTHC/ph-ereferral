# Example eReferral Encounter — Ana Reyes PCF Visit - PH eReferral Implementation Guide v0.2.0

## Example Encounter: Example eReferral Encounter — Ana Reyes PCF Visit

Profile: [PH eReferral Encounter](StructureDefinition-ereferral-encounter.md)

**status**: Finished

**class**: [ActCode: AMB](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-AMB) (ambulatory)

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

### Participants

| | | |
| :--- | :--- | :--- |
| - | **Type** | **Individual** |
| * | attender | [Maria Villanueva (official) (https://www.prc.gov.ph#5466863): Medical practitioner at Kalibo Health Center (https://nhfr.doh.gov.ph/#3056) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#3056-5466863)](Bundle-ExampleERefSubmissionBundle.md#urn-uuid-06924c91-7363-40ab-932b-6f64d0a102b9) |

**period**: 2026-06-18 08:00:00+0800 --> 2026-06-18 08:30:00+0800

**serviceProvider**: [Kalibo Health Center (https://nhfr.doh.gov.ph/#3056)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-a038f451-6557-4b01-b05c-aa4ff967545b)



## Resource Content

```json
{
  "resourceType" : "Encounter",
  "id" : "ExampleERefSubmissionEncounter",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-encounter"]
  },
  "status" : "finished",
  "class" : {
    "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
    "code" : "AMB",
    "display" : "ambulatory"
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "participant" : [{
    "type" : [{
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ParticipationType",
        "code" : "ATND",
        "display" : "attender"
      }]
    }],
    "individual" : {
      "reference" : "urn:uuid:06924c91-7363-40ab-932b-6f64d0a102b9"
    }
  }],
  "period" : {
    "start" : "2026-06-18T08:00:00+08:00",
    "end" : "2026-06-18T08:30:00+08:00"
  },
  "serviceProvider" : {
    "reference" : "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"
  }
}

```
