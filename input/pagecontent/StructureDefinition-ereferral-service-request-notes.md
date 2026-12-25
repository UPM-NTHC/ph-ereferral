### Quick Start

Find a referral by its number:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}
```

Get the referral with its visit, Task and back referral:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}&_include=ServiceRequest:encounter&_revinclude=Task:focus&_revinclude=ServiceRequest:based-on
```

Referrals sent to my facility (progress is in the Task, not `ServiceRequest.status`):

```
GET [base]/ServiceRequest?performer:PractitionerRole.organization:Organization.identifier=https://nhfr.doh.gov.ph/|{nhfr-code}
```

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
