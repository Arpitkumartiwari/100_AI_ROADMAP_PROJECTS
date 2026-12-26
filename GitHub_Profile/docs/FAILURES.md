# Failures

## Failure 1: First AI section looked plain and off-design
- What went wrong: the first version was a long paragraph with a project table, which rendered as a wall of text next to the visual stats sections.
- Why it happened: content was written before matching the profile's existing visual language.
- Fix: redesigned with centered progress badges, a short intro, a monorepo button and phase pills in the same colours.
- Test added: screenshot preview review before every push.

## Failure 2: Project details would not scale
- What went wrong: listing each completed project on the profile would need constant edits and clutter the page past 100 projects.
- Fix: removed per-project details; the profile shows progress and phases only, detail lives in the monorepo.
