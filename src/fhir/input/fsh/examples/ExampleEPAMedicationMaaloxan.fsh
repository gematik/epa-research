// Full Maaloxan EPAMedication — pre-redaction reference.
Instance: ExampleEPAMedicationMaaloxan
InstanceOf: EPAMedication
Usage: #example
Description: "Full Maaloxan EPAMedication — pre-redaction reference."

// meta.source names the originating system and is therefore redacted.
* meta.source = "https://apotheke.example/fhir"
* meta.versionId = "1"
* meta.lastUpdated = "2025-10-29T14:30:00+01:00"

* implicitRules = "https://apotheke.example/fhir/implicit-rules"
* language = #de-DE

// The narrative restates redacted content and is therefore redacted as a whole.
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\" lang=\"de-DE\" xml:lang=\"de-DE\">Maaloxan® 25 mVal Sodbrennen Kautabletten Lemon, Sanofi-Aventis Deutschland GmbH, Charge LOT-2024-A0042</div>"

// Explicitly defined extension slices are copied; others are filtered out.
* extension[rxPrescriptionProcessIdentifier].valueIdentifier.system = "https://gematik.de/fhir/epa-medication/sid/rx-prescription-process-identifier"
* extension[rxPrescriptionProcessIdentifier].valueIdentifier.value = "160.100.000.000.011.09_20250906"
* identifier[EPAMedicationUniqueIdentifier].value = "6E36794F8327D7B96B74DC7E29FFCB49CC2CD859EBB58251DC1FB4456BEF92A9"
* identifier[RxOriginatorProcessIdentifier].value = "59b9fa64-4ca1-4bd2-8388-652d0fec32b2_160.100.000.000.011.09"

* extension[isVaccine].valueBoolean = false
* extension[drugCategory].valueCoding.system = "https://gematik.de/fhir/epa-medication/CodeSystem/epa-drug-category-cs"
* extension[drugCategory].valueCoding.code = #00
* extension[normSizeCode].valueCode = #N1
* extension[type].valueCoding.system = "http://snomed.info/sct"
* extension[type].valueCoding.code = #781405001
* extension[type].valueCoding.display = "Medicinal product package"
* extension[packaging].valueString = "Packung mit 30 Kautabletten"
* extension[manufacturingInstructions].valueString = "Bei Raumtemperatur trocken lagern."

// Upstream EPAMedication slices code.coding into pzn / atc-de / ask —
// reference each by its slice name.
* code.coding[pzn].code = #9717395
* code.coding[pzn].display = "Maaloxan® 25 mVal Sodbrennen Kautabletten Lemon"

* code.coding[atc-de].version = "2024"
* code.coding[atc-de].code = #A02AD10
* code.coding[atc-de].display = "Aluminiumoxid in Kombination mit Magnesiumhydroxid"

* code.coding[ask].code = #02250
* code.coding[ask].display = "Magnesiumhydroxid"

* code.text = "Maaloxan® 25 mVal Sodbrennen Kautabletten Lemon"

* status = #active

* manufacturer.display = "Sanofi-Aventis Deutschland GmbH"
* manufacturer.identifier.system = "https://hersteller.example/sid/anbieternummer"
* manufacturer.identifier.value = "10178"

* form.coding[+].system = "https://fhir.kbv.de/CodeSystem/KBV_CS_SFHIR_KBV_DARREICHUNGSFORM"
* form.coding[=].code = #KTA
* form.coding[=].display = "Kautabletten"
// EDQM coding — released like the KBV one.
* form.coding[+].system = "http://standardterms.edqm.eu"
* form.coding[=].code = #10219000
* form.coding[=].display = "Chewable tablet"
// A code system the AG Pseudonymisierung does not name; the closed slicing removes it.
* form.coding[+].system = "http://snomed.info/sct"
* form.coding[=].code = #66076007
* form.coding[=].display = "Chewable tablet"
* form.text = "Kautabletten, vor dem Schlucken gut zerkauen"

* amount.numerator.value = 30
* amount.numerator.unit = "Tabletten"
* amount.numerator.system = "http://unitsofmeasure.org"
* amount.numerator.code = #{Tabletten}
* amount.denominator.value = 1
* amount.denominator.unit = "Package"
* amount.denominator.system = "http://unitsofmeasure.org"
* amount.denominator.code = #{Package}

// Ingredient 1: Magnesiumhydroxid
* ingredient[+].itemCodeableConcept.coding[+].system = "http://fhir.de/CodeSystem/ask"
* ingredient[=].itemCodeableConcept.coding[=].code = #2250
* ingredient[=].itemCodeableConcept.coding[=].display = "Magnesiumhydroxid"
* ingredient[=].itemCodeableConcept.coding[+].system = "http://fhir.de/CodeSystem/bfarm/atc"
* ingredient[=].itemCodeableConcept.coding[=].version = "2024"
* ingredient[=].itemCodeableConcept.coding[=].code = #A02AA04
* ingredient[=].itemCodeableConcept.coding[=].display = "Magnesiumhydroxid"
* ingredient[=].itemCodeableConcept.text = "Magnesiumhydroxid 400 mg"
* ingredient[=].isActive = true
* ingredient[=].strength.numerator.value = 400
* ingredient[=].strength.numerator.unit = "milligramm"
* ingredient[=].strength.numerator.system = "http://unitsofmeasure.org"
* ingredient[=].strength.numerator.code = #mg
* ingredient[=].strength.denominator.value = 1
* ingredient[=].strength.denominator.unit = "Tabletten"
* ingredient[=].strength.denominator.system = "http://unitsofmeasure.org"
* ingredient[=].strength.denominator.code = #{Tabletten}

// Ingredient 2: Algeldrat
* ingredient[+].itemCodeableConcept.coding[+].system = "http://fhir.de/CodeSystem/ask"
* ingredient[=].itemCodeableConcept.coding[=].code = #01253
* ingredient[=].itemCodeableConcept.coding[=].display = "Algeldrat"
* ingredient[=].itemCodeableConcept.coding[+].system = "http://fhir.de/CodeSystem/bfarm/atc"
* ingredient[=].itemCodeableConcept.coding[=].version = "2024"
* ingredient[=].itemCodeableConcept.coding[=].code = #A02AB01
* ingredient[=].itemCodeableConcept.coding[=].display = "Aluminiumhydroxid"
* ingredient[=].itemCodeableConcept.text = "Algeldrat 400 mg"
* ingredient[=].strength.numerator.value = 400
* ingredient[=].strength.numerator.unit = "milligramm"
* ingredient[=].strength.numerator.system = "http://unitsofmeasure.org"
* ingredient[=].strength.numerator.code = #mg
* ingredient[=].strength.denominator.value = 1
* ingredient[=].strength.denominator.unit = "Tabletten"
* ingredient[=].strength.denominator.system = "http://unitsofmeasure.org"
* ingredient[=].strength.denominator.code = #{Tabletten}

* batch.lotNumber = "LOT-2024-A0042"
* batch.expirationDate = "2026-12-31"
