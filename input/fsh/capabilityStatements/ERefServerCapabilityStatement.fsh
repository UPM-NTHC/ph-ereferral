// =============================================================================
// DRAFT FOR TEAM REVIEW: PH eReferral server requirements (#147, #156)
//
// Every entry is taken from an interaction, query or example already in this IG.
// Expectation rule used here (no SHALL: the source pages are informative and call
// their searches "example searches"):
//   SHOULD  used by an example transaction Bundle (either one), needed by the
//           minimum by-hand test, or the page tells implementers to use it
//   MAY     shown only as an example search, optional, or "where supported"
//
// Left out on purpose because the IG has not decided them: authentication (#192),
// subscriptions (#193), If-Match and version policy (#186), conditional create on
// Task (#184), ServiceRequest update (#187). ServiceRequest:supporting-info (#191)
// is left out because FHIR R4 defines no such search parameter.
// =============================================================================

Instance: ERefServerCapabilityStatement
InstanceOf: CapabilityStatement
Usage: #definition
Title: "PH eReferral Server CapabilityStatement"
Description: "Draft requirements for a FHIR server that stores and exchanges PH eReferral v0.2 forward and back referrals. Drawn from the interactions, queries and transaction Bundles documented in this guide, for team review."
* id = "ereferral-server-capability-statement"
* url = "https://fhir.doh.gov.ph/pheref/CapabilityStatement/ereferral-server-capability-statement"
* name = "ERefServerCapabilityStatement"
* title = "PH eReferral Server CapabilityStatement"
* status = #draft
* date = "2026-12-25"
* description = "Draft requirements for a FHIR server that stores and exchanges PH eReferral v0.2 forward and back referrals. Drawn from the interactions, queries and transaction Bundles documented in this guide, for team review."
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #json
* insert CapExpectation(format[=], SHOULD)
* patchFormat[+] = #application/json-patch+json
* insert CapExpectation(patchFormat[=], MAY)

* rest[0].mode = #server
* rest[0].documentation = "The server is the referral management system, FHIR server or exchange layer used by the referring, receiving and destination facilities. This draft sets no SHALL requirements. Authentication and authorization, subscriptions, concurrent updates (`If-Match`) and duplicate prevention for Task are undecided in this guide and are not stated as requirements here."

* rest[0].interaction[+].code = #transaction
* insert CapExpectation(rest[0].interaction[=], SHOULD)
* rest[0].interaction[=].documentation = "The forward and back referrals are each sent as one transaction Bundle, where all entries succeed or fail together. The Bundles use `urn:uuid:` references between entries, conditional update (`PUT [type]?identifier=`) for master data and conditional create (`ifNoneExist`) for ServiceRequest. The Task update example also uses conditional references (`[type]?identifier=`), each of which must match exactly one resource."

// -----------------------------------------------------------------------------
// Referral and workflow
// -----------------------------------------------------------------------------
* insert CapResource(ServiceRequest, SHOULD, [["The forward referral and the back referral. The back referral points to the forward referral with `basedOn`. No update interaction is listed because the end-of-referral status is undecided."]])
* insert CapSupportedProfile(ERefServiceRequest, SHOULD)
* insert CapSupportedProfile(ERefBackReferralServiceRequest, SHOULD)
* insert CapInteraction(create, SHOULD, [["In the example Bundles this is a conditional create on `identifier`."]])
* insert CapInteraction(read, SHOULD, [["Read a referral by the id from the transaction response."]])
* insert CapInteraction(search-type, SHOULD, [["Find a referral or its back referral."]])
* insert CapConditionalCreate(SHOULD)
* insert CapRevInclude(Task:focus, MAY)
* insert CapRevInclude(ServiceRequest:based-on, MAY)
* insert CapRevInclude(Encounter:based-on, MAY)
* insert CapSearchParam(identifier, token, clinical-identifier, SHOULD, [["Used by the conditional create, and by senders to check for an existing referral before resending."]])
* insert CapSearchParam(based-on, reference, ServiceRequest-based-on, SHOULD, [["Find the back referral for a forward referral: `based-on=ServiceRequest/{id}`. The guide also shows the chained form `based-on:ServiceRequest.identifier`."]])
* insert CapSearchParam(subject, reference, ServiceRequest-subject, MAY, [["Referrals for one patient."]])
* insert CapSearchParam(status, token, ServiceRequest-status, MAY, [["Example search: `status=active&intent=order`."]])
* insert CapSearchParam(intent, token, ServiceRequest-intent, MAY, [["Example search: `status=active&intent=order`."]])
* insert CapSearchParam(authored, date, ServiceRequest-authored, MAY, [["Referrals by date, for example `authored=ge2026-06-18`."]])
* insert CapSearchParam(performer, reference, ServiceRequest-performer, MAY, [["Example search: `performer=Organization/{id}&status=active`. The forward referral example uses a PractitionerRole as performer, so this search does not return it."]])

