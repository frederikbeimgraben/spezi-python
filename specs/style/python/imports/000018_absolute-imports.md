---
id: "000018"
title: Python imports are absolute
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python imports are absolute

An import must be absolute, for example `from package.module import name`. Code must not use a
relative import.

Reason: An absolute import tells the source of a name without more context.

Test: The ruff rule `TID252` with `ban-relative-imports = "all"`.
