# Example Receiving Facility — Dr. Rafael S. Tumbokon Memorial Hospital - PH eReferral Implementation Guide v0.2.0

## Example Organization: Example Receiving Facility — Dr. Rafael S. Tumbokon Memorial Hospital

Profile: [PH Core Organization](https://build.fhir.org/ig/UPM-NTHC/ph-core/StructureDefinition-ph-core-organization.html)

Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513)

-------

| | |
| :--- | :--- |
| Other Ids: | * `https://fhir.doh.gov.ph/phcore/Identifier/hcpn-code`/Aklan HCPN
* `http://nhdr.gov.ph/fhir/Identifier/philhealthaccreditationnumber`/H06000513
 |
| Contact Detail | * ph: (043) 756-3124(Work)
* National Highway 5600 PH (work)
 |



## Resource Content

```json
{
  "resourceType" : "Organization",
  "id" : "ExampleERefOrganizationDRSTMH",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-organization"]
  },
  "identifier" : [{
    "system" : "https://nhfr.doh.gov.ph/",
    "value" : "513"
  },
  {
    "system" : "https://fhir.doh.gov.ph/phcore/Identifier/hcpn-code",
    "value" : "Aklan HCPN"
  },
  {
    "system" : "http://nhdr.gov.ph/fhir/Identifier/philhealthaccreditationnumber",
    "value" : "H06000513"
  }],
  "name" : "Dr. Rafael S. Tumbokon Memorial Hospital",
  "telecom" : [{
    "system" : "phone",
    "value" : "(043) 756-3124",
    "use" : "work"
  }],
  "address" : [{
    "extension" : [{
      "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/region",
      "valueCoding" : {
        "system" : "https://psa.gov.ph/classification/psgc",
        "code" : "0600000000",
        "display" : "Region VI (Western Visayas)"
      }
    },
    {
      "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/province",
      "valueCoding" : {
        "system" : "https://psa.gov.ph/classification/psgc",
        "code" : "0600400000",
        "display" : "Aklan"
      }
    },
    {
      "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/city-municipality",
      "valueCoding" : {
        "system" : "https://psa.gov.ph/classification/psgc",
        "code" : "0600407000",
        "display" : "Kalibo"
      }
    },
    {
      "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/barangay",
      "valueCoding" : {
        "system" : "https://psa.gov.ph/classification/psgc",
        "code" : "0600407013",
        "display" : "Poblacion"
      }
    }],
    "use" : "work",
    "line" : ["National Highway"],
    "postalCode" : "5600",
    "country" : "PH"
  }]
}

```
