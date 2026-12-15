---
displayName: Key
tags:
  - glossary
children:
  - action-set
---
A Key represents the top-level data structure for keybinds, it consists out of a reference to a physical button, and a list of [[glossary/action-set|Action Sets]] to execute when that physical button is pressed.

It’s possible to create multiple top-level Key objects referencing the same physical key, to handle this in a predictable manner, each Key requires a stable sort-able value, in the form of a priority. A higher priority will make the Key appear first in the resulting macro. When multiple priorities match, we fall back to the Key UID to determine order.
