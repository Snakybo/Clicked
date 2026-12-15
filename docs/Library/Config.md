This page holds configuration for your SilverBullet space. See [[^Library/Std/Config]] for all options and defaults.

Run ${widgets.commandButton "System: Reload"} to reload.

## User configuration
Anything you add to the block below is yours, edit freely.

```space-lua
-- boot: true
-- Add custom configuration here, e.g.:
-- config.set("shortWikiLinks", false)
```

## Managed by the Workbench
The block below is maintained by the ${widgets.commandButton("Configuration", "Configuration: Open")} tab of the Workbench. Prefer editing it there, although simple hand edits should survive.

```space-lua
-- managed-by: configuration-manager
-- boot: true
config.set("workbench.pinnedTags", {"page", "task"})
config.set("journal.enabled", false)
```

```space-lua
-- managed-by: workbench-schemas
-- boot: true
-- priority: -10
tag.define {
  name = "journal",
  schema = {
    type = "object",
    properties = {date = schema.date()},
  },
}
config.set({"tags", "adr", "pageDecoration", "icon"}, "pen-line")
config.set({"tags", "adr", "icon"}, "pen-line")
config.set({"tags", "glossary", "pageDecoration", "icon"}, "book-open-text")
config.set({"tags", "glossary", "icon"}, "book-open-text")
```
