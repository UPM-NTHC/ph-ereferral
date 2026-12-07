# Example Receiving Practitioner — Dr. Carlos Lim - PH eReferral Implementation Guide v0.2.0

## Example Practitioner: Example Receiving Practitioner — Dr. Carlos Lim

Profile: [PH Core Practitioner](https://build.fhir.org/ig/UPM-NTHC/ph-core/StructureDefinition-ph-core-practitioner.html)

Carlos Lim (official) (https://www.prc.gov.ph#7890123)

-------

| | |
| :--- | :--- |
| Qualification: | Physician* Identifier: `https://www.prc.gov.ph`/7890123
 |



## Resource Content

```json
{
  "resourceType" : "Practitioner",
  "id" : "ExampleERefPractitionerReceiving",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-practitioner"]
  },
  "identifier" : [{
    "system" : "https://www.prc.gov.ph",
    "value" : "7890123"
  }],
  "name" : [{
    "use" : "official",
    "family" : "Lim",
    "given" : ["Carlos"],
    "prefix" : ["Dr."]
  }],
  "qualification" : [{
    "identifier" : [{
      "system" : "https://www.prc.gov.ph",
      "value" : "7890123"
    }],
    "code" : {
      "coding" : [{
        "system" : "https://fhir.doh.gov.ph/phcore/CodeSystem/prc",
        "code" : "2200",
        "display" : "Physician"
      }]
    }
  }]
}

```
