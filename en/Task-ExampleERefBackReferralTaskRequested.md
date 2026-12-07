# Example Back Referral Task — Requested - PH eReferral Implementation Guide v0.2.0

## Example Task: Example Back Referral Task — Requested

Profile: [PH eReferral Task](StructureDefinition-ereferral-task.md)

**status**: Requested

**intent**: order

**code**: Back referral

**focus**: [ServiceRequest Back referral](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-ee086ca2-8d1d-46aa-a594-3a232a706970)

**for**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**authoredOn**: 2026-06-24 10:30:00+0800

**lastModified**: 2026-06-24 10:30:00+0800

**requester**: [Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b)

**owner**: [Kalibo Health Center (https://nhfr.doh.gov.ph/#3056)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-a038f451-6557-4b01-b05c-aa4ff967545b)



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "ExampleERefBackReferralTaskRequested",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-task"]
  },
  "status" : "requested",
  "intent" : "order",
  "code" : {
    "coding" : [{
      "system" : "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow",
      "code" : "back-referral",
      "display" : "Back referral"
    }]
  },
  "focus" : {
    "reference" : "urn:uuid:ee086ca2-8d1d-46aa-a594-3a232a706970"
  },
  "for" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "authoredOn" : "2026-06-24T10:30:00+08:00",
  "lastModified" : "2026-06-24T10:30:00+08:00",
  "requester" : {
    "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
  },
  "owner" : {
    "reference" : "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"
  }
}

```
