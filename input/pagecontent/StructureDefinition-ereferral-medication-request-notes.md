### Quick Start

Discharge medicines, using the forward referral number:

```
GET [base]/MedicationRequest?encounter:Encounter.based-on:ServiceRequest.identifier={referral-system}|{referral-number}
```

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
