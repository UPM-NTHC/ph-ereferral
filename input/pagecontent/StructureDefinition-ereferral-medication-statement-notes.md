### Quick Start

Treatment regimen, using the forward referral number. Results include treatments not given (`status` is `not-taken`):

```
GET [base]/MedicationStatement?context:Encounter.based-on:ServiceRequest.identifier={referral-system}|{referral-number}
```

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
