### Quick Start

Immunizations of the referred patient. Get the Patient first, then use its id:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}&_include=ServiceRequest:subject
GET [base]/Immunization?patient=Patient/{id}
```

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
