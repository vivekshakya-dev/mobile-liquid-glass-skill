# Semantic routing

Prefer one visible glass surface per high-level action cluster. Use regular materials for content. Match physical motion to semantics; avoid ornamental looping animations.

| Intent | Route | Behavior |
|---|---|---|
| Switch top-level destinations | Floating tabs | 3–5 destinations, selected indicator glides with restrained spring; preserve label semantics, reserve safe-area space; no content obstruction. |
| Primary or contextual action | Glass button | Clear short label/icon, disabled/loading states and tactile press scale; use solid primary if contrast fails. |
| Temporary contextual options | Glass sheet/popover | Anchor to action; blur/tint only as needed; bounded optical edge; Escape/back, focus restoration and dismissal. Large content sheets stay solid/frost for readability. |
| Adjust continuous value | Slider | Normal readable rail, optically refractive thumb only; semantic min/max/value; keyboard and screen-reader increments. |
| Toggle binary state | Switch | Semantic boolean and label; moving thumb; state indicated by text/color/position, not color alone. |
| Segmented choice | Segmented control | One shared surface and moving selection; native semantics and keyboard support. |
| Search | Floating search | Keep editable text opaque and high contrast; glass exterior only. |
| Alert/menu | Contextual menu | Native accessible focus and affordances; keep destructive intent clear. |
| Status/progress | Noninteractive content | Regular non-glass, unless tightly coupled to floating controls. |

Use a bounded press spring or native animation, not overshoot on every interaction; remove motion under reduced-motion settings. A sheet needs no permanent decorative blur. Prioritize tap targets around 48 logical pixels, adequate spacing, and accessibility names.
