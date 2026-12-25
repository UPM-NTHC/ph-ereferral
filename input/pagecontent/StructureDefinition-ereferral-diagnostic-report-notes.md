### Quick Start

Reports from the referring facility. Get the Encounter first, then use its id:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}&_include=ServiceRequest:encounter
GET [base]/DiagnosticReport?encounter=Encounter/{id}
```

Reports from the receiving facility:

```
GET [base]/DiagnosticReport?encounter:Encounter.based-on:ServiceRequest.identifier={referral-system}|{referral-number}
```

Reports linked straight to the referral, including those with no Encounter:

```
GET [base]/DiagnosticReport?based-on:ServiceRequest.identifier={referral-system}|{referral-number}
```

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
