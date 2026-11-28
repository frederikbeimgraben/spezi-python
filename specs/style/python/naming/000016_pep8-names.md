---
id: "000016"
title: Python names follow the PEP 8 cases
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python names follow the PEP 8 cases

Names must follow PEP 8: `snake_case` for functions, variables and modules, `PascalCase` for
classes and `UPPER_CASE` for constants.

Reason: The form of a name tells its kind.

Test: The ruff rules `N`.
