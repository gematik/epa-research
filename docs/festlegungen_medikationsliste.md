# Festlegungen der AG Pseudonymisierung: elektronische Medikationsliste

Ausleitungstabelle aus dem Dokument „Festlegungen zur Ausleitung von Daten an das Forschungsdatenzentrum Gesundheit der AG Pseudonymisierung“, Version 0.9.0, Stand 22.10.2026, Kap. 3.2.

- Zeilen und Spalten wie in der Word-Tabelle, Texte wörtlich; Änderungsmarkierungen sind angenommen.
- 🟢 bzw. 🔴 gibt die Farbe der Ergebnis-Zelle wieder (grün = Ausleitung, rot = keine Ausleitung).
- Die Spalte „FHIR-Pfad“ steht nicht im Dokument. Sie ist ergänzt, weil Unterelemente in der Word-Tabelle nicht eingerückt sind (z. B. `text` unter `address`).
- „Grundsätze“ sind die Absätze vor der Tabelle, wörtlich.
- Abgleich mit dem Word-Dokument: `tools/festlegungen/`.

## Grundsätze

> Die nachfolgende Tabelle beschreibt die fachlichen und technischen Inhalte der FHIR-Ressourcen Organization, Practitioner, PractitionerRole, MedicationRequest, MedicationDispense und Medication sowie deren enthaltene Datenelemente. Für jedes Datenelement wird dargestellt, um welchen Datentyp es sich handelt, welche fachliche Bedeutung das Merkmal besitzt und ob eine Ausleitung an das Forschungsdatenzentrum vorgesehen ist. Technische Referenzen und Strukturelemente können auch dann ausgeleitet werden, wenn ihnen kein eigenständiger wissenschaftlicher Erkenntniswert zukommt. Ihre Ausleitung erfolgt ausschließlich zur Sicherstellung der fachlichen Konsistenz und Nachvollziehbarkeit der übermittelten Daten. Daher ist die Bezeichnung “keine Ausleitung” so zu verstehen, dass die Inhaltsdaten entfernt werden. Teilweise ist eine Beibehaltung der technischen Struktur notwendig, um FHiR konforme Profile für die Weiterverarbeitung erzeugen zu können.
>
> Gründe für einen Ausschluss der Ausleitung liegen folgendermaßen:
>
> Freitextfelder werden grundsätzlich nicht ausgeleitet. Einzige Ausnahme ist hier die „BatchNumber“, da diese automatisiert befüllt wird und das Einbringen Personebezogener Daten ausgeschlossen ist.
>
> Felder, die grundsätzlich personenbezogene Daten enthalten, werden nicht ausgeleitet. Hierzu zählen sämtliche Informationen zum Leistungserbringer oder auch zum Versicherten selbst.
>
> ATC Codes wurden für die Ausleitung ausgeschlossen, da kein Bedarf von Seiten der Vertretung der Forschenden an den Inhalten angemeldet wurde.

## Organization

