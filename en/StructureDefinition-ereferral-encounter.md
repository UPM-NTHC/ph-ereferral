# PH eReferral Encounter - PH eReferral Implementation Guide v0.2.0

## Resource Profile: PH eReferral Encounter 

**Usages:**

* Derived from this Profile: [PH eReferral Back Referral Encounter](StructureDefinition-ereferral-back-referral-encounter.md)
* Refer to this Profile: [PH eReferral Condition](StructureDefinition-ereferral-condition.md), [PH eReferral DiagnosticReport](StructureDefinition-ereferral-diagnostic-report.md), [PH eReferral MedicationAdministration](StructureDefinition-ereferral-medication-administration.md), [PH eReferral MedicationRequest](StructureDefinition-ereferral-medication-request.md)... Show 4 more, [PH eReferral MedicationStatement](StructureDefinition-ereferral-medication-statement.md), [PH eReferral Observation](StructureDefinition-ereferral-observation.md), [PH eReferral Procedure](StructureDefinition-ereferral-procedure.md) and [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.md)
* Examples for this Profile: [Encounter/ExampleERefSubmissionEncounter](Encounter-ExampleERefSubmissionEncounter.md)

You can also check for [usages in the FHIR IG Statistics](https://packages2.fhir.org/xig/resource/fhir.ph.ereferral|current/StructureDefinition/StructureDefinition-ereferral-encounter.json)

### Formal Views of Profile Content

 [Description Differentials, Snapshots, and other representations](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#structure-definitions). 

 

Other representations of profile: [CSV](../StructureDefinition-ereferral-encounter.csv), [Excel](../StructureDefinition-ereferral-encounter.xlsx), [Schematron](../StructureDefinition-ereferral-encounter.sch) 



## Resource Content

```json
{
  "resourceType" : "StructureDefinition",
  "id" : "ereferral-encounter",
  "url" : "https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-encounter",
  "version" : "0.2.0",
  "name" : "ERefEncounter",
  "title" : "PH eReferral Encounter",
  "status" : "draft",
  "date" : "2026-12-07T08:44:39+00:00",
  "publisher" : "SILab CoP IG Accelerator (eReferral)",
  "contact" : [{
    "name" : "SILab CoP IG Accelerator (eReferral)",
    "telecom" : [{
      "system" : "url",
      "value" : "https://github.com/UP-Manila-SILab"
    }]
  }],
  "description" : "Encounter profile for the Philippine eReferral system. Extends PHCoreEncounter to capture the clinical encounter context associated with a referral, including encounter status, classification, participants, and clinical information relevant to the referral workflow.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "PH",
      "display" : "Philippines"
    }]
  }],
  "fhirVersion" : "4.0.1",
  "mapping" : [{
    "identity" : "workflow",
    "uri" : "http://hl7.org/fhir/workflow",
    "name" : "Workflow Pattern"
  },
  {
    "identity" : "rim",
    "uri" : "http://hl7.org/v3",
    "name" : "RIM Mapping"
  },
  {
    "identity" : "w5",
    "uri" : "http://hl7.org/fhir/fivews",
    "name" : "FiveWs Pattern Mapping"
  },
  {
    "identity" : "v2",
    "uri" : "http://hl7.org/v2",
    "name" : "HL7 v2 Mapping"
  }],
  "kind" : "resource",
  "abstract" : false,
  "type" : "Encounter",
  "baseDefinition" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-encounter",
  "derivation" : "constraint",
  "differential" : {
    "element" : [{
      "id" : "Encounter",
      "path" : "Encounter"
    },
    {
      "id" : "Encounter.subject",
      "path" : "Encounter.subject",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-patient"]
      }]
    },
    {
      "id" : "Encounter.basedOn",
      "path" : "Encounter.basedOn",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-service-request"]
      }]
    },
    {
      "id" : "Encounter.reasonReference",
      "path" : "Encounter.reasonReference",
      "type" : [{
        "code" : "Reference",
        "targetProfile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-condition",
        "https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-observation",
        "https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-procedure"]
      }]
    }]
  }
}

```
