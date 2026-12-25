Profile: ERefServiceRequest
Parent: ERefServiceRequestBase
Id: ereferral-service-request
Title: "PH eReferral ServiceRequest"
Description: "Profile for ServiceRequest resource in the Philippine eReferral context. This profile defines the core referral request structure for referring patients between healthcare facilities."

// The constraints are in ERefServiceRequestBase. This profile adds the forward referral obligations.
* requester insert ObligationRequired
* relevantHistory insert ObligationOptional
* performer insert ObligationOptional
* authoredOn insert ObligationOptional
* category insert ObligationOptional
* intent insert ObligationOptional
* occurrence[x] insert ObligationOptional
* reasonCode insert ObligationOptional
* reasonReference insert ObligationOptional
* subject insert ObligationOptional
* encounter insert ObligationOptional
* note insert ObligationOptional
