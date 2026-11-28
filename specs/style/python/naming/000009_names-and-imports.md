---
id: "000009"
title: Python names follow PEP 8 and imports are absolute
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# Python names follow PEP 8 and imports are absolute

Names must follow PEP 8: `snake_case` for functions, variables and modules, `PascalCase` for
classes and `UPPER_CASE` for constants. A name that a module does not give to other modules
must start with `_`.

An import must be absolute, for example `from package.module import name`. Code must not use
a relative import or `import *`. The imports must be in the order that ruff sorts them.

Reason: The form of a name tells its kind, and `_` tells that the name is not part of the
interface. An absolute import tells the source of a name without more context.

Test: The ruff rules `N`, `I`, `F403` and `TID252` with `ban-relative-imports = "all"`. A
review checks the names with `_`.
