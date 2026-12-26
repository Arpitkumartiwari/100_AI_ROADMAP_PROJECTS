# Tradeoffs

## Decision 1: Upgrade the existing design, do not replace it
- Tradeoff: less freedom to redesign, in exchange for keeping a profile identity that already works.

## Decision 2: Progress and phases on the profile, details in the monorepo
- Tradeoff: one extra click to reach project detail, in exchange for a profile that never needs restructuring as projects grow.

## Decision 3: Edit locally with Git, not in the browser
- Tradeoff: one clone step, in exchange for preview, diff and commit history like real code.

## Decision 4: Leave the snake animation for later
- The snake loads from another user's repository. Fixing it properly needs a GitHub Action in the profile repo, so it is deferred rather than half-fixed.
