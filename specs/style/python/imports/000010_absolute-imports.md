---
id: "000010"
title: Python imports are absolute and sorted
kind: style
status: draft
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python imports are absolute and sorted

An import must be absolute, for example `from package.module import name`. Code must not use
a relative import or `import *`. The imports must be in the order that ruff sorts them.

Reason: An absolute import tells the source of a name without more context. One order keeps
the diffs of imports small.

Test: The ruff rules `I`, `F403` and `TID252` with `ban-relative-imports = "all"`.
