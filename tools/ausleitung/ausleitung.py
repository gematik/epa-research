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
"""Zeigt Forschungsprofile als Baum aller R4-Elemente mit Privacy-Labels und dem, was der Filter daraus macht.

Aufruf:
  python3 ausleitung.py <ausgabe.html> <profil.json>...

Die R4-Basisdefinitionen kommen aus hl7.fhir.r4.core#4.0.1 im FHIR-Paket-Cache
(~/.fhir/packages, abweichend über FHIR_PACKAGES).
"""

import html
import json
import os
import sys
from pathlib import Path

LABEL_URL = "https://gematik.de/fhir/epa-research/StructureDefinition/privacy-label-extension"
EXTENSIONS = {"extension", "modifierExtension"}
NICHT_AUFGEKLAPPT = {"Extension", "Resource", "Element", "BackboneElement"}
MAX_TIEFE = 12

# Was der Filter unabhängig vom Profil an meta setzt.
FILTER_META = {
    "meta.profile": "vom Filter ersetzt durch das Forschungsprofil",
    "meta.tag": "Filter ergänzt das Herkunftsprofil",
    "meta.security": "Filter ergänzt PSEUDED",
}

STATUS_TEXT = {
    "aus": "ausgeleitet",
    "technisch": "ausgeleitet (Element-id)",
    "teilweise": "teilweise ausgeleitet",
    "entfernt": "entfernt",
    "entfernt-geerbt": "entfernt",
    "ersetzt": "Platzhalter",
    "ersetzt-geerbt": "Platzhalter",
    "pseud": "Job-Nummer",
    "nur-slices": "nur Slices",
    "nur-deklariert": "nur deklarierte",
    "nicht-deklariert": "entfernt (nicht deklariert)",
}


class R4:
    def __init__(self):
        cache = Path(os.environ.get("FHIR_PACKAGES", Path.home() / ".fhir" / "packages"))
        self.verzeichnis = cache / "hl7.fhir.r4.core#4.0.1" / "package"
        if not self.verzeichnis.is_dir():
            sys.exit(f"{self.verzeichnis} fehlt: zuerst `just snapshots` ausführen")
        self.cache = {}

    def snapshot(self, typ):
        if typ not in self.cache:
            pfad = self.verzeichnis / f"StructureDefinition-{typ}.json"
            self.cache[typ] = json.loads(pfad.read_text())["snapshot"]["element"] if pfad.exists() else None
        return self.cache[typ]


class Knoten:
    def __init__(self, id, name, basis=None, art="basis"):
        self.id = id
        self.name = name
        self.basis = basis
        self.art = art
        self.diff = None
        self.kinder = []
        self.status = None
        self.grund = ""

    def typen(self):
        quelle = (self.diff or {}).get("type") or (self.basis or {}).get("type") or []
        return [t["code"].rsplit(".", 1)[-1] for t in quelle]

    def kardinalitaet(self):
        d, b = self.diff or {}, self.basis or {}
        mini = d.get("min", b.get("min", 0))
        maxi = d.get("max", b.get("max", ""))
        return f"{mini}..{maxi}" if maxi != "" else ""


def aufklappbar(typ):
    return typ[:1].isupper() and typ not in NICHT_AUFGEKLAPPT


