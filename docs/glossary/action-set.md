---
displayName: Action Set
tags:
  - glossary
children:
  - action
---
An Action Set represents a single command within a macro. It consists out of a list of [[glossary/action|Actions]], which are combined into a single slash command.

An Action Set can only contain Actions of one type, i.e. an Action Set that was created for a `cast` Action, cannot also contain `use` Actions, that requires a second Action Set as it’s a separate slash command.

Consider the following macro:
```
/use 14
/cast Holy Light
```

It consists out of two Action Sets:
1. `use`
2. `cast`

An Action Set can contain an unlimited number of Actions, as long as the resulting macro stays within 255 characters. Note that that includes **all** Action Sets for a given key. Two Action Sets that each result in a macro of `255` characters is still too long.

Action Sets are generated in order of appearance within a [[glossary/key|Key]] and can be freely reordered.