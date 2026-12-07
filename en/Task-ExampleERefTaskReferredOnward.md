# Example eReferral Task — Referred Onward - PH eReferral Implementation Guide v0.2.0

## Example Task: Example eReferral Task — Referred Onward

Profile: [PH eReferral Task](StructureDefinition-ereferral-task.md)

**status**: Rejected

**statusReason**: Capacity full

**businessStatus**: Referred onward

**intent**: order

**focus**: [ServiceRequest: identifier = https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/3056/service-request#REF-2026-000123; requisition = urn:oid:1.2.840.113619.21.1.2#REF-2026-001234; status = active; intent = order; category = Emergency; occurrence[x] = 2026-06-18 08:30:00+0800; authoredOn = 2026-06-18 08:30:00+0800; reasonCode = Severe pre-eclampsia requiring IV antihypertensive, seizure prophylaxis, and maternal-fetal monitoring; note = Ana Reyes, 38-year-old G2P1, 32 weeks AOG. BP 180/110 mmHg with severe headache, dizziness, and blurring of vision. Proteinuria 3+. Referred for urgent management of severe pre-eclampsia.](ServiceRequest-ExampleERefServiceRequest.md)

**for**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Patient-ExampleERefPatient.md)

**authoredOn**: 2026-06-18 08:30:00+0800

**lastModified**: 2026-06-18 12:45:00+0800

**requester**: [Maria Villanueva (official) (https://www.prc.gov.ph#5466863): Medical practitioner at Kalibo Health Center (https://nhfr.doh.gov.ph/#3056) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#3056-5466863)](PractitionerRole-ExampleERefPractitionerRoleSubmission.md)

**owner**: [Carlos Lim (official) (https://www.prc.gov.ph#7890123): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-7890123)](PractitionerRole-ExampleERefPractitionerRoleReceiving.md)



## Resource Content

```json
{
  "resourceType" : "Task",
  "id" : "ExampleERefTaskReferredOnward",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-task"]
  },
  "status" : "rejected",
  "statusReason" : {
    "coding" : [{
      "system" : "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow",
      "code" : "capacity-full",
      "display" : "Capacity full"
    }]
  },
  "businessStatus" : {
    "coding" : [{
      "system" : "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow",
      "code" : "referred-onward",
      "display" : "Referred onward"
    }]
  },
  "intent" : "order",
  "focus" : {
    "reference" : "ServiceRequest/ExampleERefServiceRequest"
  },
  "for" : {
    "reference" : "Patient/ExampleERefPatient"
  },
  "authoredOn" : "2026-06-18T08:30:00+08:00",
  "lastModified" : "2026-06-18T12:45:00+08:00",
  "requester" : {
    "reference" : "PractitionerRole/ExampleERefPractitionerRoleSubmission"
  },
  "owner" : {
    "reference" : "PractitionerRole/ExampleERefPractitionerRoleReceiving"
  }
}

```
