### Quick Start

New referrals for my facility:

```
GET [base]/Task?owner:PractitionerRole.organization:Organization.identifier=https://nhfr.doh.gov.ph/|{nhfr-code}&status=requested
```

New back referrals for my facility:

```
GET [base]/Task?owner:Organization.identifier=https://nhfr.doh.gov.ph/|{nhfr-code}&code=https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow|back-referral&status=requested
```

Status of a referral I sent:

```
GET [base]/Task?focus:ServiceRequest.identifier={referral-system}|{referral-number}
```

Name the resource type at each step of the chain (`owner:PractitionerRole`). Some servers reject the search without it.

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
