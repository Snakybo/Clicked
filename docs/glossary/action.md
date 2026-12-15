---
displayName: Action
tags:
- glossary
---
An Action describes an individual segment within an [[glossary/action-set|Action Set]]. Where each Action Set describes an entire slash command within a macro, an Action describes a single..  action within that command. Actions are delimited using a semicolon (`;`).

For example, the following macro contains two actions:
```
/cast [@mouseover] Holy Light; Holy Shock
```

1. `[@mouseover] Holy Light`
2. `Holy Shock`

Within the code base, Actions are polymorphic. Because each type of action relies on different data in order to construct a macro, it serves as a base type. The Action is then extended by more specific types, for example:
* `CastAction`
* `UseAction`
* `CancelAuraAction`
* ...