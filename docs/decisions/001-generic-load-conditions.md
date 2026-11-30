---
displayName: "ADR-001: Generic Load Conditions"
id: ADR-001
summary: "Merge load conditions into a single data type, make everything multi-select."
status: accepted
date: "2026-11-28"
decision-makers:
  - Snakybo
tags:
  - adr
  - load-conditions
---
## Context
Load conditions are a bit of a convoluted mess due to various changes and additions made to them over the years. This has led to the existence of various data types that differ only slightly.

This makes it hard to maintain and extend. As they require separate logic to handle, it’s hard to simplify binding processor code that parses them. Additionally, load conditions are a bit of a misnomer, it includes both load conditions AND macro conditionals in the same table. That makes it even harder to simplify parsing logic as they should follow completely different code paths.

## Decision
Refactor load conditions so that there’s one standardized data type. Additionally, split load and macro conditionals into separate tables.

It’s also useful to remove the `single` and `multiple` value split from the data, leaving a hybrid `value` field. The code internally mostly already works with a table value, so this would simplify that.

In the UI the entire single/multi-select logic could  be combined as well, leaving only the multi-select mode.

## Alternatives Considered
### Keep it as-is
Code that deals with this is not touched frequently, so it’s not really a pain point. However with the Clicked 2.0 work under way, this is the perfect time to tackle longstanding tech debt.

## Consequences
### Positive
* Much simpler load and macro conditional logic, as everything is standardized.
* Fewer clicks in the UI as single/multi-select is merged.
* Negation support for all options instead of hacked into some fields but not others.

### Trade-offs
* A relatively complex migration to:
  * Split `load` into `load` and `conditionals`
  * Reformat many data types into one
  * Convert most values into enum flags