class Baum:
    def __init__(self, profil, r4):
        self.profil = profil
        self.r4 = r4
        self.knoten = {}
        ressource = profil["type"]
        elemente = r4.snapshot(ressource)
        self.wurzel = self.neu(ressource, ressource, elemente[0])
        self.haenge_an(self.wurzel, ressource, elemente, set(), 0)
        for element in profil["differential"]["element"]:
            self.sichere(element["id"]).diff = element

    def neu(self, id, name, basis=None, art="basis"):
        knoten = Knoten(id, name, basis, art)
        self.knoten[id] = knoten
        return knoten

    def haenge_an(self, ziel, typ, elemente, vorfahren, tiefe):
        """Hängt die Elemente einer Basisdefinition unter `ziel`, Datentypen rekursiv bis zu einem Zyklus."""
        lokal = {typ: ziel}
        for element in elemente[1:]:
            relativ = element["id"][len(typ) + 1:]
            eltern_rel, _, name = relativ.rpartition(".")
            eltern = lokal[f"{typ}.{eltern_rel}" if eltern_rel else typ]
            knoten = self.neu(f"{ziel.id}.{relativ}", name, element)
            eltern.kinder.append(knoten)
            lokal[element["id"]] = knoten
            if "contentReference" in element:
                knoten.grund = f"Struktur wie {element['contentReference'].lstrip('#')}"
                continue
            typen = [t["code"] for t in element.get("type", [])]
            if name.endswith("[x]"):
                stamm = name[:-3]
                for t in typen:
                    unter = self.neu(f"{knoten.id}:{stamm}{t[0].upper()}{t[1:]}", f"{stamm}{t[0].upper()}{t[1:]}", element, "typ")
                    unter.basis = {**element, "type": [{"code": t}]}
                    knoten.kinder.append(unter)
                    self.klappe_auf(unter, t, vorfahren, tiefe)
            elif len(typen) == 1:
                self.klappe_auf(knoten, typen[0], vorfahren, tiefe)

    def klappe_auf(self, knoten, typ, vorfahren, tiefe):
        if not aufklappbar(typ) or typ in vorfahren or tiefe >= MAX_TIEFE:
            return
        elemente = self.r4.snapshot(typ)
        if elemente:
            self.haenge_an(knoten, typ, elemente, vorfahren | {typ}, tiefe + 1)

    def sichere(self, id):
        """Knoten zu einer Element-Id des Profils; Slices und Elemente unterhalb von Extensions entstehen hier."""
        if id in self.knoten:
            return self.knoten[id]
        eltern_id, _, segment = id.rpartition(".")
        name, _, slice = segment.partition(":")
        if slice:
            wirt = self.sichere(f"{eltern_id}.{name}")
            knoten = self.neu(id, f"{name}:{slice}", wirt.basis, "slice")
            wirt.kinder.append(knoten)
            typen = wirt.typen()
            if len(typen) == 1:
                self.klappe_auf(knoten, typen[0], set(), 0)
            return knoten
        eltern = self.sichere(eltern_id)
        knoten = self.neu(id, name, None, "profil")
        eltern.kinder.append(knoten)
        return knoten


def label(element):
    for ext in (element or {}).get("extension", []):
        if ext.get("url") == LABEL_URL:
            teile = {e["url"]: e for e in ext.get("extension", [])}
            methode = teile["obligationPolicy"]["valueCoding"]["code"]
            dummy = next((v for k, v in teile.get("dummyValue", {}).items() if k.startswith("value")), None)
            return methode, dummy
    return None, None


def erlaubte_slices(knoten):
    return [k.name.partition(":")[2] for k in knoten.kinder
            if k.art == "slice" and (k.diff or {}).get("max") != "0" and label(k.diff)[0] != "REDACT"]


