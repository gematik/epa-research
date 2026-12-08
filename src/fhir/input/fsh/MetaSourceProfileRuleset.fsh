RuleSet: MetaSourceProfile

* meta.source 0..0
  * insert PrivacyLabelRedact

* meta.versionId 0..0
  * insert PrivacyLabelRedact

* meta.lastUpdated 0..0
  * insert PrivacyLabelRedact

* meta.tag MS
  * ^slicing.discriminator.type = #value
  * ^slicing.discriminator.path = "system"
  * ^slicing.rules = #closed
* meta.tag contains TagSourceProfile 1..1 MS
* meta.tag[TagSourceProfile].system = "https://gematik.de/fhir/epa-research/sid/source-profile"
* meta.tag[TagSourceProfile].code 1..1 MS

* meta.security
  * ^slicing.discriminator[0].type = #value
  * ^slicing.discriminator[0].path = "system"
  * ^slicing.discriminator[1].type = #value
  * ^slicing.discriminator[1].path = "code"
  * ^slicing.rules = #closed
* meta.security contains pseudonymized 0..1 MS
* meta.security[pseudonymized].system = "http://terminology.hl7.org/CodeSystem/v3-ObservationValue"
* meta.security[pseudonymized].code = #PSEUDED
