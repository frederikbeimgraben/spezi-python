---
id: "000015"
title: A new exception in an except clause names its cause
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# A new exception in an except clause names its cause

An `except` clause that raises a new exception must use `raise ... from`.

Reason: `from` keeps the cause of the error in the traceback.

Test: The ruff rule `B904`.
