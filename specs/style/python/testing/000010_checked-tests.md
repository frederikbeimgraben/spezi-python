---
id: "000010"
title: The code checks also apply to the tests
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# The code checks also apply to the tests

The rules 000002, 000003, 000005 and 000006 must also apply to the code in `tests/`.

Reason: Tests are code. One set of tools then checks all code.

Test: `basedpyright` and `ruff` check `tests/`.
