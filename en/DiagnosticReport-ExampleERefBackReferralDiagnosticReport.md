# Example Diagnostic Report — Pre-discharge CBC - PH eReferral Implementation Guide v0.2.0

## Example DiagnosticReport: Example Diagnostic Report — Pre-discharge CBC

Profile: [PH eReferral DiagnosticReport](StructureDefinition-ereferral-diagnostic-report.md)

### CBC panel - Blood by Automated count 

| | |
| :--- | :--- |
| Subject | Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3) |
| Relevant Time | 2026-06-23 06:00:00+0800 |
| Presented Form | application/pdf: JVBERi0xLjQKJSBFeGFtcGxlIENCQyBy... |

**Report Details**

Hemoglobin 105 g/L, platelets 182 x10^9/L. Mild postpartum anemia; platelets normal.



## Resource Content

```json
{
  "resourceType" : "DiagnosticReport",
  "id" : "ExampleERefBackReferralDiagnosticReport",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-diagnostic-report"]
  },
  "status" : "final",
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "58410-2",
      "display" : "CBC panel - Blood by Automated count"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "encounter" : {
    "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
  },
  "effectiveDateTime" : "2026-06-23T06:00:00+08:00",
  "conclusion" : "Hemoglobin 105 g/L, platelets 182 x10^9/L. Mild postpartum anemia; platelets normal.",
  "presentedForm" : [{
    "contentType" : "application/pdf",
    "data" : "JVBERi0xLjQKJSBFeGFtcGxlIENCQyByZXBvcnQK",
    "title" : "CBC Results — DRSTMH, 23 June 2026"
  }]
}

```
