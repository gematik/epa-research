RuleSet: MetaSourceProfile

* meta.source 0..0
  * insert PrivacyLabelRedact

// Version and time of last change are internals of the record system.
* meta.versionId 0..0
  * insert PrivacyLabelRedact

* meta.lastUpdated 0..0
  * insert PrivacyLabelRedact

* meta.tag MS
  * ^slicing.discriminator.type = #value
  * ^slicing.discriminator.path = "system"
  * ^slicing.rules = #open
* meta.tag contains TagSourceProfile 1..1 MS
* meta.tag[TagSourceProfile].system = "https://gematik.de/fhir/epa-research/sid/source-profile"
* meta.tag[TagSourceProfile].code 1..1 MS
