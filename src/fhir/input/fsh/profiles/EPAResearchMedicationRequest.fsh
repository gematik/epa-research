Profile: EPAResearchMedicationRequest
Id: epa-research-medication-request
Parent: MedicationRequest
Title: "MedicationRequest-Profil für ePA-Forschungsdaten"
Description: "Pseudonymisiertes Gegenstück zu EPAMedicationRequest für den ePA-Forschungsdatensatz. Übernommen werden nur die von der AG Pseudonymisierung zur Ausleitung freigegebenen Elemente, dazu subject pseudonymisiert und status als Platzhalter; alle übrigen Elemente und nicht deklarierte Extensions werden entfernt."

* insert ProfileMetadata

* meta 0..0
  * insert PrivacyLabelRedact

* text 0..0
  * insert PrivacyLabelRedact

* contained 0..0
  * insert PrivacyLabelRedact

* status = #unknown
  * insert PrivacyLabelAnonymizeCode(unknown)

* identifier 0..0
  * insert PrivacyLabelRedact

* implicitRules 0..0
  * insert PrivacyLabelRedact

* language 0..0
  * insert PrivacyLabelRedact

* statusReason 0..0
  * insert PrivacyLabelRedact

* category 0..0
  * insert PrivacyLabelRedact

* priority 0..0
  * insert PrivacyLabelRedact

* doNotPerform 0..0
  * insert PrivacyLabelRedact

* reported[x] 0..0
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

* encounter 0..0
  * insert PrivacyLabelRedact

* supportingInformation 0..0
  * insert PrivacyLabelRedact

* requester 0..0
  * insert PrivacyLabelRedact

* performer 0..0
  * insert PrivacyLabelRedact

* performerType 0..0
  * insert PrivacyLabelRedact

* recorder 0..0
  * insert PrivacyLabelRedact

* reasonCode 0..0
  * insert PrivacyLabelRedact

* reasonReference 0..0
  * insert PrivacyLabelRedact

* instantiatesCanonical 0..0
  * insert PrivacyLabelRedact

* instantiatesUri 0..0
  * insert PrivacyLabelRedact

* basedOn 0..0
  * insert PrivacyLabelRedact

* groupIdentifier 0..0
  * insert PrivacyLabelRedact

* courseOfTherapyType 0..0
  * insert PrivacyLabelRedact

* insurance 0..0
  * insert PrivacyLabelRedact

* note 0..0
  * insert PrivacyLabelRedact

* dosageInstruction.text 0..0
  * insert PrivacyLabelRedact

* dosageInstruction.patientInstruction 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.performer 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.initialFill 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.dispenseInterval 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.validityPeriod 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.numberOfRepeatsAllowed 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.expectedSupplyDuration 0..0
  * insert PrivacyLabelRedact

* substitution.allowedCodeableConcept 0..0
  * insert PrivacyLabelRedact

* substitution.reason 0..0
  * insert PrivacyLabelRedact

* priorPrescription 0..0
  * insert PrivacyLabelRedact

* detectedIssue 0..0
  * insert PrivacyLabelRedact

* eventHistory 0..0
  * insert PrivacyLabelRedact

* extension contains
  MultiplePrescriptionExtension named multiplePrescription 0..1 MS
* extension[multiplePrescription].extension[indicator] MS
* extension[multiplePrescription].extension[counter] MS
* extension[multiplePrescription].extension[period] MS
* extension[multiplePrescription].extension[id] 0..0
  * insert PrivacyLabelRedact