def bewerte(knoten, geerbt=None, tiefe=0):
    """Status je Knoten so, wie der PrivacyFilter ihn anwendet: Labels, max 0, geschlossenes Slicing, Extensions."""
    d = knoten.diff or {}
    methode, _ = label(d)
    relativ = knoten.id.partition(".")[2]

    if geerbt and geerbt[0] in ("entfernt", "entfernt-geerbt", "nicht-deklariert"):
        knoten.status, knoten.grund = "entfernt-geerbt", f"weil {geerbt[1]} entfernt wird"
    elif geerbt and geerbt[0] == "pseud-entfernt":
        knoten.status, knoten.grund = "entfernt-geerbt", f"weil {geerbt[1]} durch die Job-Nummer ersetzt wird"
    elif geerbt and geerbt[0] in ("ersetzt", "ersetzt-geerbt"):
        knoten.status, knoten.grund = "ersetzt-geerbt", f"weil {geerbt[1]} ersetzt wird"
    elif geerbt and geerbt[0] == "pseud-identifier":
        if knoten.name in ("system", "value"):
            knoten.status, knoten.grund = "pseud", f"Job-Nummer an {geerbt[1]}"
        else:
            knoten.status, knoten.grund = "entfernt-geerbt", f"weil {geerbt[1]} durch die Job-Nummer ersetzt wird"
    elif geerbt and geerbt[0] == "pseud":
        if knoten.name == "identifier":
            knoten.status, knoten.grund = "pseud", f"Job-Nummer an {geerbt[1]}"
        else:
            knoten.status, knoten.grund = "entfernt-geerbt", f"weil {geerbt[1]} durch die Job-Nummer ersetzt wird"
    elif methode == "REDACT" or d.get("max") == "0":
        knoten.status = "entfernt"
    elif methode == "ANONY":
        knoten.status = "ersetzt"
    elif methode == "PSEUD":
        knoten.status = "pseud"
    elif knoten.art != "slice" and knoten.name in EXTENSIONS:
        if any(k.art == "slice" for k in knoten.kinder):
            knoten.status = "nur-deklariert"
            knoten.grund = ", ".join(erlaubte_slices(knoten))
        else:
            knoten.status = "nicht-deklariert"
    elif d.get("slicing", {}).get("rules") == "closed":
        knoten.status = "nur-slices"
        knoten.grund = ", ".join(erlaubte_slices(knoten))
    elif knoten.name == "id" and tiefe >= 2:
        knoten.status = "technisch"
    else:
        knoten.status = "aus"

    if relativ in FILTER_META and knoten.status not in ("entfernt-geerbt",):
        knoten.grund = "; ".join(filter(None, [knoten.grund, FILTER_META[relativ]]))

    weiter = None
    if knoten.status == "pseud":
        # Der Filter ersetzt eine Referenz durch identifier und einen Identifier durch system und value.
        art = "pseud-identifier" if knoten.typen() == ["Identifier"] else "pseud"
        weiter = (art, geerbt[1] if geerbt else relativ)
    elif knoten.status in ("entfernt", "nicht-deklariert", "ersetzt"):
        weiter = (knoten.status, relativ or knoten.id)
    elif knoten.status in ("entfernt-geerbt", "ersetzt-geerbt"):
        weiter = ("pseud-entfernt", geerbt[1]) if geerbt[0].startswith("pseud") else geerbt
    for kind in knoten.kinder:
        bewerte(kind, weiter, tiefe + 1)


EINGRIFF = {"entfernt": "ohne", "ersetzt": "Platzhalter:", "pseud": "Job-Nummer:", "nur-slices": "nur Slices:"}


def markiere_teilweise(knoten):
    """Ein ausgeleitetes Element, unter dem eine Regel greift, heißt „teilweise ausgeleitet“, mit den Eingriffen als Grund."""
    eingriffe = {}

    def sammle(k, pfad):
        for kind in k.kinder:
            # Typ und Slice ersetzen das Element, an dem sie hängen: item[x] → itemCodeableConcept, extension → extension:id
            unter = pfad[:-1] + [kind.name] if kind.art in ("typ", "slice") else pfad + [kind.name]
            if kind.status in EINGRIFF and not kind.grund.startswith(("weil", "Job-Nummer an")):
                eingriffe.setdefault(EINGRIFF[kind.status], []).append(".".join(unter))
            else:
                sammle(kind, unter)

    for kind in knoten.kinder:
        markiere_teilweise(kind)
    if knoten.status == "aus":
        sammle(knoten, [])
        if eingriffe:
            knoten.status = "teilweise"
            teile = []
            for art, pfade in eingriffe.items():
                teile.append(f"{art} {', '.join(pfade[:6])}" + (f" +{len(pfade) - 6} weitere" if len(pfade) > 6 else ""))
            knoten.grund = "; ".join(filter(None, [knoten.grund] + teile))


def hat_diff(knoten):
    return knoten.diff is not None or any(hat_diff(k) for k in knoten.kinder)


ZAEHLUNG = {
    "ausgeleitet": {"aus", "technisch"},
    "teilweise ausgeleitet": {"teilweise", "nur-slices", "nur-deklariert"},
    "Platzhalter": {"ersetzt"},
    "Job-Nummer": {"pseud"},
    "entfernt": {"entfernt", "nicht-deklariert"},
}


