# Tradeoffs

## Decision 1: JSON data file, generated Markdown log
- Tradeoff: one extra generation step, in exchange for a log that can never disagree with the data.

## Decision 2: Single validation loop
- Tradeoff: slightly denser code, in exchange for one pass that validates, counts and builds rows.

## Decision 3: Own .venv for this project
- Tradeoff: one setup step per project, in exchange for isolated packages — pytest here cannot break another project.

## Decision 4: No database or web UI yet
- A file and a script are enough at this scale; a UI can come when the data outgrows it.
