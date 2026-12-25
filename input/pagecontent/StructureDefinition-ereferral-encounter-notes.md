### Quick Start

Find the visit where the referral was made:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}&_include=ServiceRequest:encounter
```

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