def zaehle(wurzel):
    """Elemente der ersten Ebene wie in der Tabelle der AG; Extensions zählen je deklariertem Slice."""
    elemente = []
    for k in wurzel.kinder:
        if k.name in EXTENSIONS:
            elemente += [s for s in k.kinder if s.art == "slice"]
        else:
            elemente.append(k)
    return {art: sum(1 for k in elemente if k.status in stati) for art, stati in ZAEHLUNG.items()}


def chips(knoten):
    d = knoten.diff or {}
    methode, dummy = label(d)
    teile = []
    if methode:
        teile.append(f'<span class="chip label">{methode}{" " + html.escape(str(dummy)) if dummy is not None else ""}</span>')
    if d.get("max") == "0":
        teile.append('<span class="chip null">0..0</span>')
    if d.get("slicing"):
        regel = d["slicing"].get("rules", "")
        diskr = ",".join(x["path"] for x in d["slicing"].get("discriminator", []))
        teile.append(f'<span class="chip slicing">{regel} · {html.escape(diskr)}</span>')
    if d.get("mustSupport"):
        teile.append('<span class="chip ms">MS</span>')
    for schluessel, wert in d.items():
        if schluessel.startswith(("fixed", "pattern")):
            text = wert if isinstance(wert, str) else json.dumps(wert, ensure_ascii=False)
            art = "fixed" if schluessel.startswith("fixed") else "pattern"
            teile.append(f'<span class="chip wert">{art} {html.escape(text)}</span>')
    for t in d.get("type", []):
        for p in t.get("profile", []) + t.get("targetProfile", []):
            teile.append(f'<span class="chip profil" title="{html.escape(p)}">{html.escape(p.rsplit("/", 1)[-1])}</span>')
    if knoten.art == "profil":
        teile.append('<span class="chip nurprofil">nur im Profil</span>')
    return "".join(teile)


def zeile(knoten, tiefe):
    basis = knoten.basis or {}
    kurz = html.escape(basis.get("short", ""), quote=True)
    technisch = tiefe >= 2 and knoten.name in EXTENSIONS | {"id"} and not hat_diff(knoten)
    klassen = f"zeile s-{knoten.status}" + (" technisch" if technisch else "") + (" diff" if knoten.diff else "")
    grund = f'<span class="grund">{html.escape(knoten.grund)}</span>' if knoten.grund else ""
    return (
        f'<span class="{klassen}" data-id="{html.escape(knoten.id)}" title="{html.escape(knoten.id)}&#10;{kurz}">'
        f'<span class="name">{html.escape(knoten.name)}</span>'
        f'<span class="kard">{knoten.kardinalitaet()}</span>'
        f'<span class="typ">{html.escape(" | ".join(knoten.typen()))}</span>'
        f'<span class="status">{STATUS_TEXT[knoten.status]}</span>{grund}{chips(knoten)}</span>'
    )


def rendere(knoten, tiefe=0):
    if not knoten.kinder:
        return f'<div class="blatt">{zeile(knoten, tiefe)}</div>'
    offen = " open" if tiefe == 0 or hat_diff(knoten) else ""
    innen = "".join(rendere(k, tiefe + 1) for k in knoten.kinder)
    return f"<details{offen}><summary>{zeile(knoten, tiefe)}</summary>{innen}</details>"


