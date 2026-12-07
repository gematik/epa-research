Profile: EPAResearchMedicationDispense
Id: epa-research-medication-dispense
Parent: MedicationDispense
Title: "MedicationDispense-Profil für ePA-Forschungsdaten"
Description: "Pseudonymisiertes Gegenstück zu EPAMedicationDispense für den ePA-Forschungsdatensatz. Übernommen werden nur die von der AG Pseudonymisierung zur Ausleitung freigegebenen Elemente; patientenbezogene Referenzen werden pseudonymisiert, alle übrigen Elemente entfernt; nur explizit deklarierte Extensions werden aus der Quellinstanz übernommen."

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

// No research profile describes resources contained here, so none may be passed on.
* contained 0..0
  * insert PrivacyLabelRedact

// The E-Rezept-ID in identifier is also known to practice, pharmacy and billing and would allow re-identification.
* identifier 0..0
  * insert PrivacyLabelRedact

* partOf 0..0
  * insert PrivacyLabelRedact

// status ist 1..1 mit required binding — REDACT ist nicht möglich; der Platzhalter
// muss ein gültiger Code aus medicationdispense-status sein.
* status = #unknown
  * insert PrivacyLabelAnonymizeCode(unknown)

* statusReason[x] 0..0
  * insert PrivacyLabelRedact

* category 0..0
  * insert PrivacyLabelRedact

// Released references carry the link only; an identifier next to it would be a business key of the target.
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

// performer is 1..1 in EPAMedicationDispense but 0..* in the R4 parent of this profile, so it can go entirely.
* performer 0..0
  * insert PrivacyLabelRedact

* location 0..0
  * insert PrivacyLabelRedact

// Not released until the AG Pseudonymisierung decides on linking dispensations to their prescription.
* authorizingPrescription 0..0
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

// substitution is released for the flag whether the dispensed medication was substituted only.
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

// Explicitly defined extension slices are copied; others are filtered out.
