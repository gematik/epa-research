Instance: ExampleEPAMedicationDispenseMaaloxan
InstanceOf: EPAMedicationDispense
Usage: #example
Description: "Full Maaloxan MedicationDispense — pre-redaction reference."

* meta.profile = "https://gematik.de/fhir/epa-medication/StructureDefinition/epa-medication-dispense"
* meta.source = "https://apotheke.example/fhir"
* meta.versionId = "1"
* meta.lastUpdated = "2025-10-29T14:30:00+01:00"
* meta.tag[+] = https://apotheke.example/fhir/tags#intern
* meta.security[+] = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#N "normal"

* implicitRules = "https://apotheke.example/fhir/implicit-rules"
* language = #de-DE

* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"de-DE\" xml:lang=\"de-DE\">Abgabe Maaloxan an X110411319 durch gematik Apotheke: Morgens 1 Tablette einnehmen, mit etwas Wasser.</div>"

* extension[rxPrescriptionProcessIdentifier].valueIdentifier.value = "160.100.000.000.011.09_20250906"
* extension[renderedDosageInstruction].valueMarkdown = "Morgens 1 Tablette einnehmen, mit etwas Wasser."
* extension[generatedDosageInstructionsMeta]
  * extension[algorithmVersion].valueString = "1.0.1"
  * extension[language].valueCode = #de-DE

* identifier[RxOriginatorProcessIdentifier].value = "3a534e48-80e8-4bbb-a19e-43e83d6f3a3e_160.100.000.000.011.09"

* partOf.display = "Botendienst vom 29.10.2025"

* status = #completed
* statusReasonCodeableConcept.text = "Teillieferung, Rest folgt"
* category.text = "ambulante Abgabe"

* medicationReference = Reference(ExampleEPAMedicationMaaloxan)
* medicationReference.identifier.system = "https://gematik.de/fhir/epa-medication/sid/epa-medication-unique-identifier"
* medicationReference.identifier.value = "6E36794F8327D7B96B74DC7E29FFCB49CC2CD859EBB58251DC1FB4456BEF92A9"

* subject.reference = "Patient/12c0c2a4-71a2-4d49-9e6f-9b7a3b4f0d11"
* subject.identifier.system = "http://fhir.de/sid/gkv/kvid-10"
* subject.identifier.value = "X110411319"
* subject.display = "Erika Mustermann"

* context.display = "Beratungsgespräch in der Apotheke am 29.10.2025"
* supportingInformation.display = "Medikationsanalyse vom 15.10.2025"

* performer.actor.reference = "Organization/151f1697-7512-4e21-9466-1b75207475d8"
* performer.actor.identifier
  * type.coding.system = "http://terminology.hl7.org/CodeSystem/v2-0203"
  * type.coding.code = #PRN
  * type.coding.display = "Provider number"
  * system = "https://gematik.de/fhir/sid/telematik-id"
  * value = "9-2.58.00000023"
* performer.actor.display = "gematik Apotheke"

* location.display = "gematik Apotheke, Rosenthaler Straße 30, 10178 Berlin"

* authorizingPrescription = Reference(ExampleEPAMedicationRequestMaaloxan)
* authorizingPrescription.identifier.system = "https://gematik.de/fhir/epa-medication/sid/rx-prescription-process-identifier"
* authorizingPrescription.identifier.value = "160.100.000.000.011.09_20250906"

* quantity.value = 1
* quantity.unit = "Packung"

* type.text = "Erstabgabe"
* daysSupply.value = 30
* daysSupply.unit = "Tage"
* daysSupply.system = "http://unitsofmeasure.org"
* daysSupply.code = #d
* whenPrepared = "2025-10-28"

* whenHandedOver = "2025-10-29"

* destination.display = "Musterstraße 1, 10117 Berlin"
* receiver.display = "Erika Mustermann (Angehörige)"

* note.text = "Abholung durch Angehörige, Botendienst abgelehnt."

* dosageInstruction.text = "Morgens 1 Tablette einnehmen, mit etwas Wasser."
* dosageInstruction.timing.repeat
  * frequency = 1
  * period = 1
  * periodUnit = #d
  * when = #MORN
* dosageInstruction.doseAndRate.doseQuantity.value = 1
* dosageInstruction.doseAndRate.doseQuantity.unit = "Stück"
* dosageInstruction.doseAndRate.doseQuantity.system = "https://fhir.kbv.de/CodeSystem/KBV_CS_SFHIR_BMP_DOSIEREINHEIT"
* dosageInstruction.doseAndRate.doseQuantity.code = #1

* substitution.wasSubstituted = true
* substitution.type = http://terminology.hl7.org/CodeSystem/v3-substanceAdminSubstitution#G "generic composition"
* substitution.reason = http://terminology.hl7.org/CodeSystem/v3-ActReason#OS "out of stock"
* substitution.responsibleParty.display = "Apothekerin Dr. Petra Beispiel"

* detectedIssue.display = "Hinweis auf Doppelverordnung"
* eventHistory.display = "Statusänderung am 29.10.2025"