* insert CapResource(Task, SHOULD, [["Tracks the state of a forward or back referral. Conditional create is not listed: how to prevent duplicate Tasks on resend is undecided."]])
* insert CapSupportedProfile(ERefTask, SHOULD)
* insert CapInteraction(create, SHOULD, [["Created with `status = requested` and `focus` on the ServiceRequest."]])
* insert CapInteraction(read, SHOULD, [["Read the current Task before updating it."]])
* insert CapInteraction(update, SHOULD, [["Records each state change by Task id. PUT is the baseline for the connectathon. No version-aware update rule is defined yet."]])
* insert CapInteraction(patch, MAY, [["Optional alternative to PUT, using JSON Patch."]])
* insert CapInteraction(search-type, SHOULD, [["Find the Task for a referral, or poll for work and changes."]])
* insert CapInteraction(history-instance, MAY, [["Status history of one Task."]])
* insert CapSearchParam(focus, reference, Task-focus, SHOULD, [["Find the Task for a referral: `focus:ServiceRequest.identifier={system}|{value}` (chained) or `focus=ServiceRequest/{id}`."]])
* insert CapSearchParam(owner, reference, Task-owner, MAY, [["Tasks assigned to a receiving role or facility. The guide shows `owner=[type]/{id}` and `owner:identifier={system}|{value}`; the second form matches only when `Task.owner.identifier` is populated."]])
* insert CapSearchParam(status, token, Task-status, MAY, [["For example `status=requested` for new referrals."]])
* insert CapSearchParam(code, token, Task-code, MAY, [["Select back referral Tasks with the `back-referral` code."]])
* insert CapSearchParam(_lastUpdated, date, Resource-lastUpdated, MAY, [["Tasks changed since the last check: `_lastUpdated=gt{instant}`."]])

// -----------------------------------------------------------------------------
// Master data: conditional update by identifier
// -----------------------------------------------------------------------------
* insert CapResource(Patient, SHOULD, [["The referred patient. The example Bundles match on the PhilSys ID."]])
* insert CapSupportedProfile(ERefPatient, SHOULD)
* insert CapInteraction(update, SHOULD, [["In the example Bundles this is a conditional update on `identifier`."]])
* insert CapInteraction(create, MAY, [["Direct create is shown as an example, only when the exchange agreement allows it."]])
* insert CapInteraction(read, SHOULD, [["Read the patient of a referral."]])
* insert CapInteraction(search-type, MAY, [["Find an existing record by identifier."]])
* insert CapConditionalUpdate(SHOULD)
* insert CapSearchParam(identifier, token, Patient-identifier, SHOULD, [["Match criterion for conditional update and conditional references."]])

