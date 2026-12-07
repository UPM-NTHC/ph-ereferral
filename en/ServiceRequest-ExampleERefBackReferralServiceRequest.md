# Example Back Referral — Ana Reyes DRSTMH to Kalibo Health Center - PH eReferral Implementation Guide v0.2.0

## Example ServiceRequest: Example Back Referral — Ana Reyes DRSTMH to Kalibo Health Center

Profile: [PH eReferral Back Referral ServiceRequest](StructureDefinition-ereferral-back-referral-service-request.md)

**identifier**: `https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/service-request`/REF-2026-000124

**basedOn**: [ServiceRequest: identifier = https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/3056/service-request#REF-2026-000123; requisition = urn:oid:1.2.840.113619.21.1.2#REF-2026-001234; status = active; intent = order; category = Emergency; occurrence[x] = 2026-06-18 08:30:00+0800; authoredOn = 2026-06-18 08:30:00+0800; reasonCode = Severe pre-eclampsia requiring IV antihypertensive, seizure prophylaxis, and maternal-fetal monitoring; note = Ana Reyes, 38-year-old G2P1, 32 weeks AOG. BP 180/110 mmHg with severe headache, dizziness, and blurring of vision. Proteinuria 3+. Referred for urgent management of severe pre-eclampsia.](ServiceRequest-ExampleERefServiceRequest.md)

**status**: Active

**intent**: Order

**category**: Outpatient

**priority**: Routine

**code**: Back referral

**subject**: [Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542)

**encounter**: [Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --> 2026-06-24 10:00:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a)

**authoredOn**: 2026-06-24 10:30:00+0800

**requester**: [Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b)

**performer**: [Kalibo Health Center (https://nhfr.doh.gov.ph/#3056)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-a038f451-6557-4b01-b05c-aa4ff967545b)

**reasonCode**: Postpartum follow-up of severe pre-eclampsia

**reasonReference**: [Condition O14.1 Severe pre-eclampsia, delivered by emergency cesarean section at 32 weeks AOG](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-2ce01785-7686-473d-ac6a-13cd58bc6edd)

**supportingInfo**: 

* [Observation Physical findings of General status Narrative](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-ada613d3-7cce-432d-9cc6-9c6519eb7b42)
* [Condition Severe pre-eclampsia, 32 weeks AOG, G2P1](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-bd89856b-cdfe-401b-a0f9-e574bdeaa5c0)
* [Procedure Emergency cesarean section](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-648f36aa-9cb2-4da3-80eb-5900116dde81)
* [Diagnostic Report for 'CBC panel - Blood by Automated count' for '->Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)'](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-8b0d2b42-3821-4f75-9854-a2b10498bfa3)
* [MedicationRequest: status = active; intent = order; medication[x] = Methyldopa 250 mg tablet, oral; authoredOn = 2026-06-24 09:45:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-6cb96424-180d-47b3-9d18-e0a34ef2e762)
* [MedicationRequest: status = active; intent = order; medication[x] = Ferrous sulfate 325 mg tablet, oral; authoredOn = 2026-06-24 09:45:00+0800](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-932277b6-8fdd-49fa-aa4a-651490f5e1f0)
* [MedicationStatement: status = active; medication[x] = Methyldopa 250 mg three times a day (postpartum antihypertensive regimen); effective[x] = 2026-06-19 --> (ongoing)](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-27f134dc-11d3-48e3-bd83-56b751d8144e)
* [MedicationStatement: status = not-taken; statusReason = Held while on magnesium sulfate and nothing by mouth before surgery. Resume at the health center if still indicated.; medication[x] = Calcium carbonate 500 mg three times a day](Bundle-ExampleERefBackReferralBundle.md#urn-uuid-a163b82d-ba20-440f-a316-ee51f19b84bc)

**note**: 

> 

Baby remains in the DRSTMH NICU. Mother counselled on family planning and breastfeeding.


**patientInstruction**: Recommendations: Monitor BP twice a week; refer back if BP is 160/110 mmHg or higher. Continue methyldopa and ferrous sulfate. Home instructions: Keep the wound clean and dry. Return right away for severe headache, blurred vision, seizures, or heavy bleeding. Follow-up visit date: 2026-07-01. Follow-up facility: Kalibo Health Center (NHFR 3056).



## Resource Content

```json
{
  "resourceType" : "ServiceRequest",
  "id" : "ExampleERefBackReferralServiceRequest",
  "meta" : {
    "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-back-referral-service-request"]
  },
  "identifier" : [{
    "system" : "https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/service-request",
    "value" : "REF-2026-000124"
  }],
  "basedOn" : [{
    "reference" : "ServiceRequest/ExampleERefServiceRequest"
  }],
  "status" : "active",
  "intent" : "order",
  "category" : [{
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "440655000",
      "display" : "Outpatient environment"
    }],
    "text" : "Outpatient"
  }],
  "priority" : "routine",
  "code" : {
    "coding" : [{
      "system" : "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow",
      "code" : "back-referral",
      "display" : "Back referral"
    }]
  },
  "subject" : {
    "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
  },
  "encounter" : {
    "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
  },
  "authoredOn" : "2026-06-24T10:30:00+08:00",
  "requester" : {
    "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
  },
  "performer" : [{
    "reference" : "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"
  }],
  "reasonCode" : [{
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "11429006",
      "display" : "Consultation"
    }],
    "text" : "Postpartum follow-up of severe pre-eclampsia"
  }],
  "reasonReference" : [{
    "reference" : "urn:uuid:2ce01785-7686-473d-ac6a-13cd58bc6edd"
  }],
  "supportingInfo" : [{
    "reference" : "urn:uuid:ada613d3-7cce-432d-9cc6-9c6519eb7b42"
  },
  {
    "reference" : "urn:uuid:bd89856b-cdfe-401b-a0f9-e574bdeaa5c0"
  },
  {
    "reference" : "urn:uuid:648f36aa-9cb2-4da3-80eb-5900116dde81"
  },
  {
    "reference" : "urn:uuid:8b0d2b42-3821-4f75-9854-a2b10498bfa3"
  },
  {
    "reference" : "urn:uuid:6cb96424-180d-47b3-9d18-e0a34ef2e762"
  },
  {
    "reference" : "urn:uuid:932277b6-8fdd-49fa-aa4a-651490f5e1f0"
  },
  {
    "reference" : "urn:uuid:27f134dc-11d3-48e3-bd83-56b751d8144e"
  },
  {
    "reference" : "urn:uuid:a163b82d-ba20-440f-a316-ee51f19b84bc"
  }],
  "note" : [{
    "text" : "Baby remains in the DRSTMH NICU. Mother counselled on family planning and breastfeeding."
  }],
  "patientInstruction" : "Recommendations: Monitor BP twice a week; refer back if BP is 160/110 mmHg or higher. Continue methyldopa and ferrous sulfate.\nHome instructions: Keep the wound clean and dry. Return right away for severe headache, blurred vision, seizures, or heavy bleeding.\nFollow-up visit date: 2026-07-01.\nFollow-up facility: Kalibo Health Center (NHFR 3056)."
}

```
