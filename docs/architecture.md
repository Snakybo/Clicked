---
displayName: Architecture Overview
tags:
  - architecture
---
> [!NOTE]
> This section describes the architecture of Clicked 2.0, which is a work-in-progress. It does not necessarily align with how Clicked 1.X operates.

## Data types
The core of Clicked consists out of thee data types:

* `Key`
* `ActionSet`
* `Action`

A `Key` describes the relationship between a physical button press to a list of actions to perform.
```lua
--- @class Key
--- @field key string
--- @field actions ActionSet[]
```

An `ActionSet` lists several actions of the same type which should be executed. An action type could be `cast`, `use`, `cancelaura`, etc. An action set is basically a single line within the resulting macro.

For example, the following macro consists out of two action sets (`use` and `cast`):
```
/use 14
/cast Holy Light
```

```lua
--- @class ActionSet
--- @field type string
--- @field actions Action[]
```

Finally, an `Action` describes an individual segment within a command.

The following macro consists out of a single action set, with two distinct actions. Each segment (delimited by `;` is a separate action).
```
/cast [@mouseover] Holy Light; Holy Light
```

```lua
--- @class Action
--- @field load LoadConditionSet
--- @field flags? UnitFlags
--- @field target? string
```

Actions are a bit special because its a base type. Some action types require additional data in order to construct a macro, for example, a `/cast` action needs to know the spell name.

This means that action types actually look something like this:
```lua
--- @class CastAction : Action
--- @field name string
--- @field id? integer

--- @class CancelAuraAction : Action
--- @field name string
--- @field id? integer
```

## Data flow
```mermaid
flowchart LR
  subgraph SavedVariables
    Global[(Global)]
    Profile[(Profile)]
  end
  Global -->|reads| Datastore[(Datastore)]
  Profile -->|reads| Datastore
  Virtual[(Virtual)] -->|reads| Datastore
  Datastore --> Filter
  subgraph Processor
    Filter --> Combine
    Combine --> Serialize
    Serialize --> apply([Apply])
  end
```
