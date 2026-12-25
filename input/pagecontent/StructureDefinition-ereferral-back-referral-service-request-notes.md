### Quick Start

Find the back referral for a referral I sent:

```
GET [base]/ServiceRequest?based-on:ServiceRequest.identifier={referral-system}|{referral-number}
```

For the discharge details, read the references in `supportingInfo`. FHIR R4 has no search parameter for that element.

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
