# Architecture

## How one profile visit flows
1. A recruiter opens github.com/Arpitkumartiwari.
2. GitHub renders the profile README from the special `Arpitkumartiwari/Arpitkumartiwari` repository.
3. The banner, About Me and AI Engineering section load first, with progress badges and a monorepo button.
4. Clicking the button lands in the 100 AI Roadmap Projects monorepo, where each project folder carries its own README and docs.
5. Stats, trophies, tool icons and contact links follow below.

## Where things come in
- Data: roadmap progress (2/100) and phase status, updated manually as projects complete.
- Model: none in this project; this is the showcase layer.
- Tools: Markdown, HTML, shields.io badges, Git.
