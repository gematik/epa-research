Instance: ExampleEPAResearchMedicationDispenseMaaloxan
InstanceOf: EPAResearchMedicationDispense
Usage: #example
Description: "Maaloxan MedicationDispense after EPAResearchMedicationDispense redaction rules."

* status = #unknown

* medicationReference = Reference(ExampleEPAResearchMedicationMaaloxan)

* subject.identifier.value = "PSEUDO-X110411319-9F2C"

* authorizingPrescription = Reference(ExampleEPAResearchMedicationRequestMaaloxan)

* whenHandedOver = "2025-10-29"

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
