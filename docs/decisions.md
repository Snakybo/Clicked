---
displayName: Architecture Decision Records
---
This contains a record of major design decisions made in Clicked. Copy [[decisions/000-adr-template|ADR-000: ADR Template]] when proposing a new architectural change.

${query[[
  from p = tags.adr
  where not string.find(p.name, "000-adr-template", 1, true)
  order by p.id desc
  select {
    ADR = "[[" .. p.name .. "|" .. p.id .. "]]",
    Decision = p.summary,
    Status = p.status,
    Date = p.date
  }
]]}
