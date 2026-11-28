---
id: "000008"
title: Python code raises the errors of its package and catches only named classes
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python code raises the errors of its package and catches only named classes

A Python package must have one base class for its own exceptions, for example `KitError`. Each
exception class of the package must be a subclass of this base class. The command line entry
point must catch only this base class.

An `except` clause must name a class. It must not be a bare `except`, and it must not name
`Exception` or `BaseException`. An `except` clause must not hold only `pass`. An `except`
clause that raises a new exception must use `raise ... from`. To ignore an error on purpose,
the code must use `contextlib.suppress` with the class of the error.

Reason: A caller catches each expected error of the package with one class. An unexpected
error stops the program with its traceback, so a person sees it. `from` keeps the cause of
the error.

Test: The ruff rules `E722`, `BLE001`, `B904`, `S110` and `SIM105`. A review checks the base
class and the entry point.
