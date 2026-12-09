Profile: EPAResearchMedication
Id: epa-research-medication
Parent: Medication
Title: "Medication-Profil für ePA-Forschungsdaten"
Description: "Pseudonymisiertes Gegenstück zu EPAMedication für den ePA-Forschungsdatensatz. Übernommen werden nur die von der AG Pseudonymisierung zur Ausleitung freigegebenen Elemente, Kodierungen nur aus den freigegebenen CodeSystems; alle übrigen Elemente und nicht deklarierte Extensions werden entfernt."

* insert ProfileMetadata

* meta 0..0
  * insert PrivacyLabelRedact

* implicitRules 0..0
  * insert PrivacyLabelRedact

* language 0..0
  * insert PrivacyLabelRedact

* text 0..0
  * insert PrivacyLabelRedact

* identifier 0..0
  * insert PrivacyLabelRedact

* status 0..0
  * insert PrivacyLabelRedact

* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #closed
* code.coding contains pzn 0..* and ask 0..*
* code.coding[pzn].system = "http://fhir.de/CodeSystem/ifa/pzn"
* code.coding[ask].system = "http://fhir.de/CodeSystem/ask"

* code.text 0..0
  * insert PrivacyLabelRedact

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

* batch.expirationDate 0..0
  * insert PrivacyLabelRedact

* extension contains
  EPAMedicationTypeExtension named type 0..1 MS
