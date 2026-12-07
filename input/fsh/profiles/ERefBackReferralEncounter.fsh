// =============================================================================
// Back Referral Encounter
//
// CDG Back Referral Data Dictionary BREF-01, BREF-02, BREF-04, BREF-05.
// "This will be a new encounter - different from the forward referral
// encounter." The stay at the receiving facility points back to the forward
// referral through Encounter.basedOn.
// =============================================================================

Profile: ERefBackReferralEncounter
Parent: ERefEncounter
Id: ereferral-back-referral-encounter
Title: "PH eReferral Back Referral Encounter"
Description: "The admission or visit at the receiving facility that ends in discharge and a back referral. A new Encounter, separate from the forward referral encounter at the referring facility."

// Link to the forward referral that brought the patient in
* basedOn 1..* MS
* basedOn insert ObligationRequired
* basedOn ^short = "The forward referral that led to this encounter"

// BREF-01 Date of Admission, BREF-02 Date of Discharge
* period 1..1 MS
* period insert ObligationRequired
* period.start 1..1 MS
* period.start insert ObligationRequired
* period.start ^short = "Date of admission (BREF-01)"
* period.end 1..1 MS
* period.end insert ObligationRequired
* period.end ^short = "Date and time of discharge (BREF-02)"
* period ^comment = "For the PH use case, send dateTime values with the +08:00 offset, for example 2026-06-24T10:00:00+08:00."

// BREF-04, BREF-05 Attending physician
* participant 1..* MS
* participant insert ObligationRequired
* participant.type MS
* participant.type insert ObligationOptional
* participant.type ^short = "ATND (attender) for the attending physician"
* participant.individual 1..1 MS
* participant.individual insert ObligationRequired
* participant.individual only Reference(ERefPractitionerRole or PHCorePractitioner)
* participant.individual ^short = "Back-referring attending physician (BREF-04, BREF-05)"

// BREF-08, BREF-10 Receiving facility returning the patient
* serviceProvider 1..1 MS
* serviceProvider insert ObligationRequired
* serviceProvider ^short = "Receiving facility returning the patient (BREF-08, BREF-10)"
