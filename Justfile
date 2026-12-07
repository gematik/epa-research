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
