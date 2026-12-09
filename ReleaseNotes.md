<img align="right" width="250" height="47" src="images/Gematik_Logo_Flag_With_Background.png"/> <br/>    
 
# Release Notes ePA Research
## Release 1.4.0
- package de.gematik.epa.research 1.4.0
- guide (Leitfaden) 1.1.3
### changes
- the research profiles pass on only the elements the AG Pseudonymisierung released for export (see `docs/festlegungen_medikationsliste.md`); elements it did not release or does not list are not passed on
  - since a FHIR profile can only restrict what it names, every element that is not released is set to `0..0` and marked with `REDACT`, codings, `meta.tag` and `meta.security` are closed slicings, and undeclared extensions are removed at every level
  - `subject` stays pseudonymised and `status` keeps its placeholder
- all research profiles
  - `implicitRules`, `language`, `identifier`, `meta.versionId` and `meta.lastUpdated` are redacted
  - released references (`medication[x]`, `authorizingPrescription`, `manufacturer`, `ingredient.itemReference`) keep the link only; their `identifier` is redacted
  - `meta.tag` and `meta.security` keep only the tag with the source profile and the `PSEUDED` security label; tags and security labels of the source are removed
- EPAResearchMedication
  - `code.coding` and `ingredient.itemCodeableConcept.coding` keep PZN and ASK codings only, `form.coding` keeps EDQM and KBV dose form codings only; the `atc-de` slices are replaced by this
  - extensions `isVaccine`, `drugCategory` and `normSizeCode` are no longer retained; only `type` is
  - `ingredient.isActive` and `batch.expirationDate` are redacted
- EPAResearchMedicationRequest
  - `statusReason`, `category`, `priority`, `doNotPerform`, `reported[x]`, `encounter`, `supportingInformation`, `performer`, `performerType`, `reasonCode`, `reasonReference`, `instantiatesCanonical`, `instantiatesUri`, `basedOn`, `groupIdentifier`, `courseOfTherapyType`, `insurance`, `priorPrescription`, `detectedIssue` and `eventHistory` are redacted
  - `medicationCodeableConcept` and `substitution.allowedCodeableConcept` are redacted
  - `dispenseRequest` retains `quantity` only; `substitution` retains `allowedBoolean` only
  - extension `multiplePrescription` retains the sub-extensions `indicator`, `counter` and `period` only
- EPAResearchMedicationDispense
  - `medicationCodeableConcept`, `partOf`, `statusReason[x]`, `category`, `context`, `supportingInformation`, `type`, `quantity`, `daysSupply`, `whenPrepared`, `detectedIssue` and `eventHistory` are redacted
  - `performer` is redacted as a whole instead of being anonymised
  - `substitution` retains `wasSubstituted` only
- guide (Leitfaden)
  - entries of a closed slicing that fit none of its slices are removed
  - sub-extensions of a complex extension are removed unless the P-Profil declares them
- sample epa-poc-privacy
  - supports closed slicings; rejects closed slicings on choice elements and slices
  - removes undeclared sub-extensions of complex extensions
  - single-valued backbone elements (e.g. `dispenseRequest.initialFill`) are removed reliably
  - `meta.versionId` is removed from the resource id as well

## Release 1.3.1
- package de.gematik.epa.research 1.3.1
- guide (Leitfaden) 1.1.2
### changes
- all research profiles: the narrative (`text`) is redacted
- EPAResearchMedication
  - `code.coding[atc-de]` and `ingredient.itemCodeableConcept.coding[atc-de]` are redacted again
  - `form.text` is redacted
  - `manufacturer` and `batch.lotNumber` are no longer redacted
  - extensions `isVaccine`, `drugCategory`, `normSizeCode` and `type` are retained
  - contained resources are pseudonymised by the research profile for their resource type, as described in the guide
- EPAResearchMedicationRequest
  - `subject.display`, `recorder`, `dispenseRequest.performer` and `contained` are redacted
  - extension `isBvg` is no longer retained
- EPAResearchMedicationDispense
  - `subject.display`, `location`, `destination`, `receiver`, `note`, `substitution.responsibleParty` and `contained` are redacted
- guide (Leitfaden)
  - `PSEUD` on a `Reference(Patient)`: `display` is always removed; the profiles mark it with `REDACT`
  - extensions are filtered at every level of a resource, and contained resources are pseudonymised like standalone ones

## Release 1.2.0
- package de.gematik.epa.research 1.2.0
### changes
- `meta.source` wird bei allen Profilen entfernt (REDACT)
- `EPAResearchMedicationRequest.status` wird auf `#unknown` anonymisiert (ANONY)
- `EPAResearchMedicationDispense.status` wird auf `#unknown` anonymisiert (ANONY)
- `EPAResearchMedication.status` wird entfernt (REDACT)
- `EPAResearchMedication`: ATC-DE-, EDQM- und KBV-Darreichungsform-Codings bleiben erhalten; redigiert werden nur noch `code.text`, `ingredient.itemCodeableConcept.text` und `manufacturer`
- Es wurde klargestellt, dass ANONY auch code-basierte Werte unterstützen soll, nicht nur String-Primitive: neues RuleSet `PrivacyLabelAnonymizeCode` gibt den Platzhalter als `valueCode` statt `valueString` mit. Bei required/extensible Binding muss der Platzhalter ein gültiger Code des gebundenen ValueSets sein.
