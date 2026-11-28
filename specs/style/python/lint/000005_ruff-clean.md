---
id: "000005"
title: ruff reports no warning
kind: style
status: approved
owner: frederikbeimgraben
updated: 2026-11-28
implementation: null
scope:
  - specs/
---

# ruff reports no warning

`ruff check` must report 0 warnings with the rule selection in `pyproject.toml`. The selection
must be an explicit list of rules, and it must contain these rules:

| Rule | Checks |
| --- | --- |
| `E722`, `BLE001` | An `except` clause names a concrete class. |
| `S110`, `SIM105` | An `except` clause does not hold only `pass`. To ignore an error, code uses `contextlib.suppress`. |
| `B904` | An `except` clause that raises a new exception uses `raise ... from`. |
| `N` | Names follow the PEP 8 cases. |
| `TID252` with `ban-relative-imports = "all"` | Imports are absolute. |
| `F403` | Code has no star import. |
| `I` | Imports are in the order of ruff. |
| `PT009`, `PT027` | A test does not use the checks of `unittest` (spec 000009). |

Code must not turn off a rule with `# noqa`, except for a rule that the code cannot obey, with the
rule code in the comment.

Reason: An explicit list stays the same when a new ruff version changes its default rules.

Test: `ruff check`.
