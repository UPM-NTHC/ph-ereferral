### Quick Start

Staff at a facility:

```
GET [base]/PractitionerRole?organization.identifier=https://nhfr.doh.gov.ph/|{nhfr-code}
```

Roles of one practitioner, by PRC license:

```
GET [base]/PractitionerRole?practitioner.identifier=https://www.prc.gov.ph|{prc-license}
```

This needs the PRC number in `Practitioner.identifier`. `Practitioner.qualification` is not searchable.

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
