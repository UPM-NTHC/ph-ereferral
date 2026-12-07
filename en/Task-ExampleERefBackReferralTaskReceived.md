# Example Back Referral Task — Received at Kalibo Health Center - PH eReferral Implementation Guide v0.2.0

## Example Task: Example Back Referral Task — Received at Kalibo Health Center

Profile: [PH eReferral Task](StructureDefinition-ereferral-task.md)

**status**: Received

**businessStatus**: Received

**intent**: order

**code**: Back referral

**focus**: [ServiceRequest Back referral](ServiceRequest-ExampleERefBackReferralServiceRequest.md)

**for**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Patient-ExampleERefPatient.md)

**authoredOn**: 2026-06-24 10:30:00+0800

**lastModified**: 2026-06-25 09:15:00+0800

**requester**: [Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)](PractitionerRole-ExampleERefPractitionerRoleAttending.md)

**owner**: [Kalibo Health Center (https://nhfr.doh.gov.ph/#3056)](Organization-ExampleERefOrganizationKaliboHC.md)



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "ExampleERefBackReferralTaskReceived",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-task"]
  },
  "status" : "received",
  "businessStatus" : {
    "coding" : [{
      "system" : "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow",
      "code" : "received",
      "display" : "Received"
    }]
  },
  "intent" : "order",
  "code" : {
    "coding" : [{
      "system" : "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow",
      "code" : "back-referral",
      "display" : "Back referral"
    }]
  },
  "focus" : {
    "reference" : "ServiceRequest/ExampleERefBackReferralServiceRequest"
  },
  "for" : {
    "reference" : "Patient/ExampleERefPatient"
  },
  "authoredOn" : "2026-06-24T10:30:00+08:00",
  "lastModified" : "2026-06-25T09:15:00+08:00",
  "requester" : {
    "reference" : "PractitionerRole/ExampleERefPractitionerRoleAttending"
  },
  "owner" : {
    "reference" : "Organization/ExampleERefOrganizationKaliboHC"
  }
}

```
