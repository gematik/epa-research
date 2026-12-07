Profile: EPAResearchMedicationRequest
Id: epa-research-medication-request
Parent: MedicationRequest
Title: "MedicationRequest-Profil für ePA-Forschungsdaten"
Description: "Pseudonymisiertes Gegenstück zu EPAMedicationRequest für den ePA-Forschungsdatensatz. Übernommen werden nur die von der AG Pseudonymisierung zur Ausleitung freigegebenen Elemente; patientenbezogene Referenzen werden pseudonymisiert, alle übrigen Elemente entfernt; nur explizit deklarierte Extensions werden aus der Quellinstanz übernommen."

* insert Meta
* insert MetaSourceProfile

// The narrative repeats the content of the resource in free text, including what is redacted below.
* text 0..0
  * insert PrivacyLabelRedact

// No research profile describes resources contained here, so none may be passed on.
* contained 0..0
  * insert PrivacyLabelRedact

// status ist 1..1 mit required binding — REDACT ist nicht möglich; der Platzhalter
// muss ein gültiger Code aus medicationrequest-status sein.
* status = #unknown
  * insert PrivacyLabelAnonymizeCode(unknown)

// Only elements the AG Pseudonymisierung marked for export are passed on; every other element is removed.
// The E-Rezept-ID in identifier is also known to practice, pharmacy and billing and would allow re-identification.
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

// Released references carry the link only; an identifier next to it would be a business key of the target.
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

// dispenseRequest is released for the quantity to dispense and the supply duration only.
* dispenseRequest.initialFill 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.dispenseInterval 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.validityPeriod 0..0
  * insert PrivacyLabelRedact

* dispenseRequest.numberOfRepeatsAllowed 0..0
  * insert PrivacyLabelRedact

// substitution is released for the aut-idem flag only.
* substitution.reason 0..0
  * insert PrivacyLabelRedact

* priorPrescription 0..0
  * insert PrivacyLabelRedact

* detectedIssue 0..0
  * insert PrivacyLabelRedact

* eventHistory 0..0
  * insert PrivacyLabelRedact

// Explicitly defined extension slices are copied; others are filtered out.
* extension contains
  MultiplePrescriptionExtension named multiplePrescription 0..1 MS
// Like the E-Rezept-ID, the multiple prescription id is part of the prescription and known outside the ePA;
// only indicator, counter and period are released.
* extension[multiplePrescription].extension[id] 0..0
  * insert PrivacyLabelRedact
