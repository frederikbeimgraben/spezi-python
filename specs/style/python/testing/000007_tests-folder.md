---
id: "000007"
title: Python tests are files test_<topic>.py in tests/
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python tests are files test_<topic>.py in tests/

Python tests must be in the folder `tests/` in the root of the project, next to `src/`. A test
file must have the name `test_<topic>.py`.

Reason: One place for tests makes the test of a rule easy to find.

Test: `pytest` finds the tests. A review checks the folder and the names of the files.
