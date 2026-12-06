## Purpose

The [PH eReferral Task](StructureDefinition-ereferral-task.html) carries the referral's changing receiving state, while the [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html) carries the fixed requesting data. The data dictionary states (NOTE-2):

> All Requesting data is represented by ServiceRequest. These are data elements that remain fixed throughout the referral process (the "root" of the referral). For example: Referring Practitioner, Initiating Facility, Reason for referral. Once established, these values do not change as the referral progresses. All Receiving data is represented by a Task. These are data elements that are moving/dynamic -- may change as the referral is acted upon. For example: Receiving facility, care navigator, time called. Acceptance or rejection of the referral may change these values.

`ServiceRequest.status` remains `active` in the examples; an end-of-referral rule is not yet defined (see open issues).

## Who writes what

<div class="ph-table" markdown="1">

| Step | Data dictionary row | Who writes | What changes | FHIR element(s) |
| --- | --- | --- | --- | --- |
| Send referral | REF-13, REF-15 | Referring facility | Create the ServiceRequest and a Task with `status = requested`, `focus` referencing the ServiceRequest, and `owner` referencing the receiving PractitionerRole. | `ServiceRequest.authoredOn` (REF-13), `Task.authoredOn` (REF-15) |
| Receive / acknowledge | REF-17 | Receiving facility | Change Task status from `requested` to `received`. | `Task.status`, `Task.lastModified` |
| Respond | NOTE-1, REF-18 | Receiving facility | Accept: `accepted`; forward to another facility: `rejected` (REF-18, Action Point Forwarded); return or reject: `rejected`. | `Task.status`, `Task.statusReason`, `Task.businessStatus` |
| Close forward referral with back referral | BREF-14, BREF-33 | Receiving facility | Create the back-referral ServiceRequest with `basedOn` referencing the forward ServiceRequest, and a back-referral Task with `status = requested`. Set the forward Task to `completed` with `output` referencing the back-referral ServiceRequest. | `ServiceRequest.authoredOn` |
| Receive back referral | BREF-34 | Destination facility | Change the back-referral Task from `requested` to `received`; set `lastModified` to the date received. | `Task.status`, `Task.lastModified` |

</div>

`Task.businessStatus` codes (`rejected`, `referred-onward`), `Task.statusReason` (including `capacity-full`), and `Task.output` are used in the existing guide examples but have no data dictionary rows yet; alignment is tracked as an open issue.

## Status map

- Forward Task: `requested` → `received` → `accepted` → `completed`.
- Forward Task: `received` → `rejected` (forwarded or returned).
- Back-referral Task: `requested` → `received`.

## Sending an update

### PUT: read, modify, and write the full Task

Read the current resource, change `status` and `lastModified`, and send the full resource back:

```http
GET [base]/Task/{id}
```

```http
PUT [base]/Task/{id}
Content-Type: application/fhir+json
```

The following body is based on the requested Task example. Use the resource returned by your server, including its server-assigned id and references, and retain its other elements.

```json
{
  "resourceType": "Task",
  "id": "ExampleERefTaskRequested",
  "meta": {
    "profile": [
      "https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-task"
    ]
  },
  "code": {
    "coding": [
      {
        "code": "3457005",
        "system": "http://snomed.info/sct",
        "display": "Patient referral"
      }
    ],
    "text": "eReferral for severe pre-eclampsia management"
  },
  "focus": { "reference": "urn:uuid:2da5e918-42d1-4d2c-b5dd-570b0b172759" },
  "for": { "reference": "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542" },
  "requester": { "reference": "urn:uuid:06924c91-7363-40ab-932b-6f64d0a102b9" },
  "owner": { "reference": "urn:uuid:6ce0a17b-7fb3-4075-a524-3afd390731de" },
  "note": [
    { "text": "New referral for Ana Reyes with severe pre-eclampsia. Awaiting DRSTMH response." }
  ],
  "intent": "order",
  "status": "received",
  "authoredOn": "2026-06-18T08:30:00+08:00",
  "lastModified": "2026-06-18T09:45:00+08:00"
}
```

`{id}` is the server id returned in the transaction response's `entry.response.location`, for example `Task/{id}/_history/1`.

### PATCH: optional

If the server supports JSON Patch, update the existing fields without sending the full resource:

```http
PATCH [base]/Task/{id}
Content-Type: application/json-patch+json
```

```json
[
  {"op": "replace", "path": "/status", "value": "received"},
  {"op": "replace", "path": "/lastModified", "value": "2026-06-18T09:45:00+08:00"}
]
```

Servers may not support PATCH; PUT is the baseline for the connectathon. Do not resend the whole referral Bundle to change state; a resend creates a new Task (the ServiceRequest is protected by conditional create). Before resending, search `ServiceRequest?identifier={system}|{value}` and `Task?focus=ServiceRequest/{id}`.

## Reading state (polling)

<div class="ph-table" markdown="1">

| Who asks | Question | Query |
| --- | --- | --- |
| Receiving | New referrals assigned to me | `GET [base]/Task?owner=PractitionerRole/{id}&status=requested` |
| Receiving | New referrals with request and patient | `GET [base]/Task?status=requested&_include=Task:focus&_include=Task:patient` |
| Referring | What happened to my referral | `GET [base]/Task?focus=ServiceRequest/{id}` |
| Referring | Was my referral already received by the server | `GET [base]/ServiceRequest?identifier={system}\|{value}` |
| Either | Referral with its Task | `GET [base]/ServiceRequest?_id={id}&_revinclude=Task:focus` |
| Either | What changed since my last check | `GET [base]/Task?_lastUpdated=gt{instant}` |
| Either | Status history of one Task | `GET [base]/Task/{id}/_history` |
| Destination | Back referrals for my referral | `GET [base]/ServiceRequest?based-on=ServiceRequest/{forward-id}` |

</div>

These are example searches. Actual support belongs in the server CapabilityStatement.

## Open items

- Task duplicated on resend.
- Concurrent updates (If-Match).
- ServiceRequest end-of-referral status.
- Unused Task statuses (`in-progress`, `on-hold`, `cancelled`).
- IG vs data dictionary alignment for `businessStatus`, `statusReason`, and `output`.
- Notifications beyond polling.

These are tracked as GitHub issues.
