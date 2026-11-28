---
id: "000009"
title: Python names follow PEP 8
kind: style
status: draft
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python names follow PEP 8

Names must follow PEP 8: `snake_case` for functions, variables and modules, `PascalCase` for
classes and `UPPER_CASE` for constants. A name that a module does not give to other modules
must start with `_`.

Reason: The form of a name tells its kind, and `_` tells that the name is not part of the
interface.

Test: The ruff rules `N`. A review checks the names with `_`.
