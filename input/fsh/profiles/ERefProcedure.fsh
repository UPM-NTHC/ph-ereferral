Profile: ERefProcedure
Parent: PHCoreProcedure
Id: ereferral-procedure
Title: "PH eReferral Procedure"
Description: "Procedure profile for procedures performed or documented as part of the clinical context of a Philippine eReferral."

* subject MS
* subject only Reference(ERefPatient)

* encounter MS
* encounter only Reference(ERefEncounter)

* reasonReference only Reference(ERefCondition or ERefObservation or ERefProcedure)

* note MS