STIL = """
body{font:13px/1.45 ui-monospace,SFMono-Regular,Menlo,monospace;margin:0;color:#1d1d1f;background:#fbfbfa}
header{position:sticky;top:0;background:#fff;border-bottom:1px solid #ddd;padding:10px 16px;z-index:2}
h1{font:600 15px system-ui,sans-serif;margin:0 0 8px}
.reiter button{font:13px system-ui,sans-serif;padding:4px 10px;margin-right:4px;border:1px solid #bbb;background:#f4f4f4;border-radius:4px;cursor:pointer}
.reiter button.aktiv{background:#1d1d1f;color:#fff;border-color:#1d1d1f}
.werkzeug{margin-top:8px;font:12px system-ui,sans-serif;display:flex;gap:14px;align-items:center;flex-wrap:wrap}
.werkzeug input[type=search]{width:260px;padding:3px 6px}
main{padding:12px 16px}
section{display:none}section.aktiv{display:block}
.zusammen{font:12px system-ui,sans-serif;margin:0 0 10px;color:#555}
.zusammen b{margin-right:12px}
details>details,details>.blatt{margin-left:20px}
summary{cursor:pointer;list-style:none}summary::-webkit-details-marker{display:none}
summary::before{content:"▸";display:inline-block;width:14px;color:#888}details[open]>summary::before{content:"▾"}
.blatt{padding-left:14px}
.zeile{display:inline-flex;gap:8px;align-items:baseline;padding:1px 6px;border-left:4px solid transparent;border-radius:2px;flex-wrap:wrap}
.zeile.diff .name{font-weight:700}
.name{min-width:14ch}.kard{color:#666;min-width:5ch}.typ{color:#7a5c00;min-width:10ch}
.status{font:600 11px system-ui,sans-serif;padding:0 6px;border-radius:8px}
.grund{color:#555;font:11px system-ui,sans-serif}
.chip{font:11px system-ui,sans-serif;padding:0 5px;border-radius:3px;border:1px solid #ccc;background:#fff}
.chip.label{border-color:#b00020;color:#b00020}.chip.null{border-color:#b00020}
.chip.slicing{border-color:#6a3fb5;color:#6a3fb5}.chip.ms{color:#555}
.chip.wert{color:#0b5c8a;border-color:#0b5c8a}.chip.profil{color:#2c6e2f}.chip.nurprofil{background:#eee}
.s-teilweise{border-left:4px dashed #2e8540}.s-teilweise .status{background:#eef5d6;color:#4d6b12;border:1px dashed #6b8f1f}
.s-aus{border-left-color:#2e8540}.s-aus .status{background:#dff0e2;color:#1e5c2b}
.s-technisch{border-left-color:#8a9bb0;color:#56657a}.s-technisch .status{background:#e6ebf1;color:#3d4b5e}
.s-entfernt{border-left-color:#c62828}.s-entfernt .status{background:#fbe0e0;color:#8e1b1b}
.s-entfernt-geerbt,.s-nicht-deklariert{border-left-color:#e7a5a5;color:#999}
.s-entfernt-geerbt .status,.s-nicht-deklariert .status{background:#f4eaea;color:#a66}
.s-ersetzt,.s-ersetzt-geerbt{border-left-color:#e08a00}.s-ersetzt .status,.s-ersetzt-geerbt .status{background:#fdecc8;color:#7a4b00}
.s-pseud{border-left-color:#1565c0}.s-pseud .status{background:#dce9f8;color:#0d3c73}
.s-nur-slices,.s-nur-deklariert{border-left-color:#6a3fb5}.s-nur-slices .status,.s-nur-deklariert .status{background:#ece3f7;color:#4a2a80}
body.ohne-technisch .technisch{display:none}
body.ohne-technisch details:has(> summary > .technisch){display:none}
body.ohne-geerbt details:has(> summary > .s-entfernt-geerbt),body.ohne-geerbt .blatt:has(> .s-entfernt-geerbt){display:none}
body.nur-aus details:has(> summary > :is(.s-entfernt,.s-entfernt-geerbt,.s-nicht-deklariert)),
body.nur-aus .blatt:has(> :is(.s-entfernt,.s-entfernt-geerbt,.s-nicht-deklariert)){display:none}
.treffer{outline:2px solid #f5c400}
.verdeckt{display:none}
"""

