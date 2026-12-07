# Example PractitionerRole — Dr. Teresa Santos at DRSTMH - PH eReferral Implementation Guide v0.2.0

## Example PractitionerRole: Example PractitionerRole — Dr. Teresa Santos at DRSTMH

Profile: [PH eReferral PractitionerRole](StructureDefinition-ereferral-practitioner-role.md)

Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)

-------

| | |
| :--- | :--- |
| Practitioner: | [Teresa Santos (official) (https://www.prc.gov.ph#6123457)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-af76fd20-1a44-4ca5-a2c9-7f6fa37a9c2b) |
| Organization: | [Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-8c97c63e-4dbf-45d5-894e-f671e385a126) |
| Role: | Medical practitioner |



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "ExampleERefPractitionerRoleAttending",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-practitioner-role"]
  },
  "identifier" : [{
    "system" : "https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role",
    "value" : "513-6123457"
  }],
  "practitioner" : {
    "reference" : "urn:uuid:af76fd20-1a44-4ca5-a2c9-7f6fa37a9c2b"
  },
  "organization" : {
    "reference" : "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
  },
  "code" : [{
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "158965000",
      "display" : "Medical practitioner"
    }]
  }]
}

```
