// =============================================================================
// Back Referral ServiceRequest
//
// CDG Back Referral Data Dictionary (BREF-01 to BREF-34), rows marked
// "Final for IG Dev". Rejected rows (BREF-03, BREF-06, BREF-09, BREF-13,
// BREF-32) are not profiled. BREF-07 (signature) is still In-Review and is
// carried by the existing ERefProvenance profile without new constraints.
//
// Decision D-009: a back referral is a NEW ServiceRequest authored by the
// receiving facility. ServiceRequest.basedOn points to the forward referral
// ServiceRequest so that the referral loop can be traced in both directions.
// =============================================================================

Profile: ERefBackReferralServiceRequest
Parent: ERefServiceRequestBase
Id: ereferral-back-referral-service-request
Title: "PH eReferral Back Referral ServiceRequest"
Description: "Back referral (return referral) from the receiving facility to the referring or destination facility after the patient is discharged. Carries the discharge summary, final diagnosis, management, discharge medications, and follow-up instructions. Linked to the original forward referral through ServiceRequest.basedOn."

* ^purpose = "Supports the back referral steps of the PH eReferral minimum viable workflow: fill out the back referral form, instruct the patient about follow-up, send the patient home with the back referral form, record the back referral in the registry, and receive the back referral at the destination facility (DOH AO 2020-0019 two-way referral)."

// -----------------------------------------------------------------------------
// Obligations on elements whose constraints are inherited from ERefServiceRequestBase.
// Obligations on the elements profiled below are next to those elements.
// -----------------------------------------------------------------------------
* requester insert ObligationRequired
* relevantHistory insert ObligationOptional
* category insert ObligationOptional
* intent insert ObligationOptional
* occurrence[x] insert ObligationOptional
* reasonCode insert ObligationOptional
* subject insert ObligationOptional
* note insert ObligationOptional

// -----------------------------------------------------------------------------
// Link to the forward referral (D-009)
// -----------------------------------------------------------------------------
* basedOn 1..1 MS
* basedOn insert ObligationRequired
* basedOn only Reference(ERefServiceRequest)
  * ^short = "The forward referral this back referral answers"
  * ^definition = "Reference to the original forward referral ServiceRequest. Lets the destination facility find the back referral with `ServiceRequest?based-on=ServiceRequest/{id}` and lets the receiving facility close the forward referral loop."

// -----------------------------------------------------------------------------
// BREF-04, BREF-05: Back-referring attending physician and role
// (requester 1..1 Reference(ERefPractitionerRole) is inherited)
// -----------------------------------------------------------------------------
* requester ^short = "Back-referring attending physician and role (BREF-04, BREF-05)"
* requester ^definition = "The attending physician at the receiving facility who completes the back referral form. The PractitionerRole links the Practitioner (BREF-04), the role code (BREF-05, reusing the Practitioner Role value set), and the receiving facility Organization (BREF-08, BREF-10)."

// -----------------------------------------------------------------------------
// BREF-11, BREF-12: Back referral destination facility
// -----------------------------------------------------------------------------
* performer 1..* MS
* performer insert ObligationRequired
  * ^short = "Back referral destination facility (BREF-11, BREF-12)"
  * ^definition = "The facility the patient is returned to. Usually the facility that sent the forward referral, but DOH guidance allows another provider (for example a YAKAP primary care provider). Reference a PHCoreOrganization carrying NHFR and PhilHealth Accreditation Number (PAN) identifiers, or a PractitionerRole at that facility."

// -----------------------------------------------------------------------------
// BREF-14, BREF-33: Date of back referral / date recorded in registry
// -----------------------------------------------------------------------------
* authoredOn 1..1
* authoredOn insert ObligationRequired
* authoredOn ^short = "Date of back referral (BREF-14, BREF-33)"
* authoredOn ^definition = "When the back referral was issued and recorded in the receiving facility registry. Use the Philippine offset (+08:00)."

// -----------------------------------------------------------------------------
// Encounter: the receiving facility stay that ends in discharge (BREF-01, BREF-02)
// -----------------------------------------------------------------------------
* encounter 1..1
* encounter insert ObligationRequired
* encounter only Reference(ERefBackReferralEncounter)
* encounter ^short = "Receiving facility admission or visit (BREF-01, BREF-02)"

// -----------------------------------------------------------------------------
// BREF-18: Final diagnosis
// -----------------------------------------------------------------------------
* reasonReference 1..*
* reasonReference insert ObligationRequired
* reasonReference only Reference(ERefCondition)
* reasonReference ^short = "Final diagnosis (BREF-18)"
* reasonReference ^definition = "The final diagnosis at the receiving facility, as an ERefCondition with category encounter-diagnosis and verificationStatus confirmed. Code with ICD-10 where the EMR prints it, optionally co-coded with SNOMED CT."

// -----------------------------------------------------------------------------
// BREF-16, BREF-17, BREF-19 to BREF-21, BREF-24 to BREF-28: Discharge summary
// -----------------------------------------------------------------------------
* supportingInfo MS
* supportingInfo insert ObligationOptional
* supportingInfo ^short = "Discharge summary content"
* supportingInfo ^definition = "Physical examination findings (ERefObservation, BREF-16), initial impression (ERefCondition with verificationStatus provisional, BREF-17), action taken or management (ERefProcedure, BREF-19), tests performed and results (ERefDiagnosticReport, BREF-20, BREF-21), discharge medications (ERefMedicationRequest, BREF-24, BREF-25), and treatment regimen (ERefMedicationStatement, BREF-26 to BREF-28)."

// -----------------------------------------------------------------------------
// BREF-22, BREF-29, BREF-30, BREF-31: Recommendations and follow-up
// -----------------------------------------------------------------------------
* patientInstruction 1..1 MS
* patientInstruction insert ObligationRequired
* patientInstruction ^short = "Recommendations, home instructions, and follow-up visit (BREF-22, BREF-29 to BREF-31)"
* patientInstruction ^definition = "Patient-facing instructions printed on the back referral form: recommendations for further care (BREF-22), home instructions (BREF-29), the follow-up visit date (BREF-30), and the follow-up facility (BREF-31). R4 allows a single string, so systems should write each item on its own labelled line."

// -----------------------------------------------------------------------------
// BREF-23: Remarks
// -----------------------------------------------------------------------------
* note ^short = "Remarks of the back-referring facility (BREF-23)"