* insert CapResource(Practitioner, SHOULD, [["Referring, receiving and attending practitioners. The example Bundles match on the PRC license number. This guide uses the PH Core profile directly."]])
* insert CapSupportedProfile(PHCorePractitioner, SHOULD)
* insert CapInteraction(update, SHOULD, [["In the example Bundles this is a conditional update on `identifier`."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find an existing record by identifier."]])
* insert CapConditionalUpdate(SHOULD)
* insert CapSearchParam(identifier, token, Practitioner-identifier, SHOULD, [["Match criterion for conditional update."]])

* insert CapResource(PractitionerRole, SHOULD, [["Links a practitioner to a facility. The example Bundles match on a facility-scoped role identifier."]])
* insert CapSupportedProfile(ERefPractitionerRole, SHOULD)
* insert CapInteraction(update, SHOULD, [["In the example Bundles this is a conditional update on `identifier`."]])
* insert CapInteraction(create, MAY, [["Direct create is shown as an example, only when the exchange agreement allows it."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find an existing record by identifier."]])
* insert CapConditionalUpdate(SHOULD)
* insert CapSearchParam(identifier, token, PractitionerRole-identifier, SHOULD, [["Match criterion for conditional update and conditional references."]])

* insert CapResource(Organization, SHOULD, [["Referring, receiving and destination facilities. The example Bundles match on the NHFR facility code. This guide uses the PH Core profile directly."]])
* insert CapSupportedProfile(PHCoreOrganization, SHOULD)
* insert CapInteraction(update, SHOULD, [["In the example Bundles this is a conditional update on `identifier`."]])
* insert CapInteraction(create, MAY, [["Direct create is shown as an example, only when the exchange agreement allows it."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find an existing record by identifier."]])
* insert CapConditionalUpdate(SHOULD)
* insert CapSearchParam(identifier, token, Organization-identifier, SHOULD, [["Match criterion for conditional update."]])

// -----------------------------------------------------------------------------
// Clinical content and audit: plain create in the example Bundles
// -----------------------------------------------------------------------------
* insert CapResource(Encounter, SHOULD, [["The initiating-facility visit, and the receiving-facility stay that points to the forward referral with `basedOn`."]])
* insert CapSupportedProfile(ERefEncounter, SHOULD)
* insert CapSupportedProfile(ERefBackReferralEncounter, SHOULD)
* insert CapInteraction(create, SHOULD, [["Plain create in both example Bundles."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find the receiving-facility stay for a referral."]])
* insert CapSearchParam(based-on, reference, Encounter-based-on, MAY, [["Example search: `based-on:ServiceRequest.identifier={system}|{value}` (chained)."]])

* insert CapResource(Condition, SHOULD, [["Chief complaint, impression and diagnosis."]])
* insert CapSupportedProfile(ERefCondition, SHOULD)
* insert CapInteraction(create, SHOULD, [["Plain create in both example Bundles."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find conditions for a patient or a referral stay."]])
* insert CapSearchParam(subject, reference, Condition-subject, MAY, [["Conditions for one patient."]])
* insert CapSearchParam(encounter, reference, Condition-encounter, MAY, [["Example search: `encounter.based-on:ServiceRequest.identifier={system}|{value}` (chained)."]])

* insert CapResource(Observation, SHOULD, [["Vital signs and physical examination findings."]])
* insert CapSupportedProfile(ERefObservation, SHOULD)
* insert CapInteraction(create, SHOULD, [["Plain create in both example Bundles."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find observations for a patient, an encounter or a referral stay."]])
* insert CapSearchParam(subject, reference, Observation-subject, MAY, [["Observations for one patient."]])
* insert CapSearchParam(encounter, reference, clinical-encounter, MAY, [["Example searches: `encounter=Encounter/{id}`, or chained `encounter.based-on:ServiceRequest.identifier={system}|{value}`."]])
* insert CapSearchParam(code, token, clinical-code, MAY, [["Example search: `code=http://loinc.org|85354-9`."]])

* insert CapResource(Procedure, SHOULD, [["Treatment and management given."]])
* insert CapSupportedProfile(ERefProcedure, SHOULD)
* insert CapInteraction(create, SHOULD, [["Plain create in both example Bundles."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find procedures for a referral stay."]])
* insert CapSearchParam(encounter, reference, clinical-encounter, MAY, [["Example search: `encounter.based-on:ServiceRequest.identifier={system}|{value}` (chained)."]])

* insert CapResource(DiagnosticReport, SHOULD, [["Tests and results."]])
* insert CapSupportedProfile(ERefDiagnosticReport, SHOULD)
* insert CapInteraction(create, SHOULD, [["Plain create in both example Bundles."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find reports for a referral stay."]])
* insert CapSearchParam(encounter, reference, clinical-encounter, MAY, [["Example search: `encounter.based-on:ServiceRequest.identifier={system}|{value}` (chained)."]])

* insert CapResource(MedicationRequest, SHOULD, [["Discharge medications in the back referral."]])
* insert CapSupportedProfile(ERefMedicationRequest, SHOULD)
* insert CapInteraction(create, SHOULD, [["Plain create in the back referral example Bundle."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find discharge medications for a referral stay."]])
* insert CapSearchParam(encounter, reference, medications-encounter, MAY, [["Example search: `encounter.based-on:ServiceRequest.identifier={system}|{value}` (chained)."]])

* insert CapResource(MedicationStatement, SHOULD, [["Treatment regimen in the back referral."]])
* insert CapSupportedProfile(ERefMedicationStatement, SHOULD)
* insert CapInteraction(create, SHOULD, [["Plain create in the back referral example Bundle."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find treatment regimens for a referral stay."]])
* insert CapSearchParam(context, reference, MedicationStatement-context, MAY, [["Example search: `context.based-on:ServiceRequest.identifier={system}|{value}` (chained)."]])

* insert CapResource(Provenance, SHOULD, [["Authorship and signature record for a referral. Back referral signatures are still under review, so the back referral example has none."]])
* insert CapSupportedProfile(ERefProvenance, SHOULD)
* insert CapInteraction(create, SHOULD, [["Plain create in both example Bundles."]])
* insert CapInteraction(read, MAY, [["Read a referenced record by id."]])
* insert CapInteraction(search-type, MAY, [["Find the provenance of a referral."]])
* insert CapSearchParam(target, reference, Provenance-target, MAY, [["Example search: `target:ServiceRequest.identifier={system}|{value}` (chained)."]])

// -----------------------------------------------------------------------------
// Optional content: profiled in this IG, but no REST interaction is documented
// -----------------------------------------------------------------------------
* insert CapResource(MedicationAdministration, MAY, [["Optional supporting information for a referral. This guide documents no REST interaction for it, so none is listed."]])
* insert CapSupportedProfile(ERefMedicationAdministration, MAY)

* insert CapResource(Immunization, MAY, [["Optional supporting information for a referral. This guide documents no REST interaction for it, so none is listed."]])
* insert CapSupportedProfile(ERefImmunization, MAY)

* insert CapResource(RelatedPerson, MAY, [["Optional separate record for a patient contact. This guide documents no REST interaction for it, so none is listed."]])
* insert CapSupportedProfile(ERefRelatedPerson, MAY)
