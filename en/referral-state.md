# Referral State - PH eReferral Implementation Guide v0.2.0

## Referral State

### Capturing Referral State

#### Purpose

The [PH eReferral Task](StructureDefinition-ereferral-task.md) carries the referral's changing receiving state, while the [PH eReferral ServiceRequest](StructureDefinition-ereferral-service-request.md) carries the fixed requesting data. The data dictionary states (NOTE-2):

> All Requesting data is represented by ServiceRequest. These are data elements that remain fixed throughout the referral process (the "root" of the referral). For example: Referring Practitioner, Initiating Facility, Reason for referral. Once established, these values do not change as the referral progresses. All Receiving data is represented by a Task. These are data elements that are moving/dynamic – may change as the referral is acted upon. For example: Receiving facility, care navigator, time called. Acceptance or rejection of the referral may change these values.

`ServiceRequest.status` remains `active` in the examples; an end-of-referral rule is not yet defined ([#187](https://github.com/UPM-NTHC/ph-ereferral/issues/187)).

#### Who writes what

| | | | | |
| :--- | :--- | :--- | :--- | :--- |
| Send referral | REF-13, REF-15 | Referring facility | Create the ServiceRequest and a Task with`status = requested`,`focus`referencing the ServiceRequest, and`owner`referencing the receiving PractitionerRole. | `ServiceRequest.authoredOn`(REF-13),`Task.authoredOn`(REF-15) |
| Receive / acknowledge | REF-17 | Receiving facility | Change Task status from`requested`to`received`. | `Task.status`,`Task.lastModified` |
| Respond | NOTE-1, REF-18 | Receiving facility | Accept:`accepted`; forward to another facility:`rejected`(REF-18, Action Point Forwarded); return or reject:`rejected`. | `Task.status`,`Task.statusReason`,`Task.businessStatus` |
| Close forward referral with back referral | BREF-14, BREF-33 (date); linkage per[D-009](decision-log.md) | Receiving facility | Create the back-referral ServiceRequest with`basedOn`referencing the forward ServiceRequest, and a back-referral Task with`status = requested`.`basedOn`references the forward referral by identifier. Set the forward Task to`completed`with`output`referencing the back-referral ServiceRequest. | `ServiceRequest.authoredOn`(BREF-14, BREF-33),`ServiceRequest.basedOn`,`Task.code`,`Task.status`,`Task.focus`,`Task.output` |
| Receive back referral | BREF-34 | Destination facility | Change the back-referral Task from`requested`to`received`; set`lastModified`to the date received. | `Task.status`,`Task.lastModified` |

The current examples set `Task.owner` when the referral is created, while the [Connectathon Readiness](connectathon-readiness.md) page says the owner is assigned when the referral is received. This difference is tracked in [#189](https://github.com/UPM-NTHC/ph-ereferral/issues/189).

`Task.businessStatus` codes (`received`, `accepted`, `rejected`, `referred-onward`), `Task.statusReason` (including `capacity-full`), and `Task.output` are used in the existing guide examples but have no data dictionary rows yet; alignment is tracked in [#189](https://github.com/UPM-NTHC/ph-ereferral/issues/189).

#### Status map

* Forward Task: `requested` → `received` → `accepted` → `completed`.
* Forward Task: `received` → `rejected` (forwarded or returned).
* Back-referral Task: `requested` → `received`.

#### Sending an update

##### 1. Find the Task

Keep the Task id from the transaction response (`entry.response.location`), or find it from the referral identifier:

```
GET [base]/Task?focus:ServiceRequest.identifier={sr-system}|{sr-value}

```

##### 2. Update the Task

Start from the Task returned by `GET [base]/Task/{id}`: it already carries the server ids. Change only `status` and `lastModified`, keep every other element (`PUT` replaces the entire resource, so omitting any element deletes it), and send it back with `PUT`. Each conditional reference must match exactly one resource.

```
POST [base]/
Content-Type: application/fhir+json

```

```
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
        "status": "received",
        "intent": "order",
        "focus": {
          "reference": "ServiceRequest?identifier=https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/3056/service-request|REF-2026-000123",
          "identifier": { "system": "https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/3056/service-request", "value": "REF-2026-000123" }
        },
        "for": {
          "reference": "Patient?identifier=http://philsys.gov.ph/fhir/Identifier/philsys-id|7731-0812-4491-0326",
          "identifier": { "system": "http://philsys.gov.ph/fhir/Identifier/philsys-id", "value": "7731-0812-4491-0326" }
        },
        "requester": {
          "reference": "PractitionerRole?identifier=https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role|3056-5466863",
          "identifier": { "system": "https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role", "value": "3056-5466863" }
        },
        "owner": {
          "reference": "PractitionerRole?identifier=https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role|513-7890123",
          "identifier": { "system": "https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role", "value": "513-7890123" }
        },
        "note": [{ "text": "New referral for Ana Reyes with severe pre-eclampsia. Awaiting DRSTMH response." }],
        "authoredOn": "2026-06-18T08:30:00+08:00",
        "lastModified": "2026-06-18T09:45:00+08:00"
      },
      "request": { "method": "PUT", "url": "Task/{id}" }
    }
  ]
}

```

Inside a transaction the FHIR server resolves each `?identifier=` reference to the one matching resource and keeps the `identifier`, so the Task can be found by identifier later ([FHIR R4 transaction rules](https://hl7.org/fhir/R4/http.html#trules)).

`{id}` comes from the transaction response: in `entry.response.location` = `Task/abc123/_history/1`, the id is `abc123`.

##### PATCH: optional

If the server supports JSON Patch, update the existing fields without sending the full resource:

```
PATCH [base]/Task/{id}
Content-Type: application/json-patch+json

```

```
[
  {"op": "replace", "path": "/status", "value": "received"},
  {"op": "replace", "path": "/lastModified", "value": "2026-06-18T09:45:00+08:00"}
]

```

Servers may not support PATCH; PUT is the baseline for the connectathon. To change state, update the existing Task with `PUT` (or `PATCH`) using its id. To check whether a referral already reached the server, search `ServiceRequest?identifier={sr-system}|{sr-value}` and `Task?focus:ServiceRequest.identifier={sr-system}|{sr-value}`.

#### Referencing by identifier

| | | |
| :--- | :--- | :--- |
| Patient | Yes (PhilSys) | `Patient?identifier=http://philsys.gov.ph/fhir/Identifier/philsys-id\|{philsys}`+`identifier` |
| PractitionerRole | Yes | `PractitionerRole?identifier=https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role\|{role}`+`identifier` |
| ServiceRequest (referral) | Yes | `ServiceRequest?identifier={sr-system}\|{sr-value}`+`identifier` |
| Task | No | `Task?focus:ServiceRequest.identifier={sr-system}\|{sr-value}` |
| Back-referral ServiceRequest | Yes, and`basedOn`→ forward referral by identifier | `ServiceRequest?based-on:ServiceRequest.identifier={sr-system}\|{sr-value}` |
| Encounter | No | `Encounter?based-on:ServiceRequest.identifier={sr-system}\|{sr-value}` |
| Condition, Observation, Procedure, DiagnosticReport, MedicationRequest | No | `Condition?encounter.based-on:ServiceRequest.identifier={sr-system}\|{sr-value}`(substitute the resource type) |
| MedicationStatement | No | `MedicationStatement?context.based-on:ServiceRequest.identifier={sr-system}\|{sr-value}` |
| Provenance | No | `Provenance?target:ServiceRequest.identifier={sr-system}\|{sr-value}` |

Use the `?identifier=` form inside a transaction Bundle; add the same `identifier` so later searches can find the record. Inside the referral Bundle, entries refer to each other with `urn:uuid:` fullUrls.

#### Reading state (polling)

| | | |
| :--- | :--- | :--- |
| Receiving | New referrals assigned to me | `GET [base]/Task?owner:identifier=https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role\|{role}&status=requested` |
| Referring | What happened to my referral | `GET [base]/Task?focus:ServiceRequest.identifier={sr-system}\|{sr-value}` |
| Referring | Was my referral already received by the server | `GET [base]/ServiceRequest?identifier={sr-system}\|{sr-value}` |
| Either | Referral with its Task, back referral and Encounter | `GET [base]/ServiceRequest?identifier={sr-system}\|{sr-value}&_revinclude=Task:focus&_revinclude=ServiceRequest:based-on&_revinclude=Encounter:based-on` |
| Either | What changed since my last check | `GET [base]/Task?_lastUpdated=gt{instant}` |
| Either | Status history of one Task | `GET [base]/Task/{id}/_history` |
| Destination | Back referrals for my referral | `GET [base]/ServiceRequest?based-on:ServiceRequest.identifier={sr-system}\|{sr-value}` |

These are example searches. Actual support belongs in the server CapabilityStatement.

#### Open items

* Task duplicated on resend: [#184](https://github.com/UPM-NTHC/ph-ereferral/issues/184)
* Supporting clinical records duplicated on resend: [#185](https://github.com/UPM-NTHC/ph-ereferral/issues/185)
* Concurrent updates (If-Match): [#186](https://github.com/UPM-NTHC/ph-ereferral/issues/186)
* ServiceRequest end-of-referral status: [#187](https://github.com/UPM-NTHC/ph-ereferral/issues/187)
* Unused Task statuses (`in-progress`, `on-hold`, `cancelled`): [#188](https://github.com/UPM-NTHC/ph-ereferral/issues/188)
* IG vs data dictionary alignment for `businessStatus`, `statusReason`, `output` and `Task.owner`: [#189](https://github.com/UPM-NTHC/ph-ereferral/issues/189)
* Searches that depend on server support: [#191](https://github.com/UPM-NTHC/ph-ereferral/issues/191)
* Notifications beyond polling: [#193](https://github.com/UPM-NTHC/ph-ereferral/issues/193)

