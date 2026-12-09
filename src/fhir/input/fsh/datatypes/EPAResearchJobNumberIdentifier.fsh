Profile: EPAResearchJobNumberIdentifier
Parent: Identifier
Id: epa-research-job-number-identifier
Title: "Job Number Identifier für ePA-Forschungsdaten"
Description: "Identifier-Profil zur Repräsentation der Arbeitsnummer, die im Rahmen der Pseudonymisierung KVNR-basierte Identifier (System http://fhir.de/sid/gkv/kvid-10) in ePA-Forschungsdaten ersetzt. Die Arbeitsnummer wird gemäß RKI-Pseudonymisierungskonzept generiert."

* insert ProfileMetadata

* system 1..1 MS
* system = "https://gematik.de/fhir/epa-research/sid/job-number-identifier"
* value 1..1 MS