| Eigenschaft | Typ | Erklärung | Ergebnis | Beispiel (inkl. Mögliche Erkenntnisse für Forschung) | FHIR-Pfad |
|---|---|---|---|---|---|
| id | string | zufällig generierte Zahl/Buchstabenreihenfolge | 🔴 keine Ausleitung |  | `Organization.id` |
| extension[organizationVisibility] | Extension | Sichtbarkeit von Organisationen | 🔴 keine Ausleitung |  | `Organization.extension[organizationVisibility]` |
| extension[ncpehCountryEx] | Extension | nicht relevant derzeit, da es sich hier um die Identität eines EU Landes handelt | 🔴 keine Ausleitung |  | `Organization.extension[ncpehCountryEx]` |
| identifier[TelematikID] | Identifier TelematikId | Dieses Feld enthält als Identifikator der Person eine Telematik-ID. | 🔴 keine Ausleitung |  | `Organization.identifier[TelematikID]` |
| identifier[BSNR] | IdentifierBsnr | Betriebsstättennummer | 🔴 keine Ausleitung |  | `Organization.identifier[BSNR]` |
| identifier[KZVA] | IdentifierKzva | Kassenzahnärztliche Vereinigung Abrechnungsnummer | 🔴 keine Ausleitung |  | `Organization.identifier[KZVA]` |
| identifier[IKNR] | IdentifierIknr | Institutionskennzeichen Krankenkasse | 🔴 keine Ausleitung |  | `Organization.identifier[IKNR]` |
| active | boolean | Aktive oder inaktive Organisation | 🔴 keine Ausleitung |  | `Organization.active` |
| type[providerType] | Codeable Concept | nicht relevant derzeit | 🔴 keine Ausleitung |  | `Organization.type[providerType]` |
| type[profession] | Codeable Concept | Code welche Art der Organisation (Betriebsstätte Arzt, Zahnarzt, etc.) | 🔴 keine Ausleitung |  | `Organization.type[profession]` |
| name | string | Name der Institution | 🔴 keine Ausleitung |  | `Organization.name` |
| alias | string | Alternativer Name | 🔴 keine Ausleitung |  | `Organization.alias` |
| address | Address | Adresse der Organisation | 🔴 keine Ausleitung |  | `Organization.address` |
| use | code | Art der Adresse | 🔴 keine Ausleitung |  | `Organization.address.use` |
| text | string | Gesamte Adresse, die es auf einem Adresslabel bräuchte | 🔴 keine Ausleitung |  | `Organization.address.text` |
| line | string | Adressanteile | 🔴 keine Ausleitung |  | `Organization.address.line` |
| city | string | Stadt | 🔴 keine Ausleitung |  | `Organization.address.city` |
| state | string | Bundesland | 🔴 keine Ausleitung |  | `Organization.address.state` |
| postalCode | string | Postleitzahl | 🔴 keine Ausleitung |  | `Organization.address.postalCode` |
| country | string | Land | 🔴 keine Ausleitung |  | `Organization.address.country` |
| partOf | Reference (Organization) | Referenz zu einer verbundenen Organisation | 🔴 keine Ausleitung |  | `Organization.partOf` |
| contact | BackboneElement | Zu kontaktierende Institution | 🔴 keine Ausleitung |  | `Organization.contact` |

## Practitioner (Leistungserbringer)

| Eigenschaft | Typ | Erklärung | Ergebnis | Beispiel (inkl. Mögliche Erkenntnisse für Forschung) | FHIR-Pfad |
|---|---|---|---|---|---|
| id | string | logische ID der Ressource (technisch) | 🔴 keine Ausleitung |  | `Practitioner.id` |
| identifier[TelematikID] | Identifier TelematikId | Dieses Feld enthält als Identifikator der Person eine Telematik-ID. | 🔴 keine Ausleitung |  | `Practitioner.identifier[TelematikID]` |
| identifier[LANR] | IdentifierLanr | Lebenslange Arztnummer | 🔴 keine Ausleitung |  | `Practitioner.identifier[LANR]` |
| name | HumanName | Name des Arztes | 🔴 keine Ausleitung |  | `Practitioner.name` |
| text | string | Voller Name | 🔴 keine Ausleitung |  | `Practitioner.name.text` |
| family | string | Nachname | 🔴 keine Ausleitung |  | `Practitioner.name.family` |
| given | string | Vornamen | 🔴 keine Ausleitung |  | `Practitioner.name.given` |
| prefix | string | Titel | 🔴 keine Ausleitung |  | `Practitioner.name.prefix` |
| suffix | string | Titel | 🔴 keine Ausleitung |  | `Practitioner.name.suffix` |
| telecom | ContactPoint | Kontakt | 🔴 keine Ausleitung |  | `Practitioner.telecom` |
| system | code | Art der Kontaktmöglichkeit (Telefon, Fax, E-Mail, …) | 🔴 keine Ausleitung |  | `Practitioner.telecom.system` |
| value | string | Telefon oder Faxnummer, Mailadresse, etc. | 🔴 keine Ausleitung |  | `Practitioner.telecom.value` |
| use | code | Art des Kontakts | 🔴 keine Ausleitung |  | `Practitioner.telecom.use` |
| gender | code | Geschlecht des Leistungserbringers | 🔴 keine Ausleitung |  | `Practitioner.gender` |
| birthDate | date | Geburtstag des Leistungserbringers | 🔴 keine Ausleitung |  | `Practitioner.birthDate` |
| photo | Attachment | Foto des Leistungserbringers | 🔴 keine Ausleitung |  | `Practitioner.photo` |
| qualification | BackboneElement |  | 🔴 keine Ausleitung |  | `Practitioner.qualification` |
| code | CodeableConcept | Art des Leistungserbringers, Qualifikation (z.B. Facharzt) | 🔴 keine Ausleitung |  | `Practitioner.qualification.code` |
| communication | CodeableConcept | Sprache der Kommunikation des LE | 🔴 keine Ausleitung |  | `Practitioner.communication` |

