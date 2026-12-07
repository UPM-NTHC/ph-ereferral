# Example Referring Practitioner — Dr. Maria Villanueva - PH eReferral Implementation Guide v0.2.0

## Example Practitioner: Example Referring Practitioner — Dr. Maria Villanueva

Profile: [PH Core Practitioner](https://build.fhir.org/ig/UPM-NTHC/ph-core/StructureDefinition-ph-core-practitioner.html)

Maria Villanueva (official) (https://www.prc.gov.ph#5466863)

-------

| | |
| :--- | :--- |
| Qualification: | Physician* Identifier: `https://www.prc.gov.ph`/5466863
 |



## Resource Content

```json
{
  "resourceType" : "Practitioner",
  "id" : "ExampleERefPractitionerSubmission",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-practitioner"]
  },
  "identifier" : [{
    "system" : "https://www.prc.gov.ph",
    "value" : "5466863"
  }],
  "name" : [{
    "use" : "official",
    "family" : "Villanueva",
    "given" : ["Maria"],
    "prefix" : ["Dr."]
  }],
  "qualification" : [{
    "identifier" : [{
      "system" : "https://www.prc.gov.ph",
      "value" : "5466863"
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
