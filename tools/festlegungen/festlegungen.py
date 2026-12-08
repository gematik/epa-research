#
# Copyright 2024-2026, gematik GmbH
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# *******
#
# For additional notes and disclaimer from gematik and in case of changes
# by gematik, find details in the "Readme" file.
#
"""Hält die Markdown-Fassung der Ausleitungstabelle der AG Pseudonymisierung mit dem Word-Dokument im Einklang.

Aufruf:
  python3 festlegungen.py pruefe   <festlegungen.docx> <tabelle.md>
  python3 festlegungen.py erzeuge  <festlegungen.docx> <tabelle.md>
"""

import re
import sys
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

W = "{http://schemas.openxmlformats.org/wordprocessingml/2006/main}"

# Die Farbe der Ergebnis-Zelle ist die eigentliche Festlegung; der Text daneben kann abweichen.
MARKIERUNG = {"EAF1DD": "grün", "F2DBDB": "rot"}
SYMBOL = {"grün": "🟢", "rot": "🔴"}

SPALTEN = ["eigenschaft", "typ", "erklaerung", "ergebnis", "beispiel"]

GRUNDSAETZE = "Grundsätze"

EINLEITUNG = """\
# Festlegungen der AG Pseudonymisierung: elektronische Medikationsliste

Ausleitungstabelle aus dem Dokument „Festlegungen zur Ausleitung von Daten an das Forschungsdatenzentrum Gesundheit der AG Pseudonymisierung“, Version 0.9.0, Stand 22.10.2026, Kap. 3.2.

- Zeilen und Spalten wie in der Word-Tabelle, Texte wörtlich; Änderungsmarkierungen sind angenommen.
- 🟢 bzw. 🔴 gibt die Farbe der Ergebnis-Zelle wieder (grün = Ausleitung, rot = keine Ausleitung).
- Die Spalte „FHIR-Pfad“ steht nicht im Dokument. Sie ist ergänzt, weil Unterelemente in der Word-Tabelle nicht eingerückt sind (z. B. `text` unter `address`).
- „Grundsätze“ sind die Absätze vor der Tabelle, wörtlich.
- Abgleich mit dem Word-Dokument: `tools/festlegungen/`.
"""


def zellentext(tc):
    """Text einer Zelle mit angenommenen Änderungen: Einfügungen zählen, Löschungen nicht."""
    absaetze = []
    for p in tc.iter(W + "p"):
        teile = []
        for el in p.iter():
            if el.tag == W + "t":
                teile.append(el.text or "")
            elif el.tag == W + "tab":
                teile.append(" ")
        text = re.sub(r"\s+", " ", "".join(teile)).strip()
        if text:
            absaetze.append(text)
    return "\n".join(absaetze)


def lies_grundsaetze(root):
    """Absätze vor der Tabelle, die festlegen, was „keine Ausleitung“ heißt und was nie ausgeleitet wird."""
    absaetze = [zellentext(p) for p in root.find(W + "body") if p.tag == W + "p"]
    anfang = next(i for i, t in enumerate(absaetze) if t.startswith("Die nachfolgende Tabelle beschreibt"))
    ende = next(i for i, t in enumerate(absaetze) if i > anfang and t.startswith("Die Spalte „Eigenschaft“"))
    return [t for t in absaetze[anfang:ende] if t]


def lies_word(pfad):
    """Liefert Kopfzeile und Abschnitte der Tabelle: {Ressource: (Überschrift, [Zeilen])}, dazu die Grundsätze."""
    with zipfile.ZipFile(pfad) as z:
        root = ET.fromstring(z.read("word/document.xml"))
    tabelle = next(
        t for t in root.iter(W + "tbl")
        if zellentext(t.find(W + "tr").find(W + "tc")) == "Eigenschaft"
    )
    zeilen = tabelle.findall(W + "tr")
    kopf = [zellentext(tc) for tc in zeilen[0].findall(W + "tc")]
    abschnitte = {}
    aktuell = None
    for tr in zeilen[1:]:
        zellen = tr.findall(W + "tc")
        texte = [zellentext(tc) for tc in zellen]
        # Abschnittszeilen sind entweder verbundene Zellen oder Zeilen ohne Ergebnis (so bei "Medication").
        if len(zellen) == 1 or not texte[3]:
            aktuell = texte[0].split()[0]
            abschnitte[aktuell] = (texte[0], [])
            continue
        shd = zellen[3].find(f"{W}tcPr/{W}shd")
        fill = shd.get(W + "fill") if shd is not None else None
        zeile = dict(zip(SPALTEN, texte))
        zeile["markierung"] = MARKIERUNG.get(fill, fill or "")
        abschnitte[aktuell][1].append(zeile)
    return kopf, abschnitte, lies_grundsaetze(root)


