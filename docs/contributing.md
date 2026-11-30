---
displayName: Contributing
tags:
  - getting-started
---
> [!TIP]
> This documentation was created using [SilverBullet](https://silverbullet.md/) and is best viewed and edited through the desktop application.

## Code Standards
Clicked follows (in my opinion) a strict but clean set of code standards. It ships with an `.editorconfig` file so most stylistic standards will be applied automatically if your IDE supports it.

### Layout
* **Do** use tabs, **not** spaces.
* **Do** end files with a new line.
* **Do** use a maximum of 160 characters per line.
* **Do not** leave trailing white-space at the end of a line.

### Naming Conventions
* **Do not** use non-alphanumeric characters.
* **Do not** use identifiers that conflict with built-in keywords.
* **Do** use PascalCase for function definitions.
* **Do** use PascalCase for type definitions.
* **Do** use PascalCase for enum values.
* **Do** use camelCase for fields.

#### Comments & annotations
_Comments should be helpful and never state the obvious (e.g. echo the name of a function). Instead describe the reason or context why it’s needed, and the reasoning behind technical choices._

* **Do** insert a white-space after `---`.
* **Do** annotate every function with `@param` and `@return`.
* **Do** add comments to public functions (i.e. those in the `Clicked` table).

#### Code
* **Do not** use truey/falsey `nil` checks, use the written out form (`if value ~= nil` and not `if value`)
* **Do not** use in-line callback functions, always define a (local) function.

## Best Practices
### Logging
Clicked includes the [LibLog](https://github.com/Snakybo/LibLog) logging library, which supports multiple log levels intended for development purposes (i.e. are not visible to users by default). Use logging with these levels liberally as long as the log could be helpful in future debugging.

## Pull Requests
**Prerequisites:**
1. Have Git [Installed](https://git-scm.com/install) and [set up](https://git-scm.com/book/en/v2/Getting-Started-First-Time-Git-Setup).
2. Have a [GitHub account](https://github.com/signup).
3. Have [Forked](https://github.com/Snakybo/Clicked/fork) the Clicked repository.
4. Have your development environment and Clicked project [[project-setup|set up]].

Commit your changes to your own fork and open a pull request when ready.
