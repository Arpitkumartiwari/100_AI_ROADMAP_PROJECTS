# Failures

## Failure 1: Progress header showed 0
- What went wrong: the log header was built before the counting loop, so it captured count = 0.
- Why it happened: code order — header first, counting later.
- Fix: collect rows in the loop, build the header after it with the final count.
- Test added: generated log checked against the printed progress.

## Failure 2: Table rows missing outer pipes
- What went wrong: rows lacked leading/trailing `|`, so Markdown would not render a table.
- Fix: row format corrected and verified in the generated log.
