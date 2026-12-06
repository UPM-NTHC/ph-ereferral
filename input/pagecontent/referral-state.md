# Capturing Referral State

## Purpose

The [PH eReferral Task](StructureDefinition-ereferral-task.html) carries the referral's changing receiving state, while the [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html) carries the fixed requesting data. The data dictionary states (NOTE-2):

> All Requesting data is represented by ServiceRequest. These are data elements that remain fixed throughout the referral process (the "root" of the referral). For example: Referring Practitioner, Initiating Facility, Reason for referral. Once established, these values do not change as the referral progresses. All Receiving data is represented by a Task. These are data elements that are moving/dynamic -- may change as the referral is acted upon. For example: Receiving facility, care navigator, time called. Acceptance or rejection of the referral may change these values.

`ServiceRequest.status` remains `active` in the examples; an end-of-referral rule is not yet defined ([#187](https://github.com/UPM-NTHC/ph-ereferral/issues/187)).

## Who writes what

<div class="ph-table" markdown="1">

| Step | Data dictionary row | Who writes | What changes | FHIR element(s) |
| --- | --- | --- | --- | --- |
| Send referral | REF-13, REF-15 | Referring facility | Create the ServiceRequest and a Task with `status = requested`, `focus` referencing the ServiceRequest, and `owner` referencing the receiving PractitionerRole. | `ServiceRequest.authoredOn` (REF-13), `Task.authoredOn` (REF-15) |
| Receive / acknowledge | REF-17 | Receiving facility | Change Task status from `requested` to `received`. | `Task.status`, `Task.lastModified` |
| Respond | NOTE-1, REF-18 | Receiving facility | Accept: `accepted`; forward to another facility: `rejected` (REF-18, Action Point Forwarded); return or reject: `rejected`. | `Task.status`, `Task.statusReason`, `Task.businessStatus` |
| Close forward referral with back referral | BREF-14, BREF-33 (date); linkage per [D-009](decision-log.html) | Receiving facility | Create the back-referral ServiceRequest with `basedOn` referencing the forward ServiceRequest, and a back-referral Task with `status = requested`. Set the forward Task to `completed` with `output` referencing the back-referral ServiceRequest. | `ServiceRequest.authoredOn` (BREF-14, BREF-33), `ServiceRequest.basedOn`, `Task.code`, `Task.status`, `Task.focus`, `Task.output` |
| Receive back referral | BREF-34 | Destination facility | Change the back-referral Task from `requested` to `received`; set `lastModified` to the date received. | `Task.status`, `Task.lastModified` |

</div>

The current examples set `Task.owner` when the referral is created, while the [Connectathon Readiness](connectathon-readiness.html) page says the owner is assigned when the referral is received. This difference is tracked in [#189](https://github.com/UPM-NTHC/ph-ereferral/issues/189).

`Task.businessStatus` codes (`received`, `accepted`, `rejected`, `referred-onward`), `Task.statusReason` (including `capacity-full`), and `Task.output` are used in the existing guide examples but have no data dictionary rows yet; alignment is tracked in ([#189](https://github.com/UPM-NTHC/ph-ereferral/issues/189)).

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

Start from the Task returned by `GET [base]/Task/{id}`: it already carries the server ids. Change only `status` and `lastModified`, keep every other element, and send it back with `PUT`.

```json
{
  "resourceType": "Task",
  "id": "{id}",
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
  "focus": { "reference": "ServiceRequest/{servicerequest-id}" },
  "for": { "reference": "Patient/{patient-id}" },
  "requester": { "reference": "PractitionerRole/{requester-role-id}" },
  "owner": { "reference": "PractitionerRole/{owner-role-id}" },
  "note": [
    { "text": "New referral for Ana Reyes with severe pre-eclampsia. Awaiting DRSTMH response." }
  ],
  "intent": "order",
  "status": "received",
  "authoredOn": "2026-06-18T08:30:00+08:00",
  "lastModified": "2026-06-18T09:45:00+08:00"
}
```

`{id}` comes from the transaction response: in `entry.response.location` = `Task/abc123/_history/1`, the id is `abc123`.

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

- Task duplicated on resend: [#184](https://github.com/UPM-NTHC/ph-ereferral/issues/184)
- Supporting clinical records duplicated on resend: [#185](https://github.com/UPM-NTHC/ph-ereferral/issues/185)
- Concurrent updates (If-Match): [#186](https://github.com/UPM-NTHC/ph-ereferral/issues/186)
- ServiceRequest end-of-referral status: [#187](https://github.com/UPM-NTHC/ph-ereferral/issues/187)
- Unused Task statuses (`in-progress`, `on-hold`, `cancelled`): [#188](https://github.com/UPM-NTHC/ph-ereferral/issues/188)
- IG vs data dictionary alignment for `businessStatus`, `statusReason`, `output` and `Task.owner`: [#189](https://github.com/UPM-NTHC/ph-ereferral/issues/189)
- Searches that depend on server support: [#191](https://github.com/UPM-NTHC/ph-ereferral/issues/191)
- Notifications beyond polling: [#193](https://github.com/UPM-NTHC/ph-ereferral/issues/193)
