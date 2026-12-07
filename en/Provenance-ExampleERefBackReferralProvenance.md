# Example Provenance — Back Referral Authorship - PH eReferral Implementation Guide v0.2.0

## Example Provenance: Example Provenance — Back Referral Authorship

Profile: [PH eReferral Provenance](StructureDefinition-ereferral-provenance.md)

Provenance for [ServiceRequest Back referral](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-ee086ca2-8d1d-46aa-a594-3a232a706970)

Summary

| | |
| :--- | :--- |
| Recorded | 2026-06-24 10:30:00+0800 |
| Activity | create |

**Agents**

* **Type**: Author
  * **who**: [Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b)
  * **On Behalf Of**: [Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-8c97c63e-4dbf-45d5-894e-f671e385a126)



## Resource Content

```json
{
  "resourceType" : "Provenance",
  "id" : "ExampleERefBackReferralProvenance",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-provenance"]
  },
  "target" : [{
    "reference" : "urn:uuid:ee086ca2-8d1d-46aa-a594-3a232a706970"
  }],
  "recorded" : "2026-06-24T10:30:00+08:00",
  "activity" : {
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-DataOperation",
      "code" : "CREATE",
      "display" : "create"
    }]
  },
  "agent" : [{
    "type" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
        "code" : "author",
        "display" : "Author"
      }]
    },
    "who" : {
      "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
    },
    "onBehalfOf" : {
      "reference" : "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
    }
  }]
}

```
