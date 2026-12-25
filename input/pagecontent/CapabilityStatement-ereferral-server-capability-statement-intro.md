### Draft for team review

This is a first draft of what a FHIR server needs to support for PH eReferral v0.2. It collects the interactions, queries and transaction Bundles already shown in this guide. It is not yet an agreed conformance requirement.

- **SHOULD** marks what the example Bundles use, what the [minimum by-hand test](connectathon-readiness.html) needs, or what the guide tells implementers to use.
- **MAY** marks example searches and optional behavior.
- **SHALL** is not used. The source pages are informative, so the team needs to decide which items become mandatory.

### Who uses what

<div class="ph-table" markdown="1">

| Facility role | Interactions on the server |
| --- | --- |
| Referring facility | Sends the forward referral Bundle, checks `ServiceRequest?identifier=` before resending, and follows the Task by `focus`. |
| Receiving facility | Finds Tasks by `owner` and `status`, updates the Task with `PUT`, and sends the back referral Bundle. |
| Destination facility | Finds the back referral by `based-on`, or its Task by `code` and `owner`, and updates that Task to `received`. |

</div>

See [Capturing Referral State](referral-state.html) for the full queries and update steps. One server statement covers all three roles. Separate statements for sending and receiving systems are not drafted, because the guide does not define client requirements for them.

### Relationship to PH Core

This draft does not import or instantiate the [PH Core server CapabilityStatement](https://build.fhir.org/ig/UPM-NTHC/ph-core/CapabilityStatement-PHCoreServerCapabilityStatement.html). PH Core requires version-aware updates wherever a server supports update, and conditional create wherever it supports create. For Task, both are still open questions in this guide.

### Not decided yet

<div class="ph-table" markdown="1">

| Topic | Status |
| --- | --- |
| Authentication and required headers | Open in [#192](https://github.com/UPM-NTHC/ph-ereferral/issues/192). |
| Notification beyond polling (subscriptions) | Open in [#193](https://github.com/UPM-NTHC/ph-ereferral/issues/193). |
| Concurrent Task updates (`If-Match`) | Open in [#186](https://github.com/UPM-NTHC/ph-ereferral/issues/186). |
| Duplicate Task on resend | Open in [#184](https://github.com/UPM-NTHC/ph-ereferral/issues/184). |
| Updating ServiceRequest at the end of a referral | Open in [#187](https://github.com/UPM-NTHC/ph-ereferral/issues/187). |
| `_include=ServiceRequest:supporting-info` | Not listed. FHIR R4 defines no `supporting-info` search parameter for ServiceRequest. See [#191](https://github.com/UPM-NTHC/ph-ereferral/issues/191). |

</div>
