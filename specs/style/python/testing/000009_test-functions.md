---
id: "000009"
title: A Python test is a pytest function with assert
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# A Python test is a pytest function with assert

A Python test must be a function with the name `test_<behavior>`. It must check a result with
`assert`. It must not be in a class and must not use `unittest`.

Reason: A function with a name for its behavior is the smallest test, and a spec can name it as
`<file>:<function>`.

Test: The ruff rules `PT009` and `PT027` find `unittest` checks. A review finds a test in a class.
