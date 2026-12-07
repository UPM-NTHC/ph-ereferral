# Example Diagnostic Report — Urinalysis - PH eReferral Implementation Guide v0.2.0

## Example DiagnosticReport: Example Diagnostic Report — Urinalysis

Profile: [PH eReferral DiagnosticReport](StructureDefinition-ereferral-diagnostic-report.md)

### Urinalysis complete panel - Urine 

| | |
| :--- | :--- |
| Subject | Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3) |
| Relevant Time | 2026-06-18 08:10:00+0800 |
| Presented Form | application/pdf: JVBERi0xLjQKJSBFeGFtcGxlIHVyaW5h... |

**Report Details**

Proteinuria 3+. Findings consistent with severe pre-eclampsia.



## Resource Content

```json
{
  "resourceType" : "DiagnosticReport",
  "id" : "ExampleERefDiagnosticReport",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-diagnostic-report"]
  },
  "status" : "final",
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "24356-8",
      "display" : "Urinalysis complete panel - Urine"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "encounter" : {
    "reference" : "urn:uuid:a86d5b74-f8b5-42c2-b27a-5faff8d84cce"
  },
  "effectiveDateTime" : "2026-06-18T08:10:00+08:00",
  "conclusion" : "Proteinuria 3+. Findings consistent with severe pre-eclampsia.",
  "presentedForm" : [{
    "contentType" : "application/pdf",
    "data" : "JVBERi0xLjQKJSBFeGFtcGxlIHVyaW5hbHlzaXMgcmVwb3J0Cg==",
    "title" : "Urinalysis Results — Kalibo Health Center"
  }]
}

```
