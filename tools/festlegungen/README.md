# Abgleich der Festlegungen mit dem Word-Dokument

`festlegungen.py` hält [`docs/festlegungen_medikationsliste.md`](../../docs/festlegungen_medikationsliste.md) mit der Ausleitungstabelle im Word-Dokument der AG Pseudonymisierung im Einklang. Benötigt nur `python3`.

```sh
# Markdown gegen Word prüfen: meldet jede Abweichung mit Abschnitt, Zeile und Spalte
just festlegungen-pruefen "Festlegungen der AG Pseudonymisierung.docx"

# Markdown aus einer neuen Fassung des Word-Dokuments neu schreiben
just festlegungen-erzeugen "Festlegungen der AG Pseudonymisierung.docx"
```

Änderungsmarkierungen im Word-Dokument gelten als angenommen. Geprüft werden alle Spalten der Word-Tabelle, die Farbe der Ergebnis-Zelle und die Grundsätze vor der Tabelle.

Die Spalte „FHIR-Pfad“ steht nicht im Dokument. Beim Erzeugen wird sie aus der bisherigen Markdown-Datei übernommen; für neue Zeilen meldet das Skript, welche Pfade von Hand nachzutragen sind.
