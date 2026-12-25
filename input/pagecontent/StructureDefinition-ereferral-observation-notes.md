### Quick Start

Vital signs and findings from the referring facility. Get the Encounter first, then use its id:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}&_include=ServiceRequest:encounter
GET [base]/Observation?encounter=Encounter/{id}
```

Vital signs and findings from the receiving facility:

```
GET [base]/Observation?encounter:Encounter.based-on:ServiceRequest.identifier={referral-system}|{referral-number}
```

For blood pressure only, add `&code=http://loinc.org|85354-9` to either Observation search.

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