## PractitionerRole (Zusammengesetzt aus Practitioner+Organization)

| Eigenschaft | Typ | Erklärung | Ergebnis | Beispiel (inkl. Mögliche Erkenntnisse für Forschung) | FHIR-Pfad |
|---|---|---|---|---|---|
| id | string | technischer Parameter | 🔴 keine Ausleitung |  | `PractitionerRole.id` |
| practitioner | Reference (Practitioner) | Referenz zum Profil "Practitioner" | 🔴 keine Ausleitung |  | `PractitionerRole.practitioner` |
| organization | Reference (Organization) | Referenz zum Profil "Organization" | 🔴 keine Ausleitung |  | `PractitionerRole.organization` |
| location | Reference (Location) | Referenz zum Profil "Location" --> analog zu Adresse | 🔴 keine Ausleitung |  | `PractitionerRole.location` |
| healthcareService | Reference (Healthcareservice) |  | 🔴 keine Ausleitung |  | `PractitionerRole.healthcareService` |
| endpoint | Reference (Endpoint) | Kann T-IM oder KIM Adresse enthalten | 🔴 keine Ausleitung |  | `PractitionerRole.endpoint` |

## MedicationRequest

| Eigenschaft | Typ | Erklärung | Ergebnis | Beispiel (inkl. Mögliche Erkenntnisse für Forschung) | FHIR-Pfad |
|---|---|---|---|---|---|
| meta | Meta | Technische Versionskennung der FHIR-Ressource inkl. Zeitpunkt der letzten Änderung | 🔴 keine Ausleitung |  | `MedicationRequest.meta` |
| extension[multiplePrescription] | Extension | Kennzeichen einer Mehrfachverordnung inkl. Wiederholungsfrequenz und -intervall | 🟢 Ausleitung | Anhand dieser Information könnte z.B. die Forschungsfrage beantwortet werden, wie häufig Mehrfachverordnungen genutzt werden. In Verbindung mit DaTrav Daten könnten weitere Ableitungen gemacht werden in welcher Patientengruppe Mehrfachverordnungen besonders häufig genutzt werden. | `MedicationRequest.extension[multiplePrescription]` |
| extension[isBvg] | boolean | Kennzeichen für Verordnungen nach Bundesversorgungsgesetz (Behandlungen einer anerkannten Schädigungsfolge; relevant für die Kostenübernahme)<br>Werte: wahr oder falsch | 🔴 keine Ausleitung |  | `MedicationRequest.extension[isBvg]` |
| status | code | Status des E-Rezepts mit den Ausprägungen active (ausgestellt aber noch nicht eingelöst), completed (eingelöst) und cancelled (storniert)<br>https://hl7.org/fhir/R4/codesystem-medicationrequest-status.html | 🔴 keine Ausleitung |  | `MedicationRequest.status` |
| intent | code | Art des Medication Requests; ePA Medication Request sind i.d.R. eine sog. "filler-order", d.h. eine Sicht auf eine eingegangene Anforderungen vom Typ "order", welche wiederum eine Anforderung inklusive Berechtigung zum Handeln darstellt (E-Rezept)<br>https://hl7.org/fhir/R4/valueset-medicationrequest-intent.html | 🟢 Ausleitung |  | `MedicationRequest.intent` |
| medication[x] | Reference(Medication) | Verlinkung zum Profil "Medication" | 🟢 Ausleitung | Kein Mehrwert für die Forschung, die Referenz auf das Profil muss allerdings mit ausgeleitet werden, da ansonsten die Inhalte verloren gehen | `MedicationRequest.medication[x]` |
| subject | Reference(Patient) | Versicherter, für den das Arzneimittel vorgesehen ist, identifiziert über die Krankenversicherungsnummer (KVNR) | 🔴 keine Ausleitung |  | `MedicationRequest.subject` |
| authoredOn | dateTime | Zeitpunkt, an dem das E-Rezept ausgestellt wurde | 🟢 Ausleitung | Anhand der Ausstellungszeitpunkte von E-Rezepten können z.B. Ableitungen zur Verfügbarkeit von Diensten getroffen werden. Somit könnten gewisse Anforderungen an z.B. den E-Rezept Fachdienst gestellt werden. So kann eine wirtschaftliche Versorgung sichergestellt werden, weil bekannt ist wann bspw. Wartungen vorgenommen werden könnten. | `MedicationRequest.authoredOn` |
| requester | Reference (Organization, Practitioner, Practitionerrole) | Leistungserbringer und Leistungserbringerorganisation, die das E-Rezept ausgestellt hat | 🔴 keine Ausleitung |  | `MedicationRequest.requester` |
| note | Annotation | Abgabehinweise zur Verordnung im Freitext | 🔴 keine Ausleitung |  | `MedicationRequest.note` |
| dosageInstruction | Dosage | Dosierangabe | 🟢 Ausleitung | Anhand von Dosierangaben kann ausgewertet werden zu welchen Zeitpunkten besonders häufig Medikamente eingenommen werden müssen. Dies können wichtige Informationen für z.B. den zielgerichteten Einsatz von mobilen Pflegediensten sein. | `MedicationRequest.dosageInstruction` |
| text | string | Dosierangabe im Freitext | 🔴 keine Ausleitung |  | `MedicationRequest.dosageInstruction.text` |
| patientInstruction | string | Ergänzende Hinweise für den Patienten im Freitext | 🔴 keine Ausleitung |  | `MedicationRequest.dosageInstruction.patientInstruction` |
| dispenseRequest | BackboneElement | Informationen zur abzugebenden Menge des Arzneimittels, ausgedrückt als Anzahl der mit diesem Rezept verschriebenen Packungen und/oder als Reichweite in Tagen | 🟢 Ausleitung | Anhand der Abgabemengen, die auf einem Rezept vermerkt sind, könnten Erkenntnisse über Lieferengpässe von z.B. Großpackungen gewonnen werden. | `MedicationRequest.dispenseRequest` |
| quantity | Quantity | Anzahl der mit diesem Rezept verschriebenen Packungen | 🟢 Ausleitung | Anhand der Anzahl von Packungen die mit einem Rezept verschrieben werden, können z.B. die Frage beantwortet werden welchen Einfluss die Anzahl verschriebener Packungen auf die Arzneimittelausgaben der gesetzlichen Krankenversicherung hat. | `MedicationRequest.dispenseRequest.quantity` |
| substitution | BackboneElement | Hinweise zur Substitution von Arzneimitteln im Rahmen der Abgabe (z.B. aufgrund von Rabattverträgen) | 🟢 Ausleitung | Hierbei handelt es sich um die technische Struktur, die es zulässt, dass “Aut idem” Angaben gemacht werden. | `MedicationRequest.substitution` |
| allowed[x] | boolean | "Aut Idem"-Feld zum Ausschluss einer Substitution | 🟢 Ausleitung | Eine beispielhafte Forschungsfrage könnte lauten: Wie häufig schließen Ärztinnen und Ärzte die Substitution von Arzneimitteln aus? | `MedicationRequest.substitution.allowed[x]` |

