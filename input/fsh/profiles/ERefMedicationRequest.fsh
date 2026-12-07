// CDG Back Referral Data Dictionary BREF-24 (Discharge Medication - Medicine)
// and BREF-25 (Discharge Medication - Instruction).

Profile: ERefMedicationRequest
Parent: PHCoreMedicationRequest
Id: ereferral-medication-request
Title: "PH eReferral MedicationRequest"
Description: "Discharge medication prescribed by the receiving facility and shared with the back referral (BREF-24, BREF-25)."

* status MS
* status insert ObligationRequired
* intent MS
* intent insert ObligationRequired

// BREF-24: generic name, strength, dosage form and route
* medication[x] MS
* medication[x] insert ObligationRequired
* medication[x] ^short = "Discharge medicine (BREF-24)"
* medication[x] ^comment = "The EMR form holds generic name, strength, dosage form and route in one cell. Send coding when available (Philippine National Formulary, ATC or SNOMED CT) and always send text with the full form entry."

* subject MS
* subject insert ObligationRequired
* subject only Reference(ERefPatient)

* encounter MS
* encounter insert ObligationOptional
* encounter only Reference(ERefEncounter)

* authoredOn MS
* authoredOn insert ObligationOptional

* requester MS
* requester insert ObligationOptional
* requester only Reference(ERefPractitionerRole or PHCorePractitioner)

// BREF-25: dosing instruction
* dosageInstruction MS
* dosageInstruction insert ObligationOptional
* dosageInstruction.text MS
* dosageInstruction.text insert ObligationOptional
* dosageInstruction.patientInstruction MS
* dosageInstruction.patientInstruction insert ObligationOptional
* dosageInstruction.patientInstruction ^short = "Discharge medication instruction (BREF-25)"
