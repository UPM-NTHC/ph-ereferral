### Quick Start

Get the patient for a referral:

```
GET [base]/ServiceRequest?identifier={referral-system}|{referral-number}&_include=ServiceRequest:subject
```

Do not put PhilHealth or PhilSys numbers in the URL, because URLs are often logged. Use `POST [base]/Patient/_search` with `identifier={system}|{value}` in the form body.

More searches: [Capturing Referral State](referral-state.html#reading-state-polling). Server support may vary.