## MedicationDispense

| Eigenschaft | Typ | Erklärung | Ergebnis | Beispiel (inkl. Mögliche Erkenntnisse für Forschung) | FHIR-Pfad |
|---|---|---|---|---|---|
| meta | Meta | Technische Versionskennung der FHIR-Ressource inkl. Zeitpunkt der letzten Änderung | 🔴 keine Ausleitung |  | `MedicationDispense.meta` |
| status | code | Bearbeitungsstatus der Abgabe<br>https://hl7.org/fhir/R4/valueset-medicationdispense-status.html | 🔴 keine Ausleitung |  | `MedicationDispense.status` |
| medication[x] | Reference(Medication) | Verlinkung zum Profil "Medication", d.h. zum Medikament, das verschrieben bzw. abgegeben wurde | 🟢 Ausleitung | Kein Mehrwert für die Forschung, die Referenz auf das Profil muss allerdings mit ausgeleitet werden, da ansonsten die Inhalte verloren gehen | `MedicationDispense.medication[x]` |
| subject | Reference(Patient) | Versicherter, für den das Arzneimittel vorgesehen ist, identifiziert über die Krankenversicherungsnummer (KVNR) | 🔴 keine Ausleitung |  | `MedicationDispense.subject` |
| performer | BackboneElement | Abgebende Apotheke | 🔴 keine Ausleitung |  | `MedicationDispense.performer` |
| whenHandedOver | dateTime | Zeitpunkt, zu dem das E-Rezept abgegeben wurde | 🟢 Ausleitung | Anhand der Abgabezeiten könnte evaluiert werden zu welchen Uhrzeiten eine Ausgabe von Arzneimitteln sichergestellt werden muss. | `MedicationDispense.whenHandedOver` |
| dosageInstruction | Dosage | Dosierangabe | 🟢 Ausleitung | Bei Vergleich von Abweichungen zwischen Dosierungen in Verordnungen und in Abgaben könnte untersucht werden, wie häufig Anpassungen notwendig waren. | `MedicationDispense.dosageInstruction` |
| text | string | Dosierangabe im Freitext | 🔴 keine Ausleitung |  | `MedicationDispense.dosageInstruction.text` |
| substitution | BackboneElement | Kennzeichen, ob das verordnete Arzneimittel bei der Abgabe substituiert wurde | 🟢 Ausleitung | Eine beispielhafte Forschungsfrage könnte lauten: Wie häufig kommt es zur Substitution von Arzneimitteln bei der Arzneimittelausgabe? | `MedicationDispense.substitution` |