def lies_markdown(pfad):
    """Liefert Abschnitte und Grundsätze im selben Format wie lies_word, mit FHIR-Pfad je Zeile."""
    abschnitte = {}
    grundsaetze = []
    aktuell = None
    for zeile in Path(pfad).read_text(encoding="utf-8").splitlines():
        if zeile == f"## {GRUNDSAETZE}":
            aktuell = GRUNDSAETZE
        elif aktuell == GRUNDSAETZE and zeile.startswith("> "):
            grundsaetze.append(zeile[2:])
        elif zeile.startswith("## "):
            aktuell = zeile[3:].split()[0]
            abschnitte[aktuell] = (zeile[3:], [])
        elif aktuell and zeile.startswith("| ") and not zeile.startswith("| Eigenschaft"):
            zellen = [
                z.strip().replace("\\|", "|").replace("<br>", "\n")
                for z in re.split(r"(?<!\\)\|", zeile.strip())[1:-1]
            ]
            symbol, _, ergebnis = zellen[3].partition(" ")
            markierung = next((m for m, s in SYMBOL.items() if s == symbol), symbol)
            felder = dict(zip(SPALTEN, zellen[:3] + [ergebnis, zellen[4]]))
            felder["markierung"] = markierung
            felder["pfad"] = zellen[5].strip("`")
            abschnitte[aktuell][1].append(felder)
    return abschnitte, grundsaetze


def vergleiche(word, markdown, word_grundsaetze, md_grundsaetze):
    fehler = []
    if word_grundsaetze != md_grundsaetze:
        fehler.append(f"{GRUNDSAETZE}:\n    Word:     {word_grundsaetze!r}\n    Markdown: {md_grundsaetze!r}")
    for name in word.keys() - markdown.keys():
        fehler.append(f"Abschnitt {name}: steht im Word-Dokument, fehlt im Markdown")
    for name in markdown.keys() - word.keys():
        fehler.append(f"Abschnitt {name}: steht im Markdown, fehlt im Word-Dokument")
    for name in word.keys() & markdown.keys():
        w_titel, w_zeilen = word[name]
        m_titel, m_zeilen = markdown[name]
        if w_titel != m_titel and len(w_titel.split()) > 1:
            fehler.append(f"Abschnitt {name}: Überschrift Word {w_titel!r}, Markdown {m_titel!r}")
        if len(w_zeilen) != len(m_zeilen):
            fehler.append(f"Abschnitt {name}: Word {len(w_zeilen)} Zeilen, Markdown {len(m_zeilen)}")
        for nr, (w, m) in enumerate(zip(w_zeilen, m_zeilen), start=1):
            for spalte in SPALTEN + ["markierung"]:
                if w[spalte] != m[spalte]:
                    fehler.append(
                        f"{name}, Zeile {nr} ({w['eigenschaft']}), {spalte}:\n"
                        f"    Word:     {w[spalte]!r}\n    Markdown: {m[spalte]!r}"
                    )
    return fehler


def pruefe(docx, md):
    _, word, word_grundsaetze = lies_word(docx)
    markdown, md_grundsaetze = lies_markdown(md)
    fehler = vergleiche(word, markdown, word_grundsaetze, md_grundsaetze)
    for f in fehler:
        print(f)
    anzahl = sum(len(z) for _, z in word.values())
    print(f"{'OK' if not fehler else f'{len(fehler)} Abweichungen'}: "
          f"{len(word)} Abschnitte, {anzahl} Zeilen im Word-Dokument")
    return 1 if fehler else 0


def zelle(text):
    return text.replace("|", "\\|").replace("\n", "<br>")


def erzeuge(docx, md):
    """Schreibt die Markdown-Tabelle neu aus dem Word-Dokument.

    Der FHIR-Pfad steht nicht im Dokument und wird aus der bisherigen Markdown-Datei übernommen,
    passend nach Abschnitt und Eigenschaft. Zeilen ohne Gegenstück bleiben leer und werden gemeldet.
    """
    kopf, word, grundsaetze = lies_word(docx)
    bisher = lies_markdown(md)[0] if Path(md).exists() else {}
    zeilen = [EINLEITUNG, f"## {GRUNDSAETZE}", ""]
    for absatz in grundsaetze:
        zeilen += [f"> {absatz}", ">"]
    zeilen[-1] = ""
    offen = []
    for name, (titel, felder) in word.items():
        # Gleich benannte Eigenschaften (z. B. coding, text) werden in ihrer Reihenfolge zugeordnet.
        pfade = {}
        for f in bisher.get(name, ("", []))[1]:
            pfade.setdefault(f["eigenschaft"], []).append(f["pfad"])
        zeilen += [f"## {titel}", "", "| " + " | ".join(kopf) + " | FHIR-Pfad |", "|" + "---|" * (len(kopf) + 1)]
        for f in felder:
            kandidaten = pfade.get(f["eigenschaft"], [])
            pfad = kandidaten.pop(0) if kandidaten else ""
            if not pfad:
                offen.append(f"{name}: {f['eigenschaft']}")
            ergebnis = f"{SYMBOL.get(f['markierung'], f['markierung'])} {f['ergebnis']}"
            werte = [f["eigenschaft"], f["typ"], f["erklaerung"], ergebnis, f["beispiel"]]
            zeilen.append("| " + " | ".join(zelle(w) for w in werte) + f" | {f'`{pfad}`' if pfad else ''} |")
        zeilen.append("")
    Path(md).write_text("\n".join(zeilen).rstrip() + "\n", encoding="utf-8")
    for o in offen:
        print(f"FHIR-Pfad fehlt: {o}")
    print(f"{md} geschrieben; {len(offen)} FHIR-Pfade von Hand nachtragen")
    return 0


def main():
    befehle = {"pruefe": pruefe, "erzeuge": erzeuge}
    if len(sys.argv) != 4 or sys.argv[1] not in befehle:
        sys.exit(__doc__)
    sys.exit(befehle[sys.argv[1]](sys.argv[2], sys.argv[3]))


if __name__ == "__main__":
    main()
