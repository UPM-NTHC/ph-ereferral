# Example Attending Physician — Dr. Teresa Santos - PH eReferral Implementation Guide v0.2.0

## Example Practitioner: Example Attending Physician — Dr. Teresa Santos

Profile: [PH Core Practitioner](https://build.fhir.org/ig/UPM-NTHC/ph-core/StructureDefinition-ph-core-practitioner.html)

Teresa Santos (official) (https://www.prc.gov.ph#6123457)

-------

| | |
| :--- | :--- |
| Qualification: | Physician* Identifier: `https://www.prc.gov.ph`/6123457
 |



## Resource Content

```json
{
  "resourceType" : "Practitioner",
  "id" : "ExampleERefPractitionerAttending",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-practitioner"]
  },
  "identifier" : [{
    "system" : "https://www.prc.gov.ph",
    "value" : "6123457"
  }],
  "name" : [{
    "use" : "official",
    "family" : "Santos",
    "given" : ["Teresa"],
    "prefix" : ["Dr."]
  }],
  "qualification" : [{
    "identifier" : [{
      "system" : "https://www.prc.gov.ph",
      "value" : "6123457"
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
