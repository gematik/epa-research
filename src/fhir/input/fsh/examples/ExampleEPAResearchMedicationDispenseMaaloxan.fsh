// Redacted version of full EPA MedicationDispense
Instance: ExampleEPAResearchMedicationDispenseMaaloxan
InstanceOf: EPAResearchMedicationDispense
Usage: #example
Description: "Maaloxan MedicationDispense after EPAResearchMedicationDispense redaction rules."

* meta.tag[TagSourceProfile].code = #"https://gematik.de/fhir/epa-medication/StructureDefinition/epa-medication-dispense"
* meta.security = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#PSEUDED "pseudonymized"

* status = #unknown

* medicationReference = Reference(ExampleEPAResearchMedicationMaaloxan)

* subject.identifier.value = "PSEUDO-X110411319-9F2C"

* whenHandedOver = "2025-10-29"

* substitution.wasSubstituted = true
