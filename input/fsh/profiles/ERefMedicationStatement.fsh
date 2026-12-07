// CDG Back Referral Data Dictionary BREF-26 (Treatment Regimen), BREF-27
// (Date Treatment Started / Resumed) and BREF-28 (Reason Treatment Not Given).
//
// CDG draft status terms map to R4 MedicationStatement.status (D-012):
//   active -> active, hold -> on-hold, inactive -> stopped,
//   noncompliant / not given -> not-taken.

Profile: ERefMedicationStatement
Parent: PHCoreMedicationStatement
Id: ereferral-medication-statement
Title: "PH eReferral MedicationStatement"
Description: "Treatment regimen the patient was started on, resumed, or not given at the receiving facility, shared with the back referral (BREF-26 to BREF-28)."

// BREF-26: registry or shared health record identifier for the regimen
* identifier MS
* identifier insert ObligationOptional
* identifier ^short = "Treatment registry identifier, when one exists (BREF-26)"

* status MS
* status insert ObligationRequired
* status ^comment = "CDG draft terms map as active -> active, hold -> on-hold, inactive -> stopped, and noncompliant or not given -> not-taken."

// BREF-28: reason treatment not given
* statusReason MS
* statusReason insert ObligationOptional
* statusReason ^short = "Reason treatment not given (BREF-28)"

// BREF-26: treatment regimen
* medication[x] MS
* medication[x] insert ObligationRequired
* medication[x] ^short = "Treatment regimen (BREF-26)"

* subject MS
* subject insert ObligationRequired
* subject only Reference(ERefPatient)

* context MS
* context insert ObligationOptional
* context only Reference(ERefEncounter)

// BREF-27: date treatment started or resumed
* effective[x] MS
* effective[x] insert ObligationOptional
* effective[x] ^short = "Date treatment started or resumed (BREF-27)"

* obeys ereferral-medstatement-not-taken-reason

Invariant: ereferral-medstatement-not-taken-reason
Description: "When the treatment was not given (status = not-taken), statusReason SHOULD say why (BREF-28)."
Severity: #warning
Expression: "status = 'not-taken' implies statusReason.exists()"
