# Example Back Referral Bundle — DRSTMH → KHC - PH eReferral Implementation Guide v0.2.0

## Example Bundle: Example Back Referral Bundle — DRSTMH → KHC



## Resource Content

```json
{
  "resourceType" : "Bundle",
  "id" : "ExampleERefBackReferralBundle",
  "type" : "transaction",
  "timestamp" : "2026-06-24T10:30:00+08:00",
  "entry" : [{
    "fullUrl" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542",
    "resource" : {
      "resourceType" : "Patient",
      "id" : "ExampleERefPatient",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-patient"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Patient_ExampleERefPatient\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Patient ExampleERefPatient</b></p><a name=\"ExampleERefPatient\"> </a><a name=\"hcExampleERefPatient\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-patient.html\">PH eReferral Patient</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Record is active\">Active:</td><td>true</td><td style=\"background-color: #f3f5da\" title=\"Known Marital status of Patient\">Marital Status:</td><td colspan=\"3\"><span title=\"Codes:{http://terminology.hl7.org/CodeSystem/v3-MaritalStatus M}\">Married</span></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Other Id (see the one above)\">Other Id:</td><td colspan=\"3\"><a href=\"https://build.fhir.org/ig/UPM-NTHC/ph-core/NamingSystem-PhilSysIDNS.html\" title=\"The National ID Number issued to all Filipino citizens and resident aliens in the Philippines, as part of the Philippine Identification System (PhilSys) program.\">PhilSysID</a>/7731-0812-4491-0326</td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Ways to contact the Patient\">Contact Detail</td><td colspan=\"3\"><ul><li><a href=\"tel:+63-919-876-5432\">+63-919-876-5432</a></li><li>Area 4, Barangay Mabuhay 5600 PH (home)</li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Nominated Contact: Husband\">Husband:</td><td colspan=\"3\"><ul><li>Roberto Reyes (Official)</li></ul></td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "http://philhealth.gov.ph/fhir/Identifier/philhealth-id",
        "value" : "78-658064775-3"
      },
      {
        "system" : "http://philsys.gov.ph/fhir/Identifier/philsys-id",
        "value" : "7731-0812-4491-0326"
      }],
      "active" : true,
      "name" : [{
        "use" : "official",
        "family" : "Reyes",
        "given" : ["Ana", "Luisa"]
      }],
      "telecom" : [{
        "system" : "phone",
        "value" : "+63-919-876-5432",
        "use" : "mobile"
      }],
      "gender" : "female",
      "birthDate" : "1988-03-12",
      "address" : [{
        "extension" : [{
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/region",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600000000",
            "display" : "Region VI (Western Visayas)"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/province",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600400000",
            "display" : "Aklan"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/city-municipality",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600407000",
            "display" : "Kalibo"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/barangay",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600407013",
            "display" : "Poblacion"
          }
        }],
        "use" : "home",
        "line" : ["Area 4, Barangay Mabuhay"],
        "postalCode" : "5600",
        "country" : "PH"
      }],
      "maritalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v3-MaritalStatus",
          "code" : "M",
          "display" : "Married"
        }]
      },
      "contact" : [{
        "relationship" : [{
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v3-RoleCode",
            "code" : "HUSB",
            "display" : "Husband"
          }]
        }],
        "name" : {
          "use" : "official",
          "family" : "Reyes",
          "given" : ["Roberto"]
        }
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "Patient?identifier=http://philsys.gov.ph/fhir/Identifier/philsys-id|7731-0812-4491-0326"
    }
  },
  {
    "fullUrl" : "urn:uuid:af76fd20-1a44-4ca5-a2c9-7f6fa37a9c2b",
    "resource" : {
      "resourceType" : "Practitioner",
      "id" : "ExampleERefPractitionerAttending",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-practitioner"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Practitioner_ExampleERefPractitionerAttending\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Practitioner ExampleERefPractitionerAttending</b></p><a name=\"ExampleERefPractitionerAttending\"> </a><a name=\"hcExampleERefPractitionerAttending\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"https://build.fhir.org/ig/UPM-NTHC/ph-core/StructureDefinition-ph-core-practitioner.html\">PH Core Practitioner</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Teresa Santos (official) (https://www.prc.gov.ph#6123457)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Certification, licensure, or training pertaining to the provision of care\">Qualification:</td><td colspan=\"3\"><span title=\"Codes:{https://fhir.doh.gov.ph/phcore/CodeSystem/prc 2200}\">Physician</span><ul><li>Identifier: <code>https://www.prc.gov.ph</code>/6123457</li></ul></td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://www.prc.gov.ph",
        "value" : "6123457"
      }],
      "name" : [{
        "use" : "official",
        "family" : "Santos",
        "given" : ["Teresa"],
        "prefix" : ["Dr."]
      }],
      "qualification" : [{
        "identifier" : [{
          "system" : "https://www.prc.gov.ph",
          "value" : "6123457"
        }],
        "code" : {
          "coding" : [{
            "system" : "https://fhir.doh.gov.ph/phcore/CodeSystem/prc",
            "code" : "2200",
            "display" : "Physician"
          }]
        }
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "Practitioner?identifier=https://www.prc.gov.ph|6123457"
    }
  },
  {
    "fullUrl" : "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "ExampleERefOrganizationKaliboHC",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_ExampleERefOrganizationKaliboHC\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Organization ExampleERefOrganizationKaliboHC</b></p><a name=\"ExampleERefOrganizationKaliboHC\"> </a><a name=\"hcExampleERefOrganizationKaliboHC\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"https://build.fhir.org/ig/UPM-NTHC/ph-core/StructureDefinition-ph-core-organization.html\">PH Core Organization</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Kalibo Health Center (https://nhfr.doh.gov.ph/#3056)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Ids (see the one above)\">Other Ids:</td><td colspan=\"3\"><ul><li><code>https://fhir.doh.gov.ph/phcore/Identifier/hcpn-code</code>/Aklan HCPN</li><li><code>http://nhdr.gov.ph/fhir/Identifier/philhealthaccreditationnumber</code>/P06003056</li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Ways to contact the organization\">Contact Detail</td><td colspan=\"3\"><ul><li>ph: (043) 756-2233(Work)</li><li>Mabini Street 5600 PH (work)</li></ul></td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://nhfr.doh.gov.ph/",
        "value" : "3056"
      },
      {
        "system" : "https://fhir.doh.gov.ph/phcore/Identifier/hcpn-code",
        "value" : "Aklan HCPN"
      },
      {
        "system" : "http://nhdr.gov.ph/fhir/Identifier/philhealthaccreditationnumber",
        "value" : "P06003056"
      }],
      "name" : "Kalibo Health Center",
      "telecom" : [{
        "system" : "phone",
        "value" : "(043) 756-2233",
        "use" : "work"
      }],
      "address" : [{
        "extension" : [{
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/region",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600000000",
            "display" : "Region VI (Western Visayas)"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/province",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600400000",
            "display" : "Aklan"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/city-municipality",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600407000",
            "display" : "Kalibo"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/barangay",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600407013",
            "display" : "Poblacion"
          }
        }],
        "use" : "work",
        "line" : ["Mabini Street"],
        "postalCode" : "5600",
        "country" : "PH"
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "Organization?identifier=https://nhfr.doh.gov.ph/|3056"
    }
  },
  {
    "fullUrl" : "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126",
    "resource" : {
      "resourceType" : "Organization",
      "id" : "ExampleERefOrganizationDRSTMH",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-organization"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Organization_ExampleERefOrganizationDRSTMH\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Organization ExampleERefOrganizationDRSTMH</b></p><a name=\"ExampleERefOrganizationDRSTMH\"> </a><a name=\"hcExampleERefOrganizationDRSTMH\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"https://build.fhir.org/ig/UPM-NTHC/ph-core/StructureDefinition-ph-core-organization.html\">PH Core Organization</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"Other Ids (see the one above)\">Other Ids:</td><td colspan=\"3\"><ul><li><code>https://fhir.doh.gov.ph/phcore/Identifier/hcpn-code</code>/Aklan HCPN</li><li><code>http://nhdr.gov.ph/fhir/Identifier/philhealthaccreditationnumber</code>/H06000513</li></ul></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Ways to contact the organization\">Contact Detail</td><td colspan=\"3\"><ul><li>ph: (043) 756-3124(Work)</li><li>National Highway 5600 PH (work)</li></ul></td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://nhfr.doh.gov.ph/",
        "value" : "513"
      },
      {
        "system" : "https://fhir.doh.gov.ph/phcore/Identifier/hcpn-code",
        "value" : "Aklan HCPN"
      },
      {
        "system" : "http://nhdr.gov.ph/fhir/Identifier/philhealthaccreditationnumber",
        "value" : "H06000513"
      }],
      "name" : "Dr. Rafael S. Tumbokon Memorial Hospital",
      "telecom" : [{
        "system" : "phone",
        "value" : "(043) 756-3124",
        "use" : "work"
      }],
      "address" : [{
        "extension" : [{
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/region",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600000000",
            "display" : "Region VI (Western Visayas)"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/province",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600400000",
            "display" : "Aklan"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/city-municipality",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600407000",
            "display" : "Kalibo"
          }
        },
        {
          "url" : "https://fhir.doh.gov.ph/phcore/StructureDefinition/barangay",
          "valueCoding" : {
            "system" : "https://psa.gov.ph/classification/psgc",
            "code" : "0600407013",
            "display" : "Poblacion"
          }
        }],
        "use" : "work",
        "line" : ["National Highway"],
        "postalCode" : "5600",
        "country" : "PH"
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "Organization?identifier=https://nhfr.doh.gov.ph/|513"
    }
  },
  {
    "fullUrl" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b",
    "resource" : {
      "resourceType" : "PractitionerRole",
      "id" : "ExampleERefPractitionerRoleAttending",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-practitioner-role"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"PractitionerRole_ExampleERefPractitionerRoleAttending\"> </a><p class=\"res-header-id\"><b>Generated Narrative: PractitionerRole ExampleERefPractitionerRoleAttending</b></p><a name=\"ExampleERefPractitionerRoleAttending\"> </a><a name=\"hcExampleERefPractitionerRoleAttending\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-practitioner-role.html\">PH eReferral PractitionerRole</a></p></div><p style=\"border: 1px #661aff solid; background-color: #e6e6ff; padding: 10px;\">Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)</p><hr/><table class=\"grid\"><tr><td style=\"background-color: #f3f5da\" title=\"The practitioner who is able to provide the services in this role\">Practitioner:</td><td colspan=\"3\"><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-af76fd20-1a44-4ca5-a2c9-7f6fa37a9c2b\">Teresa Santos (official) (https://www.prc.gov.ph#6123457)</a></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"The organization where the practitioner performs the roles\">Organization:</td><td colspan=\"3\"><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-8c97c63e-4dbf-45d5-894e-f671e385a126\">Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513)</a></td></tr><tr><td style=\"background-color: #f3f5da\" title=\"Roles which this practitioner is authorized to perform for the organization\">Role:</td><td colspan=\"3\"><span title=\"Codes:{http://snomed.info/sct 158965000}\">Medical practitioner</span></td></tr></table></div>"
      },
      "identifier" : [{
        "system" : "https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role",
        "value" : "513-6123457"
      }],
      "practitioner" : {
        "reference" : "urn:uuid:af76fd20-1a44-4ca5-a2c9-7f6fa37a9c2b"
      },
      "organization" : {
        "reference" : "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
      },
      "code" : [{
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "158965000",
          "display" : "Medical practitioner"
        }]
      }]
    },
    "request" : {
      "method" : "PUT",
      "url" : "PractitionerRole?identifier=https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role|513-6123457"
    }
  },
  {
    "fullUrl" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a",
    "resource" : {
      "resourceType" : "Encounter",
      "id" : "ExampleERefBackReferralEncounter",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-back-referral-encounter"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Encounter_ExampleERefBackReferralEncounter\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Encounter ExampleERefBackReferralEncounter</b></p><a name=\"ExampleERefBackReferralEncounter\"> </a><a name=\"hcExampleERefBackReferralEncounter\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-back-referral-encounter.html\">PH eReferral Back Referral Encounter</a></p></div><p><b>status</b>: Finished</p><p><b>class</b>: <a href=\"http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActCode.html#v3-ActCode-IMP\">ActCode: IMP</a> (inpatient encounter)</p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>basedOn</b>: <a href=\"ServiceRequest-ExampleERefServiceRequest.html\">ServiceRequest: identifier = https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/3056/service-request#REF-2026-000123; requisition = urn:oid:1.2.840.113619.21.1.2#REF-2026-001234; status = active; intent = order; category = Emergency; occurrence[x] = 2026-06-18 08:30:00+0800; authoredOn = 2026-06-18 08:30:00+0800; reasonCode = Severe pre-eclampsia requiring IV antihypertensive, seizure prophylaxis, and maternal-fetal monitoring; note = Ana Reyes, 38-year-old G2P1, 32 weeks AOG. BP 180/110 mmHg with severe headache, dizziness, and blurring of vision. Proteinuria 3+. Referred for urgent management of severe pre-eclampsia.</a></p><h3>Participants</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Type</b></td><td><b>Individual</b></td></tr><tr><td style=\"display: none\">*</td><td><span title=\"Codes:{http://terminology.hl7.org/CodeSystem/v3-ParticipationType ATND}\">attender</span></td><td><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b\">Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)</a></td></tr></table><p><b>period</b>: 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</p><p><b>serviceProvider</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-8c97c63e-4dbf-45d5-894e-f671e385a126\">Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513)</a></p></div>"
      },
      "status" : "finished",
      "class" : {
        "system" : "http://terminology.hl7.org/CodeSystem/v3-ActCode",
        "code" : "IMP",
        "display" : "inpatient encounter"
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "basedOn" : [{
        "reference" : "ServiceRequest/ExampleERefServiceRequest"
      }],
      "participant" : [{
        "type" : [{
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/v3-ParticipationType",
            "code" : "ATND",
            "display" : "attender"
          }]
        }],
        "individual" : {
          "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
        }
      }],
      "period" : {
        "start" : "2026-06-18T11:00:00+08:00",
        "end" : "2026-06-24T10:00:00+08:00"
      },
      "serviceProvider" : {
        "reference" : "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "Encounter"
    }
  },
  {
    "fullUrl" : "urn:uuid:bd89856b-cdfe-401b-a0f9-e574bdeaa5c0",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "ExampleERefBackReferralInitialImpression",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-condition"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_ExampleERefBackReferralInitialImpression\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition ExampleERefBackReferralInitialImpression</b></p><a name=\"ExampleERefBackReferralInitialImpression\"> </a><a name=\"hcExampleERefBackReferralInitialImpression\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-condition.html\">PH eReferral Condition</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>verificationStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-ver-status provisional}\">Provisional</span></p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-category encounter-diagnosis}\">Encounter Diagnosis</span></p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 398254007}\">Severe pre-eclampsia, 32 weeks AOG, G2P1</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>encounter</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p><p><b>recordedDate</b>: 2026-06-18 11:30:00+0800</p></div>"
      },
      "clinicalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
          "code" : "active"
        }]
      },
      "verificationStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
          "code" : "provisional",
          "display" : "Provisional"
        }]
      },
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
          "code" : "encounter-diagnosis",
          "display" : "Encounter Diagnosis"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "398254007",
          "display" : "Pre-eclampsia"
        }],
        "text" : "Severe pre-eclampsia, 32 weeks AOG, G2P1"
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "encounter" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "recordedDate" : "2026-06-18T11:30:00+08:00"
    },
    "request" : {
      "method" : "POST",
      "url" : "Condition"
    }
  },
  {
    "fullUrl" : "urn:uuid:2ce01785-7686-473d-ac6a-13cd58bc6edd",
    "resource" : {
      "resourceType" : "Condition",
      "id" : "ExampleERefBackReferralFinalDiagnosis",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-condition"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Condition_ExampleERefBackReferralFinalDiagnosis\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Condition ExampleERefBackReferralFinalDiagnosis</b></p><a name=\"ExampleERefBackReferralFinalDiagnosis\"> </a><a name=\"hcExampleERefBackReferralFinalDiagnosis\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-condition.html\">PH eReferral Condition</a></p></div><p><b>clinicalStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-clinical active}\">Active</span></p><p><b>verificationStatus</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-ver-status confirmed}\">Confirmed</span></p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/condition-category encounter-diagnosis}\">Encounter Diagnosis</span></p><p><b>code</b>: <span title=\"Codes:{http://hl7.org/fhir/sid/icd-10 O14.1}, {http://snomed.info/sct 46764007}\">O14.1 Severe pre-eclampsia, delivered by emergency cesarean section at 32 weeks AOG</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>encounter</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p><p><b>recordedDate</b>: 2026-06-24 09:30:00+0800</p></div>"
      },
      "clinicalStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-clinical",
          "code" : "active"
        }]
      },
      "verificationStatus" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-ver-status",
          "code" : "confirmed",
          "display" : "Confirmed"
        }]
      },
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/condition-category",
          "code" : "encounter-diagnosis",
          "display" : "Encounter Diagnosis"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://hl7.org/fhir/sid/icd-10",
          "code" : "O14.1",
          "display" : "Severe pre-eclampsia"
        },
        {
          "system" : "http://snomed.info/sct",
          "code" : "46764007",
          "display" : "Severe pre-eclampsia"
        }],
        "text" : "O14.1 Severe pre-eclampsia, delivered by emergency cesarean section at 32 weeks AOG"
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "encounter" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "recordedDate" : "2026-06-24T09:30:00+08:00"
    },
    "request" : {
      "method" : "POST",
      "url" : "Condition"
    }
  },
  {
    "fullUrl" : "urn:uuid:ada613d3-7cce-432d-9cc6-9c6519eb7b42",
    "resource" : {
      "resourceType" : "Observation",
      "id" : "ExampleERefBackReferralPhysicalExam",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-observation"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Observation_ExampleERefBackReferralPhysicalExam\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Observation ExampleERefBackReferralPhysicalExam</b></p><a name=\"ExampleERefBackReferralPhysicalExam\"> </a><a name=\"hcExampleERefBackReferralPhysicalExam\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-observation.html\">PH eReferral Observation</a></p></div><p><b>status</b>: Final</p><p><b>category</b>: <span title=\"Codes:{http://terminology.hl7.org/CodeSystem/observation-category exam}\">Exam</span></p><p><b>code</b>: <span title=\"Codes:{http://loinc.org 10210-3}\">Physical findings of General status Narrative</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>encounter</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p><p><b>effective</b>: 2026-06-24 08:00:00+0800</p><p><b>performer</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b\">Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)</a></p><p><b>value</b>: Conscious, coherent, ambulatory. BP 130/85 mmHg, HR 84/min, RR 18/min, afebrile. No headache or visual disturbance. Uterus well contracted. Cesarean wound clean and dry. No edema.</p></div>"
      },
      "status" : "final",
      "category" : [{
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
          "code" : "exam",
          "display" : "Exam"
        }]
      }],
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "10210-3",
          "display" : "Physical findings of General status Narrative"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "encounter" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "effectiveDateTime" : "2026-06-24T08:00:00+08:00",
      "performer" : [{
        "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
      }],
      "valueString" : "Conscious, coherent, ambulatory. BP 130/85 mmHg, HR 84/min, RR 18/min, afebrile. No headache or visual disturbance. Uterus well contracted. Cesarean wound clean and dry. No edema."
    },
    "request" : {
      "method" : "POST",
      "url" : "Observation"
    }
  },
  {
    "fullUrl" : "urn:uuid:648f36aa-9cb2-4da3-80eb-5900116dde81",
    "resource" : {
      "resourceType" : "Procedure",
      "id" : "ExampleERefBackReferralProcedure",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-procedure"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Procedure_ExampleERefBackReferralProcedure\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Procedure ExampleERefBackReferralProcedure</b></p><a name=\"ExampleERefBackReferralProcedure\"> </a><a name=\"hcExampleERefBackReferralProcedure\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-procedure.html\">PH eReferral Procedure</a></p></div><p><b>status</b>: Completed</p><p><b>code</b>: <span title=\"Codes:{http://snomed.info/sct 274130007}\">Emergency cesarean section</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>encounter</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p><p><b>performed</b>: 2026-06-19 14:00:00+0800</p><p><b>note</b>: </p><blockquote><div><p>Magnesium sulfate seizure prophylaxis for 24 hours, IV hydralazine for BP control, betamethasone for fetal lung maturity. Emergency cesarean section on 19 June 2026 at 32 weeks AOG; live preterm baby admitted to NICU. Postpartum BP controlled on oral methyldopa.</p>\n</div></blockquote></div>"
      },
      "status" : "completed",
      "code" : {
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "274130007",
          "display" : "Emergency cesarean section"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "encounter" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "performedDateTime" : "2026-06-19T14:00:00+08:00",
      "note" : [{
        "text" : "Magnesium sulfate seizure prophylaxis for 24 hours, IV hydralazine for BP control, betamethasone for fetal lung maturity. Emergency cesarean section on 19 June 2026 at 32 weeks AOG; live preterm baby admitted to NICU. Postpartum BP controlled on oral methyldopa."
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Procedure"
    }
  },
  {
    "fullUrl" : "urn:uuid:8b0d2b42-3821-4f75-9854-a2b10498bfa3",
    "resource" : {
      "resourceType" : "DiagnosticReport",
      "id" : "ExampleERefBackReferralDiagnosticReport",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-diagnostic-report"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"DiagnosticReport_ExampleERefBackReferralDiagnosticReport\"> </a><p class=\"res-header-id\"><b>Generated Narrative: DiagnosticReport ExampleERefBackReferralDiagnosticReport</b></p><a name=\"ExampleERefBackReferralDiagnosticReport\"> </a><a name=\"hcExampleERefBackReferralDiagnosticReport\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-diagnostic-report.html\">PH eReferral DiagnosticReport</a></p></div><h2><span title=\"Codes:{http://loinc.org 58410-2}\">CBC panel - Blood by Automated count</span> </h2><table class=\"grid\"><tr><td>Subject</td><td>Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</td></tr><tr><td>Relevant Time</td><td>2026-06-23 06:00:00+0800</td></tr><tr><td>Presented Form</td><td> application/pdf: JVBERi0xLjQKJSBFeGFtcGxlIENCQyBy...</td></tr></table><p><b>Report Details</b></p><p>Hemoglobin 105 g/L, platelets 182 x10^9/L. Mild postpartum anemia; platelets normal.</p></div>"
      },
      "status" : "final",
      "code" : {
        "coding" : [{
          "system" : "http://loinc.org",
          "code" : "58410-2",
          "display" : "CBC panel - Blood by Automated count"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "encounter" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "effectiveDateTime" : "2026-06-23T06:00:00+08:00",
      "conclusion" : "Hemoglobin 105 g/L, platelets 182 x10^9/L. Mild postpartum anemia; platelets normal.",
      "presentedForm" : [{
        "contentType" : "application/pdf",
        "data" : "JVBERi0xLjQKJSBFeGFtcGxlIENCQyByZXBvcnQK",
        "title" : "CBC Results — DRSTMH, 23 June 2026"
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "DiagnosticReport"
    }
  },
  {
    "fullUrl" : "urn:uuid:6cb96424-180d-47b3-9d18-e0a34ef2e762",
    "resource" : {
      "resourceType" : "MedicationRequest",
      "id" : "ExampleERefDischargeMedicationMethyldopa",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-medication-request"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationRequest_ExampleERefDischargeMedicationMethyldopa\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationRequest ExampleERefDischargeMedicationMethyldopa</b></p><a name=\"ExampleERefDischargeMedicationMethyldopa\"> </a><a name=\"hcExampleERefDischargeMedicationMethyldopa\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-medication-request.html\">PH eReferral MedicationRequest</a></p></div><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><p><b>medication</b>: <span title=\"Codes:\">Methyldopa 250 mg tablet, oral</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>encounter</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p><p><b>authoredOn</b>: 2026-06-24 09:45:00+0800</p><p><b>requester</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b\">Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)</a></p><h3>DosageInstructions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Text</b></td><td><b>PatientInstruction</b></td></tr><tr><td style=\"display: none\">*</td><td>250 mg by mouth every 8 hours</td><td>Take 1 tablet three times a day. Do not stop unless told by your doctor at the health center.</td></tr></table></div>"
      },
      "status" : "active",
      "intent" : "order",
      "medicationCodeableConcept" : {
        "text" : "Methyldopa 250 mg tablet, oral"
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "encounter" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "authoredOn" : "2026-06-24T09:45:00+08:00",
      "requester" : {
        "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
      },
      "dosageInstruction" : [{
        "text" : "250 mg by mouth every 8 hours",
        "patientInstruction" : "Take 1 tablet three times a day. Do not stop unless told by your doctor at the health center."
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "MedicationRequest"
    }
  },
  {
    "fullUrl" : "urn:uuid:932277b6-8fdd-49fa-aa4a-651490f5e1f0",
    "resource" : {
      "resourceType" : "MedicationRequest",
      "id" : "ExampleERefDischargeMedicationFerrousSulfate",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-medication-request"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationRequest_ExampleERefDischargeMedicationFerrousSulfate\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationRequest ExampleERefDischargeMedicationFerrousSulfate</b></p><a name=\"ExampleERefDischargeMedicationFerrousSulfate\"> </a><a name=\"hcExampleERefDischargeMedicationFerrousSulfate\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-medication-request.html\">PH eReferral MedicationRequest</a></p></div><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><p><b>medication</b>: <span title=\"Codes:\">Ferrous sulfate 325 mg tablet, oral</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>encounter</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p><p><b>authoredOn</b>: 2026-06-24 09:45:00+0800</p><p><b>requester</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b\">Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)</a></p><h3>DosageInstructions</h3><table class=\"grid\"><tr><td style=\"display: none\">-</td><td><b>Text</b></td><td><b>PatientInstruction</b></td></tr><tr><td style=\"display: none\">*</td><td>325 mg by mouth once a day</td><td>Take 1 tablet once a day after breakfast for 3 months.</td></tr></table></div>"
      },
      "status" : "active",
      "intent" : "order",
      "medicationCodeableConcept" : {
        "text" : "Ferrous sulfate 325 mg tablet, oral"
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "encounter" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "authoredOn" : "2026-06-24T09:45:00+08:00",
      "requester" : {
        "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
      },
      "dosageInstruction" : [{
        "text" : "325 mg by mouth once a day",
        "patientInstruction" : "Take 1 tablet once a day after breakfast for 3 months."
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "MedicationRequest"
    }
  },
  {
    "fullUrl" : "urn:uuid:27f134dc-11d3-48e3-bd83-56b751d8144e",
    "resource" : {
      "resourceType" : "MedicationStatement",
      "id" : "ExampleERefTreatmentRegimenAntihypertensive",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-medication-statement"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationStatement_ExampleERefTreatmentRegimenAntihypertensive\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationStatement ExampleERefTreatmentRegimenAntihypertensive</b></p><a name=\"ExampleERefTreatmentRegimenAntihypertensive\"> </a><a name=\"hcExampleERefTreatmentRegimenAntihypertensive\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-medication-statement.html\">PH eReferral MedicationStatement</a></p></div><p><b>status</b>: Active</p><p><b>medication</b>: <span title=\"Codes:\">Methyldopa 250 mg three times a day (postpartum antihypertensive regimen)</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>context</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p><p><b>effective</b>: 2026-06-19 --&gt; (ongoing)</p></div>"
      },
      "status" : "active",
      "medicationCodeableConcept" : {
        "text" : "Methyldopa 250 mg three times a day (postpartum antihypertensive regimen)"
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "context" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "effectivePeriod" : {
        "start" : "2026-06-19"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "MedicationStatement"
    }
  },
  {
    "fullUrl" : "urn:uuid:a163b82d-ba20-440f-a316-ee51f19b84bc",
    "resource" : {
      "resourceType" : "MedicationStatement",
      "id" : "ExampleERefTreatmentNotGivenCalcium",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-medication-statement"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"MedicationStatement_ExampleERefTreatmentNotGivenCalcium\"> </a><p class=\"res-header-id\"><b>Generated Narrative: MedicationStatement ExampleERefTreatmentNotGivenCalcium</b></p><a name=\"ExampleERefTreatmentNotGivenCalcium\"> </a><a name=\"hcExampleERefTreatmentNotGivenCalcium\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-medication-statement.html\">PH eReferral MedicationStatement</a></p></div><p><b>status</b>: Not Taken</p><p><b>statusReason</b>: <span title=\"Codes:\">Held while on magnesium sulfate and nothing by mouth before surgery. Resume at the health center if still indicated.</span></p><p><b>medication</b>: <span title=\"Codes:\">Calcium carbonate 500 mg three times a day</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>context</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p></div>"
      },
      "status" : "not-taken",
      "statusReason" : [{
        "text" : "Held while on magnesium sulfate and nothing by mouth before surgery. Resume at the health center if still indicated."
      }],
      "medicationCodeableConcept" : {
        "text" : "Calcium carbonate 500 mg three times a day"
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "context" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "MedicationStatement"
    }
  },
  {
    "fullUrl" : "urn:uuid:ee086ca2-8d1d-46aa-a594-3a232a706970",
    "resource" : {
      "resourceType" : "ServiceRequest",
      "id" : "ExampleERefBackReferralServiceRequest",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-back-referral-service-request"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"ServiceRequest_ExampleERefBackReferralServiceRequest\"> </a><p class=\"res-header-id\"><b>Generated Narrative: ServiceRequest ExampleERefBackReferralServiceRequest</b></p><a name=\"ExampleERefBackReferralServiceRequest\"> </a><a name=\"hcExampleERefBackReferralServiceRequest\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-back-referral-service-request.html\">PH eReferral Back Referral ServiceRequest</a></p></div><p><b>identifier</b>: <code>https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/service-request</code>/REF-2026-000124</p><p><b>basedOn</b>: <a href=\"ServiceRequest-ExampleERefServiceRequest.html\">ServiceRequest: identifier = https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/3056/service-request#REF-2026-000123; requisition = urn:oid:1.2.840.113619.21.1.2#REF-2026-001234; status = active; intent = order; category = Emergency; occurrence[x] = 2026-06-18 08:30:00+0800; authoredOn = 2026-06-18 08:30:00+0800; reasonCode = Severe pre-eclampsia requiring IV antihypertensive, seizure prophylaxis, and maternal-fetal monitoring; note = Ana Reyes, 38-year-old G2P1, 32 weeks AOG. BP 180/110 mmHg with severe headache, dizziness, and blurring of vision. Proteinuria 3+. Referred for urgent management of severe pre-eclampsia.</a></p><p><b>status</b>: Active</p><p><b>intent</b>: Order</p><p><b>category</b>: <span title=\"Codes:{http://snomed.info/sct 440655000}\">Outpatient</span></p><p><b>priority</b>: Routine</p><p><b>code</b>: <span title=\"Codes:{https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow back-referral}\">Back referral</span></p><p><b>subject</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>encounter</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-51f71c33-07d3-4f96-98cb-8ad15703ad8a\">Encounter: status = finished; class = inpatient encounter (ActCode#IMP); period = 2026-06-18 11:00:00+0800 --&gt; 2026-06-24 10:00:00+0800</a></p><p><b>authoredOn</b>: 2026-06-24 10:30:00+0800</p><p><b>requester</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b\">Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)</a></p><p><b>performer</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-a038f451-6557-4b01-b05c-aa4ff967545b\">Kalibo Health Center (https://nhfr.doh.gov.ph/#3056)</a></p><p><b>reasonCode</b>: <span title=\"Codes:{http://snomed.info/sct 11429006}\">Postpartum follow-up of severe pre-eclampsia</span></p><p><b>reasonReference</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-2ce01785-7686-473d-ac6a-13cd58bc6edd\">Condition O14.1 Severe pre-eclampsia, delivered by emergency cesarean section at 32 weeks AOG</a></p><p><b>supportingInfo</b>: </p><ul><li><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-ada613d3-7cce-432d-9cc6-9c6519eb7b42\">Observation Physical findings of General status Narrative</a></li><li><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-bd89856b-cdfe-401b-a0f9-e574bdeaa5c0\">Condition Severe pre-eclampsia, 32 weeks AOG, G2P1</a></li><li><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-648f36aa-9cb2-4da3-80eb-5900116dde81\">Procedure Emergency cesarean section</a></li><li><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-8b0d2b42-3821-4f75-9854-a2b10498bfa3\">Diagnostic Report for 'CBC panel - Blood by Automated count' for '-&gt;Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)'</a></li><li><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-6cb96424-180d-47b3-9d18-e0a34ef2e762\">MedicationRequest: status = active; intent = order; medication[x] = Methyldopa 250 mg tablet, oral; authoredOn = 2026-06-24 09:45:00+0800</a></li><li><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-932277b6-8fdd-49fa-aa4a-651490f5e1f0\">MedicationRequest: status = active; intent = order; medication[x] = Ferrous sulfate 325 mg tablet, oral; authoredOn = 2026-06-24 09:45:00+0800</a></li><li><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-27f134dc-11d3-48e3-bd83-56b751d8144e\">MedicationStatement: status = active; medication[x] = Methyldopa 250 mg three times a day (postpartum antihypertensive regimen); effective[x] = 2026-06-19 --&gt; (ongoing)</a></li><li><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-a163b82d-ba20-440f-a316-ee51f19b84bc\">MedicationStatement: status = not-taken; statusReason = Held while on magnesium sulfate and nothing by mouth before surgery. Resume at the health center if still indicated.; medication[x] = Calcium carbonate 500 mg three times a day</a></li></ul><p><b>note</b>: </p><blockquote><div><p>Baby remains in the DRSTMH NICU. Mother counselled on family planning and breastfeeding.</p>\n</div></blockquote><p><b>patientInstruction</b>: Recommendations: Monitor BP twice a week; refer back if BP is 160/110 mmHg or higher. Continue methyldopa and ferrous sulfate.\nHome instructions: Keep the wound clean and dry. Return right away for severe headache, blurred vision, seizures, or heavy bleeding.\nFollow-up visit date: 2026-07-01.\nFollow-up facility: Kalibo Health Center (NHFR 3056).</p></div>"
      },
      "identifier" : [{
        "system" : "https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/service-request",
        "value" : "REF-2026-000124"
      }],
      "basedOn" : [{
        "reference" : "ServiceRequest/ExampleERefServiceRequest"
      }],
      "status" : "active",
      "intent" : "order",
      "category" : [{
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "440655000",
          "display" : "Outpatient environment"
        }],
        "text" : "Outpatient"
      }],
      "priority" : "routine",
      "code" : {
        "coding" : [{
          "system" : "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow",
          "code" : "back-referral",
          "display" : "Back referral"
        }]
      },
      "subject" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "encounter" : {
        "reference" : "urn:uuid:51f71c33-07d3-4f96-98cb-8ad15703ad8a"
      },
      "authoredOn" : "2026-06-24T10:30:00+08:00",
      "requester" : {
        "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
      },
      "performer" : [{
        "reference" : "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"
      }],
      "reasonCode" : [{
        "coding" : [{
          "system" : "http://snomed.info/sct",
          "code" : "11429006",
          "display" : "Consultation"
        }],
        "text" : "Postpartum follow-up of severe pre-eclampsia"
      }],
      "reasonReference" : [{
        "reference" : "urn:uuid:2ce01785-7686-473d-ac6a-13cd58bc6edd"
      }],
      "supportingInfo" : [{
        "reference" : "urn:uuid:ada613d3-7cce-432d-9cc6-9c6519eb7b42"
      },
      {
        "reference" : "urn:uuid:bd89856b-cdfe-401b-a0f9-e574bdeaa5c0"
      },
      {
        "reference" : "urn:uuid:648f36aa-9cb2-4da3-80eb-5900116dde81"
      },
      {
        "reference" : "urn:uuid:8b0d2b42-3821-4f75-9854-a2b10498bfa3"
      },
      {
        "reference" : "urn:uuid:6cb96424-180d-47b3-9d18-e0a34ef2e762"
      },
      {
        "reference" : "urn:uuid:932277b6-8fdd-49fa-aa4a-651490f5e1f0"
      },
      {
        "reference" : "urn:uuid:27f134dc-11d3-48e3-bd83-56b751d8144e"
      },
      {
        "reference" : "urn:uuid:a163b82d-ba20-440f-a316-ee51f19b84bc"
      }],
      "note" : [{
        "text" : "Baby remains in the DRSTMH NICU. Mother counselled on family planning and breastfeeding."
      }],
      "patientInstruction" : "Recommendations: Monitor BP twice a week; refer back if BP is 160/110 mmHg or higher. Continue methyldopa and ferrous sulfate.\nHome instructions: Keep the wound clean and dry. Return right away for severe headache, blurred vision, seizures, or heavy bleeding.\nFollow-up visit date: 2026-07-01.\nFollow-up facility: Kalibo Health Center (NHFR 3056)."
    },
    "request" : {
      "method" : "POST",
      "url" : "ServiceRequest",
      "ifNoneExist" : "identifier=https://fhir.doh.gov.ph/pheref/Identifier/nhfr-scoped/513/service-request|REF-2026-000124"
    }
  },
  {
    "fullUrl" : "urn:uuid:87bedcd1-2528-43c5-aa14-fb82802574dd",
    "resource" : {
      "resourceType" : "Task",
      "id" : "ExampleERefBackReferralTaskRequested",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-task"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Task_ExampleERefBackReferralTaskRequested\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Task ExampleERefBackReferralTaskRequested</b></p><a name=\"ExampleERefBackReferralTaskRequested\"> </a><a name=\"hcExampleERefBackReferralTaskRequested\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-task.html\">PH eReferral Task</a></p></div><p><b>status</b>: Requested</p><p><b>intent</b>: order</p><p><b>code</b>: <span title=\"Codes:{https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow back-referral}\">Back referral</span></p><p><b>focus</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-ee086ca2-8d1d-46aa-a594-3a232a706970\">ServiceRequest Back referral</a></p><p><b>for</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-d7e33c3b-e90b-464e-a5eb-a92f60c71542\">Ana Luisa Reyes (official) Female, DoB: 1988-03-12 ( http://philhealth.gov.ph/fhir/Identifier/philhealth-id#PhilHealthID#78-658064775-3)</a></p><p><b>authoredOn</b>: 2026-06-24 10:30:00+0800</p><p><b>lastModified</b>: 2026-06-24 10:30:00+0800</p><p><b>requester</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b\">Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)</a></p><p><b>owner</b>: <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-a038f451-6557-4b01-b05c-aa4ff967545b\">Kalibo Health Center (https://nhfr.doh.gov.ph/#3056)</a></p></div>"
      },
      "status" : "requested",
      "intent" : "order",
      "code" : {
        "coding" : [{
          "system" : "https://fhir.doh.gov.ph/pheref/CodeSystem/ereferral-workflow",
          "code" : "back-referral",
          "display" : "Back referral"
        }]
      },
      "focus" : {
        "reference" : "urn:uuid:ee086ca2-8d1d-46aa-a594-3a232a706970"
      },
      "for" : {
        "reference" : "urn:uuid:d7e33c3b-e90b-464e-a5eb-a92f60c71542"
      },
      "authoredOn" : "2026-06-24T10:30:00+08:00",
      "lastModified" : "2026-06-24T10:30:00+08:00",
      "requester" : {
        "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
      },
      "owner" : {
        "reference" : "urn:uuid:a038f451-6557-4b01-b05c-aa4ff967545b"
      }
    },
    "request" : {
      "method" : "POST",
      "url" : "Task"
    }
  },
  {
    "fullUrl" : "urn:uuid:db836657-f2d5-4123-bb33-b42b563143f3",
    "resource" : {
      "resourceType" : "Provenance",
      "id" : "ExampleERefBackReferralProvenance",
      "meta" : {
        "profile" : ["https://fhir.doh.gov.ph/pheref/StructureDefinition/ereferral-provenance"]
      },
      "text" : {
        "status" : "generated",
        "div" : "<div xmlns=\"http://www.w3.org/1999/xhtml\"><a name=\"Provenance_ExampleERefBackReferralProvenance\"> </a><p class=\"res-header-id\"><b>Generated Narrative: Provenance ExampleERefBackReferralProvenance</b></p><a name=\"ExampleERefBackReferralProvenance\"> </a><a name=\"hcExampleERefBackReferralProvenance\"> </a><div style=\"display: inline-block; background-color: #fbffeb; padding: 6px; margin: 4px; border: 1px solid #8da1b4; border-radius: 5px; line-height: 60%\"><p style=\"margin-bottom: 0px\"/><p style=\"margin-bottom: 0px\">Profile: <a href=\"StructureDefinition-ereferral-provenance.html\">PH eReferral Provenance</a></p></div><p>Provenance for <a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-ee086ca2-8d1d-46aa-a594-3a232a706970\">ServiceRequest Back referral</a></p><p>Summary</p><table class=\"grid\"><tr><td>Recorded</td><td>2026-06-24 10:30:00+0800</td></tr><tr><td>Activity</td><td><span title=\"Codes:{http://terminology.hl7.org/CodeSystem/v3-DataOperation CREATE}\">create</span></td></tr></table><p><b>Agents</b></p><table class=\"grid\"><tr><td><b>Type</b></td><td><b>who</b></td><td><b>On Behalf Of</b></td></tr><tr><td><span title=\"Codes:{http://terminology.hl7.org/CodeSystem/provenance-participant-type author}\">Author</span></td><td><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-35108c5e-43c7-478c-bc84-eda21924947b\">Teresa Santos (official) (https://www.prc.gov.ph#6123457): Medical practitioner at Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513) (https://fhir.doh.gov.ph/pheref/Identifier/practitioner-role#513-6123457)</a></td><td><a href=\"Bundle-ExampleERefBackReferralBundle.html#urn-uuid-8c97c63e-4dbf-45d5-894e-f671e385a126\">Dr. Rafael S. Tumbokon Memorial Hospital (https://nhfr.doh.gov.ph/#513)</a></td></tr></table></div>"
      },
      "target" : [{
        "reference" : "urn:uuid:ee086ca2-8d1d-46aa-a594-3a232a706970"
      }],
      "recorded" : "2026-06-24T10:30:00+08:00",
      "activity" : {
        "coding" : [{
          "system" : "http://terminology.hl7.org/CodeSystem/v3-DataOperation",
          "code" : "CREATE",
          "display" : "create"
        }]
      },
      "agent" : [{
        "type" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/provenance-participant-type",
            "code" : "author",
            "display" : "Author"
          }]
        },
        "who" : {
          "reference" : "urn:uuid:35108c5e-43c7-478c-bc84-eda21924947b"
        },
        "onBehalfOf" : {
          "reference" : "urn:uuid:8c97c63e-4dbf-45d5-894e-f671e385a126"
        }
      }]
    },
    "request" : {
      "method" : "POST",
      "url" : "Provenance"
    }
  }]
}

```
