# Example Procedure — Management at DRSTMH - PH eReferral Implementation Guide v0.2.0

## Example Procedure: Example Procedure — Management at DRSTMH

Profile: [PH eReferral Procedure](StructureDefinition-ereferral-procedure.md)

**status**: Completed

**code**: Emergency cesarean section

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**encounter**: [Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --> 2026-06-24 10:00:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a)

**performed**: 2026-06-19 14:00:00+0800

**note**: 

> 

Magnesium sulfate seizure prophylaxis for 24 hours, IV hydralazine for BP control, betamethasone for fetal lung maturity. Emergency cesarean section on 19 June 2026 at 32 weeks AOG; live preterm baby admitted to NICU. Postpartum BP controlled on oral methyldopa.




## Resource Content

```json
{
  "resourceType" : "Procedure",
  "id" : "ExampleERefBackReferralProcedure",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-procedure"]
  },
  "status" : "completed",
  "code" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "274130007",
      "display" : "Emergency cesarean section"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "encounter" : {
    "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
  },
  "performedDateTime" : "2026-06-19T14:00:00+08:00",
  "note" : [{
    "text" : "Magnesium sulfate seizure prophylaxis for 24 hours, IV hydralazine for BP control, betamethasone for fetal lung maturity. Emergency cesarean section on 19 June 2026 at 32 weeks AOG; live preterm baby admitted to NICU. Postpartum BP controlled on oral methyldopa."
  }]
}

```
