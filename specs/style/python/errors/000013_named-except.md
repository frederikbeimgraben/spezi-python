---
id: "000013"
title: An except clause names a concrete class
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# An except clause names a concrete class

An `except` clause must name a class. It must not be a bare `except`, and it must not name
`Exception` or `BaseException`.

Reason: A clause that catches all errors also catches the errors that nobody expected.

Test: The ruff rules `E722` and `BLE001`.
