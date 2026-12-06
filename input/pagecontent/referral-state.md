# Capturing Referral State

## Purpose

The [PH eReferral Task](StructureDefinition-ereferral-task.html) carries the referral's changing receiving state, while the [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.html) carries the fixed requesting data. The data dictionary states (NOTE-2):

> All Requesting data is represented by ServiceRequest. These are data elements that remain fixed throughout the referral process (the "root" of the referral). For example: Referring Practitioner, Initiating Facility, Reason for referral. Once established, these values do not change as the referral progresses. All Receiving data is represented by a Task. These are data elements that are moving/dynamic -- may change as the referral is acted upon. For example: Receiving facility, care navigator, time called. Acceptance or rejection of the referral may change these values.

`ServiceRequest.status` remains `active` in the examples; an end-of-referral rule is not yet defined ([#187](https://github.com/UPM-NTHC/ph-ereferral/issues/187)).

## Who writes what

<!-- markdownlint-disable MD013 MD033 -->

<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-labelledby="rs-who-title rs-who-desc" width="100%" viewBox="0 0 1500 465" preserveAspectRatio="xMidYMin meet">
  <title id="rs-who-title">Who writes each referral Task state</title>
  <desc id="rs-who-desc">The referring facility sends the referral. The receiving facility acknowledges, responds, and, after acceptance, closes the forward referral with a back referral. The destination facility receives the back referral. Rejection is an alternative response.</desc>
  <defs>
    <style>
      .rs-who-box { fill: #eef4fb; stroke: #2f5f8f; stroke-width: 2; rx: 8; }
      .rs-who-lane { stroke: #8894a0; stroke-width: 2; }
      .rs-who-arrow { stroke: #2f4050; stroke-width: 2.4; marker-end: url(#rs-who-arrow); fill: none; }
      .rs-who-text { font-family: Arial, sans-serif; font-size: 18px; fill: #1b1f24; }
      .rs-who-small { font-family: Arial, sans-serif; font-size: 14px; fill: #1b1f24; }
      .rs-who-note { font-family: Arial, sans-serif; font-size: 13px; fill: #44515f; }
    </style>
    <marker id="rs-who-arrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto" markerUnits="strokeWidth">
      <path d="M0,0 L0,6 L9,3 z" fill="#2f4050"/>
    </marker>
  </defs>
  <text x="300" y="28" text-anchor="middle" class="rs-who-small">Send referral</text>
  <text x="550" y="28" text-anchor="middle" class="rs-who-small">Receive / acknowledge</text>
  <text x="800" y="28" text-anchor="middle" class="rs-who-small">Respond</text>
  <text x="1050" y="20" text-anchor="middle" class="rs-who-small"><tspan x="1050">Close forward referral</tspan><tspan x="1050" dy="18">with back referral</tspan></text>
  <text x="1300" y="28" text-anchor="middle" class="rs-who-small">Receive back referral</text>
  <line x1="175" y1="55" x2="1450" y2="55" class="rs-who-lane"/>
  <line x1="175" y1="155" x2="1450" y2="155" class="rs-who-lane"/>
  <line x1="175" y1="270" x2="1450" y2="270" class="rs-who-lane"/>
  <line x1="175" y1="370" x2="1450" y2="370" class="rs-who-lane"/>
  <text x="10" y="110" class="rs-who-small">Referring facility</text>
  <text x="10" y="215" class="rs-who-small">Receiving facility</text>
  <text x="10" y="325" class="rs-who-small">Destination facility</text>
  <rect x="200" y="75" width="200" height="60" class="rs-who-box"/>
  <text x="300" y="100" text-anchor="middle" class="rs-who-small"><tspan x="300">POST Bundle</tspan><tspan x="300" dy="18">Task → requested</tspan></text>
  <rect x="450" y="182" width="200" height="60" class="rs-who-box"/>
  <text x="550" y="207" text-anchor="middle" class="rs-who-small"><tspan x="550">PUT Task</tspan><tspan x="550" dy="18">→ received</tspan></text>
  <rect x="700" y="182" width="200" height="60" class="rs-who-box"/>
  <text x="800" y="207" text-anchor="middle" class="rs-who-small"><tspan x="800">PUT Task</tspan><tspan x="800" dy="18">→ accepted / rejected</tspan></text>
  <rect x="950" y="175" width="200" height="75" class="rs-who-box"/>
  <text x="1050" y="197" text-anchor="middle" class="rs-who-small"><tspan x="1050">POST back SR + Task</tspan><tspan x="1050" dy="18">back Task → requested</tspan><tspan x="1050" dy="18">forward Task → completed</tspan></text>
  <rect x="1200" y="290" width="200" height="60" class="rs-who-box"/>
  <text x="1300" y="315" text-anchor="middle" class="rs-who-small"><tspan x="1300">PUT back Task</tspan><tspan x="1300" dy="18">→ received</tspan></text>
  <path d="M400 120 L450 190" class="rs-who-arrow"/>
  <path d="M650 212 L700 212" class="rs-who-arrow"/>
  <path d="M900 212 L950 212" class="rs-who-arrow"/>
  <text x="925" y="260" text-anchor="middle" class="rs-who-note">accepted</text>
  <path d="M1150 235 L1200 305" class="rs-who-arrow"/>
  <text x="300" y="400" text-anchor="middle" class="rs-who-note">REF-13 / REF-15</text>
  <text x="550" y="400" text-anchor="middle" class="rs-who-note">REF-17</text>
  <text x="800" y="400" text-anchor="middle" class="rs-who-note">NOTE-1 / REF-18</text>
  <text x="1050" y="400" text-anchor="middle" class="rs-who-note">BREF-14 / BREF-33 + D-009</text>
  <text x="1300" y="400" text-anchor="middle" class="rs-who-note">BREF-34</text>
</svg>

<!-- markdownlint-enable MD013 MD033 -->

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

`Task.businessStatus` codes (`received`, `accepted`, `rejected`, `referred-onward`), `Task.statusReason` (including `capacity-full`), and `Task.output` are used in the existing guide examples but have no data dictionary rows yet; alignment is tracked in [#189](https://github.com/UPM-NTHC/ph-ereferral/issues/189).

## Status map

<!-- markdownlint-disable MD013 MD033 -->

<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-labelledby="rs-status-title rs-status-desc" width="100%" viewBox="0 0 1180 320" preserveAspectRatio="xMidYMin meet">
  <title id="rs-status-title">Forward and back-referral Task status map</title>
  <desc id="rs-status-desc">The forward Task moves from requested to received, then either accepted and completed with output to the back-referral ServiceRequest, or rejected when forwarded or returned. The back-referral Task moves from requested to received.</desc>
  <defs>
    <style>
      .rs-status-box { fill: #eef4fb; stroke: #2f5f8f; stroke-width: 2; rx: 8; }
      .rs-status-end { fill: #eef4fb; stroke: #2f5f8f; stroke-width: 4; rx: 8; }
      .rs-status-arrow { stroke: #2f4050; stroke-width: 2.4; marker-end: url(#rs-status-arrow); fill: none; }
      .rs-status-text { font-family: Arial, sans-serif; font-size: 18px; fill: #1b1f24; }
      .rs-status-small { font-family: Arial, sans-serif; font-size: 14px; fill: #1b1f24; }
      .rs-status-note { font-family: Arial, sans-serif; font-size: 13px; fill: #44515f; }
    </style>
    <marker id="rs-status-arrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto" markerUnits="strokeWidth">
      <path d="M0,0 L0,6 L9,3 z" fill="#2f4050"/>
    </marker>
  </defs>
  <text x="30" y="30" class="rs-status-small">Forward Task</text>
  <rect x="30" y="45" width="180" height="58" class="rs-status-box"/>
  <rect x="300" y="45" width="180" height="58" class="rs-status-box"/>
  <rect x="570" y="45" width="180" height="58" class="rs-status-box"/>
  <rect x="840" y="45" width="180" height="58" class="rs-status-end"/>
  <text x="120" y="80" text-anchor="middle" class="rs-status-text">requested</text>
  <text x="390" y="80" text-anchor="middle" class="rs-status-text">received</text>
  <text x="660" y="80" text-anchor="middle" class="rs-status-text">accepted</text>
  <text x="930" y="80" text-anchor="middle" class="rs-status-text">completed</text>
  <path d="M210 74 L300 74" class="rs-status-arrow"/>
  <path d="M480 74 L570 74" class="rs-status-arrow"/>
  <path d="M750 74 L840 74" class="rs-status-arrow"/>
  <text x="930" y="125" text-anchor="middle" class="rs-status-note">output → back-referral ServiceRequest</text>
  <path d="M390 103 L390 155" class="rs-status-arrow"/>
  <rect x="300" y="158" width="180" height="58" class="rs-status-end"/>
  <text x="390" y="193" text-anchor="middle" class="rs-status-text">rejected</text>
  <text x="500" y="190" class="rs-status-note">forwarded (REF-18) or returned</text>
  <text x="30" y="272" class="rs-status-small">Back-referral Task:</text>
  <rect x="175" y="240" width="160" height="58" class="rs-status-box"/>
  <text x="255" y="275" text-anchor="middle" class="rs-status-text">requested</text>
  <path d="M335 269 L390 269" class="rs-status-arrow"/>
  <rect x="392" y="240" width="160" height="58" class="rs-status-box"/>
  <text x="472" y="275" text-anchor="middle" class="rs-status-text">received</text>
  <text x="570" y="274" class="rs-status-note">BREF-34</text>
</svg>

<!-- markdownlint-enable MD013 MD033 -->

- Forward Task: `requested` → `received` → `accepted` → `completed`.
- Forward Task: `received` → `rejected` (forwarded or returned).
- Back-referral Task: `requested` → `received`.

## Sending an update

### PUT: read, modify, and write the full Task

Read the current resource, change `status` and `lastModified`, and send the full resource back:

```
GET [base]/Task/{id}
```

```
PUT [base]/Task/{id}
Content-Type: application/fhir+json
```

Start from the Task returned by `GET [base]/Task/{id}`: it already carries the server ids. Change only `status` and `lastModified`, keep every other element (`PUT` replaces the entire resource, so omitting any element deletes it), and send it back with `PUT`.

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

<!-- markdownlint-disable MD013 MD033 -->

<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-labelledby="rs-id-title rs-id-desc" width="100%" viewBox="0 0 1180 160" preserveAspectRatio="xMidYMin meet">
  <title id="rs-id-title">Where the Task id comes from</title>
  <desc id="rs-id-desc">Post the referral Bundle and read the Task id abc123 from the transaction response entry response location Task slash abc123 slash history slash 1. Keep the id and use it to update the Task without resending the Bundle.</desc>
  <defs>
    <style>
      .rs-id-box { fill: #eef4fb; stroke: #2f5f8f; stroke-width: 2; rx: 8; }
      .rs-id-server { fill: #edf7f0; stroke: #28724a; stroke-width: 2; rx: 8; }
      .rs-id-arrow { stroke: #2f4050; stroke-width: 2.4; marker-end: url(#rs-id-arrow); fill: none; }
      .rs-id-small { font-family: Arial, sans-serif; font-size: 14px; fill: #1b1f24; }
      .rs-id-note { font-family: Arial, sans-serif; font-size: 13px; fill: #44515f; }
    </style>
    <marker id="rs-id-arrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto" markerUnits="strokeWidth">
      <path d="M0,0 L0,6 L9,3 z" fill="#2f4050"/>
    </marker>
  </defs>
  <rect x="25" y="25" width="250" height="65" class="rs-id-box"/>
  <text x="150" y="51" text-anchor="middle" class="rs-id-small"><tspan x="150">POST [base]/</tspan><tspan x="150" dy="18">(referral Bundle)</tspan></text>
  <rect x="350" y="25" width="480" height="65" class="rs-id-server"/>
  <text x="590" y="51" text-anchor="middle" class="rs-id-small"><tspan x="590">response entry.response.location =</tspan><tspan x="590" dy="18">Task/<tspan font-weight="bold">abc123</tspan>/_history/1</tspan></text>
  <rect x="905" y="25" width="250" height="65" class="rs-id-box"/>
  <text x="1030" y="62" text-anchor="middle" class="rs-id-small">PUT [base]/Task/abc123</text>
  <path d="M275 57 L350 57" class="rs-id-arrow"/>
  <path d="M830 57 L905 57" class="rs-id-arrow"/>
  <text x="590" y="125" text-anchor="middle" class="rs-id-note">Keep this id; do not resend the Bundle to change state.</text>
</svg>

<!-- markdownlint-enable MD013 MD033 -->

### PATCH: optional

If the server supports JSON Patch, update the existing fields without sending the full resource:

```
PATCH [base]/Task/{id}
Content-Type: application/json-patch+json
```

```json
[
  {"op": "replace", "path": "/status", "value": "received"},
  {"op": "replace", "path": "/lastModified", "value": "2026-06-18T09:45:00+08:00"}
]
```

Servers may not support PATCH; PUT is the baseline for the connectathon. Do not resend the whole referral Bundle to change state; a resend creates a new Task (the ServiceRequest is protected by conditional create). Before resending, search `ServiceRequest?identifier={system}|{value}` and `Task?focus=ServiceRequest/{servicerequest-id}`.

## Referencing the ServiceRequest

How a Task points to its ServiceRequest depends on how the request is sent.

<div class="ph-table" markdown="1">

| Where | Reference form | Use when | Helios result |
| --- | --- | --- | --- |
| Inside the referral Bundle | `urn:uuid:{uuid}` | Both resources are in the same Bundle | Resolved |
| Inside a transaction Bundle | `ServiceRequest?identifier={system}\|{value}` | The ServiceRequest is already on the server and you know its identifier | Resolved to the server id |
| Standalone `PUT Task/{id}` | `ServiceRequest/{servicerequest-id}` | You know the server id | Stored as sent |
| Standalone `PUT Task/{id}` | `ServiceRequest?identifier=…` | Do not use | Stored as text; `Task?focus=` does not find it |
| Any | `focus.identifier` only (logical reference) | Do not use for workflow Tasks | Valid, but `Task?focus=` does not find it |

</div>

<!-- markdownlint-disable MD013 MD033 -->

<svg xmlns="http://www.w3.org/2000/svg" role="img" aria-labelledby="rs-ref-title rs-ref-desc" width="100%" viewBox="0 0 1180 330" preserveAspectRatio="xMidYMin meet">
  <title id="rs-ref-title">How Task references resolve</title>
  <desc id="rs-ref-desc">A transaction resolves a conditional ServiceRequest identifier to a server reference. A standalone PUT can use a server reference, but stores a conditional reference as text, so focus search does not find it.</desc>
  <defs>
    <style>
      .rs-ref-box { fill: #eef4fb; stroke: #2f5f8f; stroke-width: 2; rx: 8; }
      .rs-ref-server { fill: #edf7f0; stroke: #28724a; stroke-width: 2; rx: 8; }
      .rs-ref-muted { fill: #f5f5f5; stroke: #5b6770; stroke-width: 2; rx: 8; }
      .rs-ref-arrow { stroke: #2f4050; stroke-width: 2.4; marker-end: url(#rs-ref-arrow); fill: none; }
      .rs-ref-small { font-family: Arial, sans-serif; font-size: 14px; fill: #1b1f24; }
      .rs-ref-note { font-family: Arial, sans-serif; font-size: 13px; fill: #44515f; }
    </style>
    <marker id="rs-ref-arrow" markerWidth="10" markerHeight="10" refX="8" refY="3" orient="auto" markerUnits="strokeWidth">
      <path d="M0,0 L0,6 L9,3 z" fill="#2f4050"/>
    </marker>
  </defs>
  <text x="295" y="28" text-anchor="middle" class="rs-ref-small">Inside a transaction Bundle</text>
  <text x="885" y="28" text-anchor="middle" class="rs-ref-small">Standalone PUT Task/{id}</text>
  <rect x="45" y="50" width="500" height="65" class="rs-ref-box"/>
  <text x="295" y="75" text-anchor="middle" class="rs-ref-small"><tspan x="295">Task.focus =</tspan><tspan x="295" dy="18">ServiceRequest?identifier=sys|REF-2026-000123</tspan></text>
  <path d="M295 115 L295 175" class="rs-ref-arrow"/>
  <text x="310" y="150" class="rs-ref-note">server resolves</text>
  <rect x="100" y="180" width="390" height="65" class="rs-ref-server"/>
  <text x="295" y="205" text-anchor="middle" class="rs-ref-small"><tspan x="295">ServiceRequest/{id}</tspan><tspan x="295" dy="18">✓ found by Task?focus=</tspan></text>
  <rect x="625" y="50" width="330" height="65" class="rs-ref-box"/>
  <text x="790" y="75" text-anchor="middle" class="rs-ref-small"><tspan x="790">Task.focus =</tspan><tspan x="790" dy="18">ServiceRequest/{id}</tspan></text>
  <path d="M955 82 L985 82" class="rs-ref-arrow"/>
  <rect x="990" y="50" width="150" height="65" class="rs-ref-server"/>
  <text x="1065" y="88" text-anchor="middle" class="rs-ref-small">✓ found</text>
  <rect x="625" y="180" width="330" height="65" class="rs-ref-box"/>
  <text x="790" y="205" text-anchor="middle" class="rs-ref-small"><tspan x="790">Task.focus =</tspan><tspan x="790" dy="18">ServiceRequest?identifier=…</tspan></text>
  <path d="M955 212 L985 212" class="rs-ref-arrow"/>
  <rect x="990" y="180" width="150" height="65" class="rs-ref-muted"/>
  <text x="1065" y="205" text-anchor="middle" class="rs-ref-small"><tspan x="1065">stored as text</tspan><tspan x="1065" dy="18">✗ not found</tspan></text>
</svg>

<!-- markdownlint-enable MD013 MD033 -->

### Update by identifier (transaction)

If you know the ServiceRequest's identifier but not its server id, send the update as a one-entry transaction; the server resolves the reference, and fails the whole request if nothing or more than one record matches. Because `PUT` replaces the entire resource, start from the full Task returned by `GET [base]/Task/{id}` and keep every existing element (such as `note`); omitting an element deletes it.

```
POST [base]/
Content-Type: application/fhir+json
```

```json
{
  "resourceType": "Bundle",
  "type": "transaction",
  "entry": [
    {
      "resource": {
        "resourceType": "Task",
        "id": "{id}",
        "meta": {
          "profile": ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-task"]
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
        "status": "accepted",
        "intent": "order",
        "focus": { "reference": "ServiceRequest?identifier=https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/3056/service-request|REF-2026-000123" },
        "for": { "reference": "Patient/{patient-id}" },
        "requester": { "reference": "PractitionerRole/{requester-role-id}" },
        "owner": { "reference": "PractitionerRole/{owner-role-id}" },
        "note": [{ "text": "New referral for Ana Reyes with severe pre-eclampsia. Awaiting DRSTMH response." }],
        "authoredOn": "2026-06-18T08:30:00+08:00",
        "lastModified": "2026-06-18T10:30:00+08:00"
      },
      "request": { "method": "PUT", "url": "Task/{id}" }
    }
  ]
}
```

Conditional references are processed only in transactions ([FHIR R4 transaction rules](https://hl7.org/fhir/R4/http.html#trules)).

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
