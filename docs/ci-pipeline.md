---
displayName: CI Pipeline
tags:
  - getting-started
---
Changes are automatically built when pushed using GitHub actions.

## `ci.yaml`
Build and package the addon for use in WoW. This does not upload anything for users and only stores the bundle as an action artifact.

## `release.yaml`
Build and package the addon for use in WoW. This will upload the addon for users to a GitHub release, CurseForge, and Wago. The changelog is also processed in order to only show recent changes in the version.

## `lint.yaml`
Runs the [wowlua-ls](https://tradeskillmaster.github.io/wowlua-ls/) linter on the code base, listing warnings and errors. Warnings and errors will also show up as annotations within the pull request or commit.
