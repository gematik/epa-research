# Ausleitung je Element der Forschungsprofile

`ausleitung.py` zeigt jedes Forschungsprofil als Baum **aller** R4-Elemente der Ressource, unabhängig davon, ob das Profil sie erwähnt. Datentypen werden bis in ihre Elemente aufgeklappt (z. B. `subject.identifier.system`, `dosageInstruction.timing.repeat.bounds[x]`); bricht nur bei Zyklen ab (`Identifier.assigner` → `Reference`). Slices und Teil-Extensions aus dem Profil hängen am jeweiligen Element.

```sh
just build        # Profile mit SUSHI erzeugen
just ausleitung   # schreibt tools/ausleitung/ausleitung.html
```

Benötigt nur `python3` und `hl7.fhir.r4.core#4.0.1` im FHIR-Paket-Cache (`just snapshots`; anderer Cache über `FHIR_PACKAGES`).

Je Element stehen Kardinalität, Typ, Privacy-Label, `0..0`, Slicing, fixed/pattern, Typ-Profile und Must Support. Der Status gibt wieder, was der PrivacyFilter anwendet:

| Status | Bedeutung |
|---|---|
| ausgeleitet | keine Regel, kein Vorfahr entfernt |
| entfernt | REDACT oder `max 0` am Element; blass: über einen Vorfahren |
| Platzhalter | ANONY, Wert wird durch den `dummyValue` ersetzt |
| Job-Nummer | PSEUD; von einer Referenz bleibt nur `identifier`, von dem nur `system` und `value` |
| nur Slices | geschlossenes Slicing, Einträge außerhalb der Slices werden entfernt |
| nur deklarierte / entfernt (nicht deklariert) | Extensions bleiben nur, wenn das Profil sie als Slice deklariert |

Mit „id/extension ausblenden“ und „geerbt entfernte ausblenden“ wird der Baum kürzer; die Suche filtert nach Element-Id.

Veröffentlicht wird die Seite von Hand als `index.html` im Branch `gh-pages`; im Arbeitsbranch liegt die erzeugte Datei nicht:

```sh
just build && just ausleitung
git worktree add ../epa-research-pages gh-pages
cp tools/ausleitung/ausleitung.html ../epa-research-pages/index.html
git -C ../epa-research-pages add index.html
git -C ../epa-research-pages commit -m "Publish research profile export tree 1.4.0"
git -C ../epa-research-pages push origin gh-pages
git worktree remove ../epa-research-pages
```
