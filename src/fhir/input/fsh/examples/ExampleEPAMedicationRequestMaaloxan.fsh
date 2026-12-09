Instance: ExampleEPAMedicationRequestMaaloxan
InstanceOf: EPAMedicationRequest
Usage: #example
Description: "Full Maaloxan MedicationRequest — pre-redaction reference."

* meta.profile = "https://gematik.de/fhir/epa-medication/StructureDefinition/epa-medication-request"
* meta.source = "https://praxis-mustermann.example/fhir"
* meta.versionId = "3"
* meta.lastUpdated = "2025-09-06T10:15:00+02:00"
* meta.tag[+] = https://praxis-mustermann.example/fhir/tags#intern
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N "normal"

* implicitRules = "https://praxis-mustermann.example/fhir/implicit-rules"
* language = #de-DE

* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"de-DE\" xml:lang=\"de-DE\">Verordnung Maaloxan für X110411319 durch Dr. Max Manfred Mustermann: Morgens 1 Tablette einnehmen</div>"

* extension[multiplePrescription].extension[indicator].valueBoolean = true
* extension[multiplePrescription].extension[counter].valueRatio.numerator.value = 1
* extension[multiplePrescription].extension[counter].valueRatio.denominator.value = 4
* extension[multiplePrescription].extension[period].valuePeriod.start = "2025-09-06"
* extension[multiplePrescription].extension[period].valuePeriod.end = "2025-12-06"
* extension[multiplePrescription].extension[id].valueIdentifier.system = "urn:ietf:rfc:3986"
* extension[multiplePrescription].extension[id].valueIdentifier.value = "urn:uuid:24e2e10d-e962-4d1c-be4f-8760e690a5f0"
* extension[isBvg].valueBoolean = false
* extension[renderedDosageInstruction].valueMarkdown = "1-0-0-0 Stück"
* extension[generatedDosageInstructionsMeta]
  * extension[algorithmVersion].valueString = "1.0.1"
  * extension[language].valueCode = #de-DE

* identifier[RxPrescriptionProcessIdentifier].value = "160.100.000.000.011.09_20250906"
* identifier[RxOriginatorProcessIdentifier].value = "59b9fa64-4ca1-4bd2-8388-652d0fec32b2_160.100.000.000.011.09"

* status = #stopped
* statusReason = http://terminology.hl7.org/CodeSystem/medicationrequest-status-reason#altchoice "Try another treatment first"
* intent = #filler-order
* category = http://terminology.hl7.org/CodeSystem/medicationrequest-category#community "Community"
* priority = #routine
* doNotPerform = false
* reportedBoolean = false

* medicationReference = Reference(ExampleEPAMedicationMaaloxan)
* medicationReference.identifier.system = "https://gematik.de/fhir/epa-medication/sid/epa-medication-unique-identifier"
* medicationReference.identifier.value = "6E36794F8327D7B96B74DC7E29FFCB49CC2CD859EBB58251DC1FB4456BEF92A9"

* subject.reference = "Patient/12c0c2a4-71a2-4d49-9e6f-9b7a3b4f0d11"
* subject.identifier.system = "http://fhir.de/sid/gkv/kvid-10"
* subject.identifier.value = "X110411319"
* subject.display = "Erika Mustermann"

* encounter.display = "Behandlung Praxis Dr. Mustermann am 06.09.2025"
* supportingInformation.display = "Laborbefund vom 01.09.2025"

* authoredOn = "2025-09-06"

* requester.reference = "PractitionerRole/73a551f8-d8cd-4b44-823d-ab5f8aeab1aa"
* requester.display = "Dr. Max Manfred Mustermann / Praxis Dr. med. Max Mustermann"

* performer.display = "Pflegedienst Sonnenschein"
* performerType.text = "Pflegefachkraft"

* recorder.display = "Dr. Max Manfred Mustermann"

* reasonCode = http://fhir.de/CodeSystem/bfarm/icd-10-gm#K21.9 "Gastroösophageale Refluxkrankheit ohne Ösophagitis"
* reasonReference.display = "Refluxkrankheit, Diagnose vom 06.09.2025"
* instantiatesCanonical = "https://leitlinien.example/fhir/PlanDefinition/sodbrennen"
* instantiatesUri = "https://leitlinien.example/sodbrennen"
* basedOn.display = "Medikationsplan vom 01.09.2025"
* groupIdentifier.system = "https://praxis-mustermann.example/sid/verordnungsgruppe"
* groupIdentifier.value = "VG-2025-0906-01"
* courseOfTherapyType = http://terminology.hl7.org/CodeSystem/medicationrequest-course-of-therapy#continuous "Continuous long term therapy"
* insurance.display = "AOK Nordost"

* dosageInstruction.text = "Morgens 1 Tablette einnehmen"
* dosageInstruction.timing.repeat
  * frequency = 1
  * period = 1
  * periodUnit = #d
  * when = #MORN
* dosageInstruction.doseAndRate.doseQuantity.value = 1
* dosageInstruction.doseAndRate.doseQuantity.unit = "Stück"
* dosageInstruction.doseAndRate.doseQuantity.system = "https://fhir.kbv.de/CodeSystem/KBV_CS_SFHIR_BMP_DOSIEREINHEIT"
* dosageInstruction.doseAndRate.doseQuantity.code = #1

* dispenseRequest.quantity.value = 1
* dispenseRequest.quantity.unit = "Packung"
* dispenseRequest.expectedSupplyDuration.value = 28
* dispenseRequest.expectedSupplyDuration.unit = "Tage"
* dispenseRequest.expectedSupplyDuration.system = "http://unitsofmeasure.org"
* dispenseRequest.expectedSupplyDuration.code = #d
* dispenseRequest.performer.display = "gematik Apotheke"
* dispenseRequest.initialFill.quantity.value = 1
* dispenseRequest.initialFill.quantity.unit = "Packung"
* dispenseRequest.dispenseInterval.value = 28
* dispenseRequest.dispenseInterval.unit = "Tage"
* dispenseRequest.dispenseInterval.system = "http://unitsofmeasure.org"
* dispenseRequest.dispenseInterval.code = #d
* dispenseRequest.validityPeriod.start = "2025-09-06"
* dispenseRequest.validityPeriod.end = "2025-12-06"
* dispenseRequest.numberOfRepeatsAllowed = 3

* substitution.allowedBoolean = true
* substitution.reason = http://terminology.hl7.org/CodeSystem/v3-ActReason#CT "continuing therapy"

* priorPrescription.display = "Verordnung Maaloxan vom 06.06.2025"
* detectedIssue.display = "Hinweis auf Wechselwirkung"
* eventHistory.display = "Statusänderung am 06.09.2025"

* note.text = "Verträglichkeitstest erforderlich."
