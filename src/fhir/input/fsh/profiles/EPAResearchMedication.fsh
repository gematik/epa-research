Profile: EPAResearchMedication
Id: epa-research-medication
Parent: Medication
Title: "Medication-Profil für ePA-Forschungsdaten"
Description: "Pseudonymisiertes Gegenstück zu EPAMedication für den ePA-Forschungsdatensatz. Übernommen werden nur die von der AG Pseudonymisierung zur Ausleitung freigegebenen Elemente; Kodierungen nur aus den freigegebenen CodeSystems; alle übrigen Elemente werden entfernt; nur explizit deklarierte Extensions werden aus der Quellinstanz übernommen."

* insert Meta
* insert MetaSourceProfile

// Only elements the AG Pseudonymisierung marked for export are passed on; every other element is removed.
* implicitRules 0..0
  * insert PrivacyLabelRedact

* language 0..0
  * insert PrivacyLabelRedact

// The narrative repeats the content of the resource in free text, including what is redacted below.
* text 0..0
  * insert PrivacyLabelRedact

// Business identifiers such as the E-Rezept-ID or the record-wide medication hash link back to the source data.
* identifier 0..0
  * insert PrivacyLabelRedact

// only Medication's status is 0..1 and can be redacted to absence
* status 0..0
  * insert PrivacyLabelRedact

// Codings are released for the code systems the AG Pseudonymisierung names only. The slicing is closed,
// so a coding of any other code system, ATC among them, is removed.
* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #closed
* code.coding contains pzn 0..* and ask 0..*
* code.coding[pzn].system = "http://fhir.de/CodeSystem/ifa/pzn"
* code.coding[ask].system = "http://fhir.de/CodeSystem/ask"

* code.text 0..0
  * insert PrivacyLabelRedact

// Released references carry the link only; an identifier next to it would be a business key of the target.
* manufacturer.identifier 0..0
  * insert PrivacyLabelRedact

* ingredient.itemReference.identifier 0..0
  * insert PrivacyLabelRedact

* form.coding ^slicing.discriminator.type = #value
* form.coding ^slicing.discriminator.path = "system"
* form.coding ^slicing.rules = #closed
* form.coding contains edqm 0..* and kbvDarreichungsform 0..*
* form.coding[edqm].system = "http://standardterms.edqm.eu"
* form.coding[kbvDarreichungsform].system = "https://fhir.kbv.de/CodeSystem/KBV_CS_SFHIR_KBV_DARREICHUNGSFORM"

* form.text 0..0
  * insert PrivacyLabelRedact

* ingredient.isActive 0..0
  * insert PrivacyLabelRedact

* ingredient.itemCodeableConcept.coding ^slicing.discriminator.type = #value
* ingredient.itemCodeableConcept.coding ^slicing.discriminator.path = "system"
* ingredient.itemCodeableConcept.coding ^slicing.rules = #closed
* ingredient.itemCodeableConcept.coding contains ask 0..* and pzn 0..*
* ingredient.itemCodeableConcept.coding[ask].system = "http://fhir.de/CodeSystem/ask"
* ingredient.itemCodeableConcept.coding[pzn].system = "http://fhir.de/CodeSystem/ifa/pzn"

* ingredient.itemCodeableConcept.text 0..0
  * insert PrivacyLabelRedact

// batch is released for the lot number only.
* batch.expirationDate 0..0
  * insert PrivacyLabelRedact

// Explicitly defined extension slices are copied; others are filtered out.
// Of the extensions only type is released by the AG Pseudonymisierung.
* extension contains
  EPAMedicationTypeExtension named type 0..1 MS
