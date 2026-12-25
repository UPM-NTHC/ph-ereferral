### Quick Start

Procedures from the referring facility. Get the Encounter first, then use its id:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}&_include=ServiceRequest:encounter
GET [base]/Procedure?encounter=Encounter/{id}
```

Procedures from the receiving facility:

```
GET [base]/Procedure?encounter:Encounter.based-on:ServiceRequest.identifier={referral-system}|{referral-number}
```

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
