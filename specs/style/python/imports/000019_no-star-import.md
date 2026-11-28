---
id: "000019"
title: Python code has no star import
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python code has no star import

Code must not use `import *`.

Reason: Each name in a module then has one import that tells its source.

Test: The ruff rule `F403`.
