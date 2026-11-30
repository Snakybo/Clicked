---
displayName: "ADR-002: Flags for Unit State"
id: ADR-002
summary: "Combine target vitals and hostility into enum flags."
status: accepted
date: "2026-11-28"
decision-makers:
  - Snakybo
tags:
  - adr
  - targets
---
## Context
Targets almost all contain two additional fields:
* `hostility` - `ANY`, `HELP`, or `HARM`
* `vitals` - `ANY`, `ALIVE`, or `DEAD`

With the recent refactor of load condition values into flags ([[decisions/001-generic-load-conditions|ADR-001: Generic Load Conditions]]), the same could easily be done here. Simplify storage and parsing logic using enum flags.

## Decision
Combine the `hostility` and `vitals` field into a single `state` field that contains enum flags for the four available combinations.

## Alternatives Considered
### Keep it as-is
Code that deals with this is not touched frequently, so it’s not really a pain point. However with the Clicked 2.0 work under way, this is the perfect time to tackle longstanding tech debt.

**Change to flags but keep separate fields**
Might be somewhat more explicit, but since there are only two available values per field, that seems overkill. I don’t foresee additional data being required for only one of the two fields.

### Use `boolean?` fields instead of strings
Keep the separate fields, but use a `boolean?` instead to indicate the `ANY`, `HELP`, or `HARM` selection. This feels hacky.

## Consequences
### Positive
* Data storage is slightly smaller as its a single integer field instead of two string fields.

### Trade-offs
* More difficult value parsing, as they’re now flags, you can’t just do `if vitals == “ALIVE” then`, either `bit.band` in-place, or helper functions.
* Additional complexity if we ever require additional data for one of the two fields.
