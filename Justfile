# Show all available tasks
info:
    just -l

# Build the FHIR resources using SUSHI
build:
    cd ./src/fhir && sushi -s .

# Run sushi (alias for build)
sushi:
    just build

# Install FHIR dependencies and generate missing snapshots in the local package cache
snapshots:
    cd ./src/fhir && ./snapshots.sh

# Compare docs/festlegungen_medikationsliste.md with the table in the AG Pseudonymisierung Word document
festlegungen-pruefen docx:
    python3 tools/festlegungen/festlegungen.py pruefe "{{docx}}" docs/festlegungen_medikationsliste.md

# Rewrite docs/festlegungen_medikationsliste.md from the AG Pseudonymisierung Word document
festlegungen-erzeugen docx:
    python3 tools/festlegungen/festlegungen.py erzeuge "{{docx}}" docs/festlegungen_medikationsliste.md

# Render the research profiles as a tree of all R4 elements with privacy labels (run `just build` first)
ausleitung:
    python3 tools/ausleitung/ausleitung.py tools/ausleitung/ausleitung.html \
        src/fhir/fsh-generated/resources/StructureDefinition-epa-research-medication-request.json \
        src/fhir/fsh-generated/resources/StructureDefinition-epa-research-medication-dispense.json \
        src/fhir/fsh-generated/resources/StructureDefinition-epa-research-medication.json
