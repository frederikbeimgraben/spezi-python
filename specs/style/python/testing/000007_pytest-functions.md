---
id: "000007"
title: Python tests are pytest functions in tests/
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python tests are pytest functions in tests/

Python tests must run with pytest. The tests must be in the folder `tests/` in the root of the
project, next to `src/`. A test file must have the name `test_<topic>.py`. When the package
below `src/` has a subpackage, the folders below `tests/` must have the same structure as the
folders of the package. Else each test file must be directly in `tests/`.

A test must be a function with the name `test_<behavior>`, and it must check a result with
`assert`. A test must not be in a class and must not use `unittest`.

The rules 000002, 000003, 000005 and 000006 also apply to the code in `tests/`.

Each test that a spec names in `tests` must exist and pass. This rule sets no coverage value.

Reason: One place and one form for tests make the test of a rule easy to find. A spec names
its tests, so each rule has a test without a coverage value.

Test: `pytest`. The ruff rules `PT009` and `PT027` find `unittest` checks. A review checks the
folders, the names and the classes.