## Medication

| Eigenschaft | Typ | Erklärung | Ergebnis | Beispiel (inkl. Mögliche Erkenntnisse für Forschung) | FHIR-Pfad |
|---|---|---|---|---|---|
| meta | Meta | Technische Versionskennung der FHIR-Ressource inkl. Zeitpunkt der letzten Änderung | 🔴 keine Ausleitung |  | `Medication.meta` |
| contained | Medication | Eingebettete Medication-Ressourcen für die PZN-Bestandteile einer Rezeptur bzw. die pharmazeutischen Produkte in einer Kombipackung | 🟢 Ausleitung | Folgende Fragestellungen könnten mit dieser Information ausgewertet werden:<br>Welche pharmazeutischen Produkte werden am häufigsten in Rezepturen kombiniert?<br>Welche Wirkstoffkombinationen treten in patientenindividuellen Rezepturen auf?<br>Wie häufig werden bestimmte Fertigarzneimittel als Bestandteil von Rezepturen verwendet? | `Medication.contained` |
| extension[type] | Extension | Angaben zur Art des Arzneimittels als Code oder Freitext. Hierbei handelt es sich um die „technische Hülle“<br>https://simplifier.net/packages/de.gematik.terminology/1.0.5-4/files/2829268 | 🟢 Ausleitung | Technisch notwendig | `Medication.extension[type]` |
| code | CodeableConcept | Kodierte Angabe zur Art des Arzneimittels | 🟢 Ausleitung | Technisch notwendig | `Medication.code` |
| coding | Coding | Hierbei handelt es sich um die „technische Hülle“ für Kodierungen zum Arzneimittel | 🟢 Ausleitung | Technisch notwendig | `Medication.code.coding` |
| coding[pzn] | Coding | Pharmazentralnummer (PZN) des Arzneimittels | 🟢 Ausleitung | Anhand der PZN kann bspw. untersucht werden welche Arzneimittel bei bestimmten Erkrankungen eingesetzt werden. | `Medication.code.coding[pzn]` |
| coding[atc-de] | Coding | ATC Code: Kodierung des Wirkstoffs bzw. des Arzneimittels nach Anatomisch-Therapeutisch-Chemischer Klassifikation | 🔴 Keine Ausleitung |  | `Medication.code.coding[atc-de]` |
| coding[ask] | Coding | ASK-Code: Kodierung des Wirkstoffs nach Arzneimittelstoffkatalog | 🟢 Ausleitung | Anhand des ASK Codes kann untersucht werden, ob bestimmte Wirkstoffe bei bestimmten Alters- oder Patientengruppen besonders häufig zum Einsatz kommen. | `Medication.code.coding[ask]` |
| text | string | Freitext-Angabe zur Art des Arzneimittels | 🔴 keine Ausleitung |  | `Medication.code.text` |
| status | code | Status, der angibt, ob das Medikament dem Patienten zur Verfügung steht<br>https://hl7.org/fhir/R4/valueset-medication-status.html | 🔴 keine Ausleitung |  | `Medication.status` |
| manufacturer | Reference(Organization) | Hersteller des Arzneimittels, insbesondere im Falle von Rezepturen<br>Referenz auf das Profil Organization | 🟢 Ausleitung |  | `Medication.manufacturer` |
| form | CodeableConcept | Darreichungsform des Arzneimittels (Pulver, Tabletten, Kapseln) | 🟢 Ausleitung | Mit Hilfe dieser Informationen kann beispielsweise geprüft werden, ob die Darreichungsform einen Einfluss auf die Dauer einer Arzneimitteltherapie hat. | `Medication.form` |
| coding | Coding | Darreichungsform des Arzneimittels in kodierter Form | 🟢 Ausleitung | Anhand dieser Information kann geprüft werden welche Darreichungsformen in der Versorgung am häufigsten verwendet werden. | `Medication.form.coding` |
| coding[edqm] | Coding | EDQM-Code der Darreichungsform des Arzneimittels<br>https://hl7.org/fhir/uv/ips/STU2/ValueSet-medicine-doseform.html | 🟢 Ausleitung | Anhand dieser Information kann geprüft werden welche Darreichungsformen in der Versorgung am häufigsten verwendet werden. | `Medication.form.coding[edqm]` |
| coding[kbvDarreichungsform] | Coding | KBV-Code der Darreichungsform des Arzneimittels https://fhir.kbv.de/ValueSet/KBV_VS_SFHIR_KBV_DARREICHUNGSFORM | 🟢 Ausleitung | Anhand dieser Information kann geprüft werden welche Darreichungsformen in der Versorgung am häufigsten verwendet werden. | `Medication.form.coding[kbvDarreichungsform]` |
| amount | Ratio | Menge des in der Packung enthaltenen Arzneimittels, angegeben als Wert mit Einheit oder als Packungsgröße | 🟢 Ausleitung | Anhand dieser Information könnte eine Forschungsfrage sein herauszufinden, wie sich die verordnete Arzneimittelmenge zwischen z.B. chronischen Erkrankungen unterscheidet oder summiert. | `Medication.amount` |
| ingredient | BackboneElement | Im Falle von eingebetteten Medication Ressourcen bei Kombipackungen und Rezepturen: Inhaltsstoffe des Arzneimittels, entweder als pharmazeutische Substanz oder als individuelles pharmazeutisches Produkt<br>Technisch notwendig | 🟢 Ausleitung |  | `Medication.ingredient` |
| item[x] | CodeableConcept | Inhaltsstoff; technisch notwendig | 🟢 Ausleitung |  | `Medication.ingredient.item[x]` |
| itemCodeableConcept | CodeableConcept | Kodierte Beschreibungen des Inhaltsstoffs | 🟢 Ausleitung |  | `Medication.ingredient.itemCodeableConcept` |
| coding | Coding |  | 🟢 Ausleitung |  | `Medication.ingredient.itemCodeableConcept.coding` |
| coding[ask] | Coding | ASK-Code: Kodierung des Wirkstoffs nach Arzneimittelstoffkatalog | 🟢 Ausleitung | Anhand des ASK Codes kann untersucht werden, ob bestimmte Wirkstoffe bei bestimmten Alters- oder Patientengruppen besonders häufig zum Einsatz kommen. | `Medication.ingredient.itemCodeableConcept.coding[ask]` |
| coding[atc-de] | Coding | ATC Code: Kodierung des Wirkstoffs bzw. Arzneimittels nach Anatomisch-Therapeutisch-Chemischer Klassifikation | 🔴 keine Ausleitung |  | `Medication.ingredient.itemCodeableConcept.coding[atc-de]` |
| coding[pzn] | Coding | Pharmazentralnummer (PZN) | 🟢 Ausleitung | Anhand der PZN kann bspw. untersucht werden welche Arzneimittel bei bestimmten Erkrankungen eingesetzt werden. | `Medication.ingredient.itemCodeableConcept.coding[pzn]` |
| text | string | Freitext-Angabe zum Inhaltsstoff | 🔴 keine Ausleitung |  | `Medication.ingredient.itemCodeableConcept.text` |
| itemReference | Reference(Medication) | Verweis auf die übergeordnete Medication Ressource (technisch notwendig) | 🟢 Ausleitung |  | `Medication.ingredient.itemReference` |
| strength | Ratio | Wirkstärke des Arzneimittels | 🟢 Ausleitung |  | `Medication.ingredient.strength` |
| batch | BackboneElement | Charge des Arzneimittels (technisch notwendig) | 🟢 Ausleitung | Mit Hilfe dieser Information kann bspw. ermittelt werden, ob Wirkstärken werden bei bestimmten Wirkstoffen oder Erkrankungen bevorzugt verordnet werden. | `Medication.batch` |
| lotNumber | string | Chargennummer | 🟢 Ausleitung | Die Chargennummern ist für möglich Nutzungen im Bereich der Arzneimitteltherapiesicherheit (AMTS) als auch der Beschreibung von Lieferengpässen notwendig. | `Medication.batch.lotNumber` |