SKRIPT = """
const reiter=[...document.querySelectorAll('.reiter button')];
reiter.forEach(b=>b.onclick=()=>{reiter.forEach(x=>x.classList.toggle('aktiv',x===b));
 document.querySelectorAll('section').forEach(s=>s.classList.toggle('aktiv',s.id===b.dataset.ziel));});
const schalte=(id,klasse)=>{const c=document.getElementById(id);const f=()=>document.body.classList.toggle(klasse,c.checked);c.onchange=f;f();};
schalte('technisch','ohne-technisch');schalte('geerbt','ohne-geerbt');schalte('nuraus','nur-aus');
document.getElementById('alleauf').onclick=()=>document.querySelectorAll('section.aktiv details').forEach(d=>d.open=true);
document.getElementById('allezu').onclick=()=>document.querySelectorAll('section.aktiv details').forEach(d=>d.open=false);
document.getElementById('suche').oninput=e=>{
 const q=e.target.value.trim().toLowerCase();
 document.querySelectorAll('.treffer').forEach(x=>x.classList.remove('treffer'));
 document.querySelectorAll('.verdeckt').forEach(x=>x.classList.remove('verdeckt'));
 if(!q)return;
 const sec=document.querySelector('section.aktiv');
 const treffer=[...sec.querySelectorAll('.zeile')].filter(z=>z.dataset.id.toLowerCase().includes(q));
 const sichtbar=new Set();
 treffer.forEach(z=>{z.classList.add('treffer');let e=z;while(e&&e!==sec){if(e.tagName==='DETAILS'){e.open=true;}sichtbar.add(e);e=e.parentElement;}
  const d=z.closest('details');if(d&&d.firstElementChild.contains(z))d.querySelectorAll('*').forEach(x=>sichtbar.add(x));});
 sec.querySelectorAll('details,.blatt').forEach(x=>{if(!sichtbar.has(x))x.classList.add('verdeckt');});
};
"""


def seite(baeume):
    reiter, abschnitte = [], []
    for nr, (profil, baum) in enumerate(baeume):
        ziel = f"p{nr}"
        aktiv = " aktiv" if nr == 0 else ""
        reiter.append(f'<button class="{aktiv.strip()}" data-ziel="{ziel}">{html.escape(profil["name"])}</button>')
        zaehler = zaehle(baum.wurzel)
        zusammen = f"Elemente der ersten Ebene ({sum(zaehler.values())}): " + "".join(
            f"<b>{art}: {n}</b>" for art, n in zaehler.items() if n)
        kopf = (f'<p class="zusammen">{html.escape(profil["url"])} · Version {html.escape(profil.get("version", "?"))} · '
                f'Basis {html.escape(profil["baseDefinition"].rsplit("/", 1)[-1])} R4</p><p class="zusammen">{zusammen}</p>')
        abschnitte.append(f'<section id="{ziel}" class="{aktiv.strip()}">{kopf}{rendere(baum.wurzel)}</section>')
    return f"""<!DOCTYPE html>
<html lang="de"><head><meta charset="utf-8"><title>Forschungsprofile: R4-Elementbaum</title><style>{STIL}</style></head>
<body><header><h1>Forschungsprofile: alle R4-Elemente mit Privacy-Labels</h1>
<div class="reiter">{"".join(reiter)}</div>
<div class="werkzeug"><input type="search" id="suche" placeholder="Pfad suchen, z. B. identifier">
<button id="alleauf">alles auf</button><button id="allezu">alles zu</button>
<label><input type="checkbox" id="technisch"> id/extension unterhalb der Wurzel ausblenden</label>
<label><input type="checkbox" id="geerbt"> geerbt entfernte ausblenden</label>
<label><input type="checkbox" id="nuraus"> nur ausgeleitete</label></div></header>
<main>{"".join(abschnitte)}</main><script>{SKRIPT}</script></body></html>
"""


def main():
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    r4 = R4()
    baeume = []
    for pfad in sys.argv[2:]:
        profil = json.loads(Path(pfad).read_text())
        baum = Baum(profil, r4)
        bewerte(baum.wurzel)
        markiere_teilweise(baum.wurzel)
        baum.wurzel.grund = ""
        baeume.append((profil, baum))
    Path(sys.argv[1]).write_text(seite(baeume), encoding="utf-8")
    print(f"{sys.argv[1]} geschrieben: {', '.join(p['name'] for p, _ in baeume)}")


if __name__ == "__main__":
    main()
