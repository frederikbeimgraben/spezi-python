---
id: "000020"
title: Python imports are in the order of ruff
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python imports are in the order of ruff

The imports of a module must be in the order that ruff sorts them.

Reason: One order keeps the diffs of imports small.

Test: The ruff rules `I`.
