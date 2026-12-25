// RuleSets for CapabilityStatement instances.
// {exp} is a conformance verb: SHALL, SHOULD, MAY, SHOULD-NOT.
// Documentation text is passed in [[double brackets]] so commas and parentheses need no escaping.

RuleSet: CapExpectation(path, exp)
* {path}.extension[+].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* {path}.extension[=].valueCode = #{exp}

// Start a new resource entry. Follow with the RuleSets below, which add to this entry.
RuleSet: CapResource(type, exp, doc)
* rest[0].resource[+].type = #{type}
* insert CapExpectation(rest[0].resource[=], {exp})
* rest[0].resource[=].documentation = {doc}

RuleSet: CapSupportedProfile(profile, exp)
* rest[0].resource[=].supportedProfile[+] = Canonical({profile})
* insert CapExpectation(rest[0].resource[=].supportedProfile[=], {exp})

RuleSet: CapInteraction(code, exp, doc)
* rest[0].resource[=].interaction[+].code = #{code}
* insert CapExpectation(rest[0].resource[=].interaction[=], {exp})
* rest[0].resource[=].interaction[=].documentation = {doc}

RuleSet: CapSearchParam(name, type, definition, exp, doc)
* rest[0].resource[=].searchParam[+].name = "{name}"
* insert CapExpectation(rest[0].resource[=].searchParam[=], {exp})
* rest[0].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/{definition}"
* rest[0].resource[=].searchParam[=].type = #{type}
* rest[0].resource[=].searchParam[=].documentation = {doc}

RuleSet: CapInclude(value, exp)
* rest[0].resource[=].searchInclude[+] = "{value}"
* insert CapExpectation(rest[0].resource[=].searchInclude[=], {exp})

RuleSet: CapRevInclude(value, exp)
* rest[0].resource[=].searchRevInclude[+] = "{value}"
* insert CapExpectation(rest[0].resource[=].searchRevInclude[=], {exp})

RuleSet: CapConditionalCreate(exp)
* rest[0].resource[=].conditionalCreate = true
* insert CapExpectation(rest[0].resource[=].conditionalCreate, {exp})

RuleSet: CapConditionalUpdate(exp)
* rest[0].resource[=].conditionalUpdate = true
* insert CapExpectation(rest[0].resource[=].conditionalUpdate, {exp})
