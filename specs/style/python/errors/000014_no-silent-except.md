---
id: "000014"
title: Python code does not ignore an error silently
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python code does not ignore an error silently

An `except` clause must not hold only `pass`. To ignore an error on purpose, the code must use
`contextlib.suppress` with the class of the error.

Reason: `contextlib.suppress` names the error that the code ignores, in one expression.

Test: The ruff rules `S110` and `SIM105`.
