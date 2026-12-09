Profile: EPAResearchMedicationDispense
Id: epa-research-medication-dispense
Parent: MedicationDispense
Title: "MedicationDispense-Profil für ePA-Forschungsdaten"
Description: "Pseudonymisiertes Gegenstück zu EPAMedicationDispense für den ePA-Forschungsdatensatz. Übernommen werden nur die von der AG Pseudonymisierung zur Ausleitung freigegebenen Elemente, dazu subject pseudonymisiert und status als Platzhalter; alle übrigen Elemente und nicht deklarierte Extensions werden entfernt."

* insert ProfileMetadata

* meta 0..0
  * insert PrivacyLabelRedact

* implicitRules 0..0
  * insert PrivacyLabelRedact

* language 0..0
  * insert PrivacyLabelRedact

* text 0..0
  * insert PrivacyLabelRedact

* contained 0..0
  * insert PrivacyLabelRedact

* identifier 0..0
  * insert PrivacyLabelRedact

* partOf 0..0
  * insert PrivacyLabelRedact

* status = #unknown
  * insert PrivacyLabelAnonymizeCode(unknown)

* statusReason[x] 0..0
  * insert PrivacyLabelRedact

* category 0..0
  * insert PrivacyLabelRedact

* medicationCodeableConcept 0..0
  * insert PrivacyLabelRedact

* medicationReference.identifier 0..0
  * insert PrivacyLabelRedact

* subject
  * insert PrivacyLabelPseudonymize
* subject.identifier only EPAResearchJobNumberIdentifier
* subject.display 0..0
  * insert PrivacyLabelRedact

* context 0..0
  * insert PrivacyLabelRedact

* supportingInformation 0..0
  * insert PrivacyLabelRedact

* performer 0..0
  * insert PrivacyLabelRedact

* location 0..0
  * insert PrivacyLabelRedact

* authorizingPrescription.identifier 0..0
  * insert PrivacyLabelRedact

* type 0..0
  * insert PrivacyLabelRedact

* quantity 0..0
  * insert PrivacyLabelRedact

* daysSupply 0..0
  * insert PrivacyLabelRedact

* whenPrepared 0..0
  * insert PrivacyLabelRedact

* destination 0..0
  * insert PrivacyLabelRedact

* receiver 0..0
  * insert PrivacyLabelRedact

* note 0..0
  * insert PrivacyLabelRedact

* dosageInstruction.text 0..0
  * insert PrivacyLabelRedact

* dosageInstruction.patientInstruction 0..0
  * insert PrivacyLabelRedact

* substitution.type 0..0
  * insert PrivacyLabelRedact

* substitution.reason 0..0
  * insert PrivacyLabelRedact

* substitution.responsibleParty 0..0
  * insert PrivacyLabelRedact

* detectedIssue 0..0
  * insert PrivacyLabelRedact

* eventHistory 0..0
  * insert PrivacyLabelRedact
