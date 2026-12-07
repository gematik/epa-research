// Redacted version of full EPA Medication
Instance: ExampleEPAResearchMedicationMaaloxan
InstanceOf: EPAResearchMedication
Usage: #example
Description: "Maaloxan after EPAResearchMedication redaction rules."

* meta.tag[TagSourceProfile].code = #"https://gematik.de/fhir/epa-medication/StructureDefinition/epa-medication"
* meta.security = http://terminology.hl7.org/CodeSystem/v3-ObservationValue#PSEUDED "pseudonymized"

// Explicitly defined extension slices are copied; others are filtered out.
* extension[type].valueCoding.system = "http://snomed.info/sct"
* extension[type].valueCoding.code = #781405001
* extension[type].valueCoding.display = "Medicinal product package"

// status is 0..1 upstream and therefore redacted to absence.

// Only the PZN and ASK codings fit the closed slicing; the ATC-DE coding and code.text are redacted.
* code.coding[pzn].code = #9717395
* code.coding[pzn].display = "Maaloxan® 25 mVal Sodbrennen Kautabletten Lemon"

* code.coding[ask].code = #02250
* code.coding[ask].display = "Magnesiumhydroxid"

* manufacturer.display = "Sanofi-Aventis Deutschland GmbH"

* form.coding[kbvDarreichungsform].code = #KTA
* form.coding[kbvDarreichungsform].display = "Kautabletten"

* form.coding[edqm].code = #10219000
* form.coding[edqm].display = "Chewable tablet"

* amount.numerator.value = 30
* amount.numerator.unit = "Tabletten"
* amount.numerator.system = "http://unitsofmeasure.org"
* amount.numerator.code = #{Tabletten}
* amount.denominator.value = 1
* amount.denominator.unit = "Package"
* amount.denominator.system = "http://unitsofmeasure.org"
* amount.denominator.code = #{Package}

// Ingredient 1: Magnesiumhydroxid — ASK coding kept, ATC-DE coding and text removed
* ingredient[+].itemCodeableConcept.coding[ask].code = #2250
* ingredient[=].itemCodeableConcept.coding[ask].display = "Magnesiumhydroxid"
* ingredient[=].strength.numerator.value = 400
* ingredient[=].strength.numerator.unit = "milligramm"
* ingredient[=].strength.numerator.system = "http://unitsofmeasure.org"
* ingredient[=].strength.numerator.code = #mg
* ingredient[=].strength.denominator.value = 1
* ingredient[=].strength.denominator.unit = "Tabletten"
* ingredient[=].strength.denominator.system = "http://unitsofmeasure.org"
* ingredient[=].strength.denominator.code = #{Tabletten}

// Ingredient 2: Algeldrat — ASK coding kept, ATC-DE coding and text removed
* ingredient[+].itemCodeableConcept.coding[ask].code = #01253
* ingredient[=].itemCodeableConcept.coding[ask].display = "Algeldrat"
* ingredient[=].strength.numerator.value = 400
* ingredient[=].strength.numerator.unit = "milligramm"
* ingredient[=].strength.numerator.system = "http://unitsofmeasure.org"
* ingredient[=].strength.numerator.code = #mg
* ingredient[=].strength.denominator.value = 1
* ingredient[=].strength.denominator.unit = "Tabletten"
* ingredient[=].strength.denominator.system = "http://unitsofmeasure.org"
* ingredient[=].strength.denominator.code = #{Tabletten}

* batch.lotNumber = "LOT-2024-A0042"
