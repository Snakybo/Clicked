---
displayName: Clicked Developer Documentation
tags:
  - index
---

> [!IMPORTANT]
> If you’re not a developer looking to contribute to Clicked, consider the [GitHub Wiki](https://github.com/Snakybo/Clicked/wiki) instead for guides on how to use the addon.

> [!TIP]
> This documentation was created using [SilverBullet](https://silverbullet.md/) and is best viewed and edited through the desktop application.

The developer documentation for Clicked. This documents everything from overall architecture, subsystem architecture, project setup, and architectural decisions (ADRs).

## Getting Started
* [[project-setup|Project Setup]]
* [[contributing|Contributing]]
* [[ci-pipeline|CI Pipeline]]
* [[architecture|Architecture Overview]]

## Subsystems
${query[[
  from p = tags.system
  order by p.name desc
  select "* **[[" .. p.name .. "|" .. (p.displayName or p.name) .. "]]**"
]]}

## Recent Architecture Decisions
${query[[
  from p = tags.adr
  where not string.find(p.name, "000-", 1, true)
  order by p.date desc
  limit 5
  select "* **[[" .. p.name .. "|" .. (p.displayName or p.name) .. "]]**"
]]}
