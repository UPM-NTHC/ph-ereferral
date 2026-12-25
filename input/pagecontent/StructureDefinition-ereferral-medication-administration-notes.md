### Quick Start

Medicines given at the referring facility. Get the Encounter first, then use its id:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}&_include=ServiceRequest:encounter
GET [base]/MedicationAdministration?context=Encounter/{id}
```

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
