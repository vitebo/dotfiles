# Mermaid diagram types

Syntax essentials, a size budget and a checked example for each type, for Mermaid
11.17 (the version `mmdc` bundles; every example here passes `check.sh`). Read only
the section of the type you're drawing.

Contents: [flowchart](#flowchart) · [sequenceDiagram](#sequencediagram) ·
[stateDiagram-v2](#statediagram-v2) · [erDiagram](#erdiagram) ·
[classDiagram](#classdiagram) · [C4Context](#c4context) ·
[architecture-beta](#architecture-beta) · [block-beta](#block-beta) ·
[gantt](#gantt) · [timeline](#timeline) · [gitGraph](#gitgraph) ·
[journey](#journey) · [kanban](#kanban) · [pie](#pie) ·
[sankey-beta](#sankey-beta) · [xychart-beta](#xychart-beta) ·
[treemap-beta](#treemap-beta) · [radar-beta](#radar-beta) ·
[quadrantChart](#quadrantchart) · [venn-beta](#venn-beta) ·
[ishikawa-beta](#ishikawa-beta) · [mindmap](#mindmap) ·
[requirementDiagram](#requirementdiagram) · [packet-beta](#packet-beta)

## flowchart

Budget: 10 nodes. `flowchart LR` for flows and pipelines, `flowchart TD` for
decision trees and hierarchies.

```mermaid
flowchart LR
  user([Customer]) --> web[Web app]
  web --> logged{Logged in?}
  logged -->|no| login[Login page]
  logged -->|yes| orders[(Orders DB)]
  subgraph backend[Backend]
    orders
  end
```

- Shapes: `[box]`, `(rounded)`, `([stadium])` for start / end, `{decision}`,
  `[(database)]`, `((circle))`.
- Edges: `-->`, `-.->` (optional or async), `==>` (the path that matters), with a
  label `-->|text|`.
- `subgraph id[Label] ... end` groups nodes; use it instead of colors.

## sequenceDiagram

Budget: 5 participants, 12 messages. Show the main path; add `alt` only when the
question is about the branch.

```mermaid
sequenceDiagram
  autonumber
  actor U as User
  participant W as Web
  participant A as API
  U->>W: Submit login
  W->>A: POST /login
  alt valid password
    A-->>W: 200 + token
  else wrong password
    A-->>W: 401
  end
  W-)A: Log event
  Note over W,A: Over TLS
```

- `->>` call, `-->>` reply, `-)` async (no reply awaited).
- Blocks, each closed with `end`: `alt ... else ... end`, `opt ... end`,
  `loop ... end`, `par ... and ... end`.
- Aliases keep ids short: `participant A as Orders API`.
- In message text, `;` ends the statement and `#` drops the rest of the text:
  write `#59;` and `#35;`.

## stateDiagram-v2

Budget: 10 states. Always the `-v2` keyword.

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Pending: submit
  Pending --> Paid: payment ok
  Pending --> Draft: payment failed
  state stock <<choice>>
  Paid --> stock
  stock --> Shipped: in stock
  stock --> Backorder: out of stock
  Shipped --> [*]
```

- `[*]` is the start (on the left of `-->`) or the end (on the right).
- `A --> B: event` labels the transition with what triggers it.
- `state Name { ... }` nests states; `<<choice>>`, `<<fork>>`, `<<join>>` for
  branching.

## erDiagram

Budget: 6 entities. Attributes only when the question is about them, and then only
keys and the columns it's about.

```mermaid
erDiagram
  CUSTOMER ||--o{ ORDER : places
  ORDER ||--|{ ORDER_ITEM : contains
  PRODUCT ||--o{ ORDER_ITEM : "appears in"
  ORDER {
    int id PK
    int customer_id FK
    string status "draft, paid or shipped"
  }
```

- Cardinality, written on each side of the line: `||` exactly one, `o|` / `|o`
  zero or one, `o{` / `}o` zero or more, `|{` / `}|` one or more.
- `--` identifying relationship, `..` non-identifying.
- Every relationship needs a label after `:`, quoted when it has spaces.
- Attributes: `type name`, then optionally `PK`, `FK`, `UK` and a quoted comment.

## classDiagram

Budget: 6 classes, only the members the question needs.

```mermaid
classDiagram
  class Order {
    +id: int
    +total() Money
  }
  class Repository~T~ {
    +all() List~T~
  }
  Entity <|-- Order
  Order "1" *-- "many" Item : contains
  Order ..> Money
```

- Relations: `<|--` inheritance, `*--` composition, `o--` aggregation, `-->`
  association, `..>` dependency, `..|>` implements.
- Cardinality in quotes on each end; generics with `~T~`.

## C4Context

Budget: 6 elements. Experimental in Mermaid: the layout can't be steered much; for
a simple context, a `flowchart` with subgraphs often reads better.

```mermaid
C4Context
  title Orders, system context
  Person(customer, "Customer")
  System(shop, "Shop", "Takes orders")
  System_Ext(pay, "Payment provider")
  Rel(customer, shop, "Orders from")
  Rel(shop, pay, "Charges cards with")
```

- Elements: `Person`, `System`, `System_Ext`, `SystemDb`; `Rel(from, to, "label")`.
- Other levels: `C4Container`, `C4Component`, `C4Dynamic`, `C4Deployment`.

## architecture-beta

Budget: 8 services. Only the `architecture-beta` keyword works, and mistakes render
Mermaid's error diagram with exit 0 (`check.sh` catches it).

```mermaid
architecture-beta
  group cloud(cloud)[Cloud]
  service web(internet)[Web] in cloud
  service api(server)[API] in cloud
  service db(database)[DB] in cloud
  web:R --> L:api
  api:R --> L:db
```

- Icons: `cloud`, `database`, `disk`, `internet`, `server`.
- Edges name the side of each end (`T`, `B`, `L`, `R`): `a:R --> L:b`; `--` for
  no arrow.

## block-beta

Budget: 9 blocks. For a fixed grid (layers, a screen); `flowchart` lays out
automatically and fits most other cases better.

```mermaid
block-beta
  columns 3
  web["Web"] api["API"] db[("DB")]
  web --> api
  api --> db
```

- `columns N` sets the grid; blocks fill it in order.

## gantt

Budget: 10 tasks.

```mermaid
gantt
  title Release 2.0
  dateFormat YYYY-MM-DD
  axisFormat %d/%m
  excludes weekends
  section Backend
    API changes: api, 2026-01-05, 5d
    Migration: crit, after api, 2d
  section Frontend
    New screens: web, 2026-01-07, 6d
  section Launch
    Release: milestone, after web, 0d
```

- A task: `Name: [tags,] [id,] start, duration`; start is a date in `dateFormat` or
  `after id`.
- Tags: `done`, `active`, `crit`, `milestone`.

## timeline

Budget: 8 periods. For order and milestones; `gantt` when durations matter.

```mermaid
timeline
  title Platform history
  2024 : Monolith
  2025 : Payments split out
       : Kubernetes
  2026 : Event bus
```

- `period : event`; more events for the same period on the next lines, starting
  with `:`.

## gitGraph

Budget: 3 branches, 10 commits.

```mermaid
gitGraph
  commit id: "init"
  branch feature
  commit id: "add API"
  checkout main
  commit id: "hotfix"
  merge feature
```

- `commit`, `branch name`, `checkout name`, `merge name`; `commit id: "text"` names
  a commit.

## journey

Budget: 3 sections, 8 tasks.

```mermaid
journey
  title Checkout
  section Cart
    Add item: 5: Shopper
    Apply coupon: 2: Shopper
  section Payment
    Enter card: 3: Shopper, Bank
```

- `Task: score: actors`, score from 1 (bad) to 5 (good).

## kanban

Budget: 4 columns, 10 cards.

```mermaid
kanban
  todo[To do]
    t1[Write docs]
  doing[In progress]
    t2[Migrate DB]
  done[Done]
    t3[Ship API]
```

- Columns at the first level, cards indented under them; every item has an id.

## pie

Budget: 6 slices; group the small ones into "Other".

```mermaid
pie title Errors by cause
  "Timeout": 42
  "Auth": 12
  "Other": 6
```

- `"Label": value`, with the colon: without it, the error diagram with exit 0.

## sankey-beta

Budget: 12 flows.

```mermaid
sankey-beta
Visits,Signup,300
Visits,Bounce,700
Signup,Paid,60
```

- CSV lines `source,target,value`, not indented; quote a name with a comma.

## xychart-beta

Budget: 12 points per series, 2 series.

```mermaid
xychart-beta
  title "Deploys per month"
  x-axis [jan, feb, mar, apr]
  y-axis "Deploys" 0 --> 40
  bar [12, 18, 25, 31]
  line [10, 15, 22, 30]
```

- `x-axis [categories]` or `x-axis min --> max`; `bar` and `line` series.

## treemap-beta

Budget: 3 levels, 12 leaves.

```mermaid
treemap-beta
"Cloud cost"
    "Compute"
        "API": 40
        "Workers": 25
    "Storage": 20
```

- Quoted names; indentation is the hierarchy; values only on leaves.

## radar-beta

Budget: 6 axes, 3 curves.

```mermaid
radar-beta
  title Queue options
  axis speed["Speed"], cost["Low cost"], ops["Easy to run"]
  curve a["Kafka"]{5, 2, 2}
  curve b["SQS"]{3, 4, 5}
  max 5
```

- `axis id["Label"], ...`; `curve id["Label"]{values in axis order}`; `max` sets
  the scale.
- Name every axis so that more is better ("Low cost", not "Cost"), or the shapes
  read backwards.

## quadrantChart

Budget: 10 points.

```mermaid
quadrantChart
  title Effort vs impact
  x-axis Low effort --> High effort
  y-axis Low impact --> High impact
  quadrant-1 Plan
  quadrant-2 Do first
  quadrant-3 Maybe later
  quadrant-4 Skip
  Cache: [0.2, 0.8]
  Rewrite: [0.9, 0.6]
```

- Quadrants: 1 top right, 2 top left, 3 bottom left, 4 bottom right.
- Points `Name: [x, y]`, from 0 to 1.

## venn-beta

Budget: 3 sets.

```mermaid
venn-beta
  set web["Web"]
  set mobile["Mobile"]
  union web,mobile["Both"]
```

- `set id["Label"]`; `union a,b["Label"]` labels the overlap.

## ishikawa-beta

Budget: 4 categories, 2 causes each.

```mermaid
ishikawa-beta
  Slow checkout
    People
      No on-call
    Process
      Manual deploys
    Tech
      N+1 queries
```

- The problem first, categories indented under it, causes under each category.

## mindmap

Budget: 3 levels, 15 nodes.

```mermaid
mindmap
  root((Release 2.0))
    Backend
      API
      Migration
    Frontend
      Screens
    Docs
```

- Exactly one root; indentation is the hierarchy; node shapes as in flowchart.

## requirementDiagram

Budget: 6 requirements and elements.

```mermaid
requirementDiagram
  requirement login {
    id: 1
    text: Users log in with SSO
    risk: medium
    verifymethod: test
  }
  element auth_service {
    type: service
  }
  auth_service - satisfies -> login
```

- `risk`: `low`, `medium`, `high`; `verifymethod`: `analysis`, `inspection`,
  `test`, `demonstration`.
- Relations: `satisfies`, `traces`, `contains`, `derives`, `refines`, `verifies`,
  `copies`.

## packet-beta

Budget: one header or message.

```mermaid
packet-beta
  title TCP header, first words
  0-15: "Source port"
  16-31: "Destination port"
  32-63: "Sequence number"
```

- `start-end: "Field"` in bits, in order.
