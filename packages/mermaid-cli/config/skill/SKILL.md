---
name: mermaid
description: Creates Mermaid diagrams that stay small and focused on one question, after weighing every Mermaid diagram type and asking the user which one to draw, with a recommendation; checks every diagram with the local Mermaid CLI (mmdc) and looks at its render before delivering it. Use when the user asks for a diagram, flowchart, sequence diagram, ER or data model diagram, state machine, architecture or flow visualization, or Mermaid code, or to fix, change or render a Mermaid diagram (SVG, PNG, PDF).
---

# Mermaid diagrams

Three rules come before everything else:

1. **Small and focused.** A diagram answers one question, the one the user asked;
   everything else stays out. A diagram that covers the whole system is hard to
   read: cut, group or split it instead.
2. **The user picks the type, from your recommendation.** Weigh every type in the
   table below, recommend the best one for this case and ask.
3. **Every diagram passes `check.sh` (mmdc) and you look at its render before the
   user gets it.** If mmdc isn't installed, stop and say so; never hand over an
   unchecked diagram.

Steps: question → type → ask → draw → check → look → deliver. A diagram the user
brings (to fix, change or render) skips the first three steps, but still gets
checked and looked at, and a change keeps it as small as it was.

## 1. The question

Before choosing anything, write down in one sentence what the reader must
understand after looking at the diagram: "how a login request gets a token", not
"the auth system". It comes from what the user asked, not from everything you found
in the code. When the request is broad ("diagram the system"), propose a focused
question in step 3 instead of drawing the whole.

## 2. The type

Go through the whole table, not just flowchart and sequence: pick the type whose
main element is what the question is about, and keep one to three runners-up that
also fit.

| The question is about | Type |
|---|---|
| steps, decisions, a process, what leads to what | `flowchart` |
| messages between parts in time order: requests, events, a protocol | `sequenceDiagram` |
| how one thing's status changes: a lifecycle | `stateDiagram-v2` |
| data: entities or tables and how they relate | `erDiagram` |
| code structure: classes, interfaces, inheritance | `classDiagram` |
| a system in its context: people, systems, external services | `C4Context` |
| infrastructure: services, databases, networks | `architecture-beta` |
| parts laid out in a fixed grid: layers, a screen | `block-beta` |
| work over time: durations, dependencies, deadlines | `gantt` |
| events or milestones in order, without durations | `timeline` |
| branches and merges | `gitGraph` |
| how a user feels across the steps of a task | `journey` |
| tasks by status | `kanban` |
| shares of one whole | `pie` |
| amounts that split and flow on: funnels, budgets | `sankey-beta` |
| values across a series: a trend, a comparison per category | `xychart-beta` |
| shares in a hierarchy: cost by area, then by service | `treemap-beta` |
| options scored on several dimensions | `radar-beta` |
| items placed on two axes: effort and impact | `quadrantChart` |
| overlap between groups | `venn-beta` |
| the causes of a problem | `ishikawa-beta` |
| ideas or topics as a tree | `mindmap` |
| requirements and what satisfies them | `requirementDiagram` |
| the bit layout of a header or message | `packet-beta` |

`zenuml` is another syntax for sequence diagrams: use `sequenceDiagram`. Types with
`-beta` in the keyword, and `kanban`, are the newest: where another tool renders
the Mermaid (GitHub, GitLab, a wiki), it may run an older Mermaid that shows an
error instead, so say so when you recommend one for such a place.

## 3. Ask

Ask with AskUserQuestion, one question, in the user's language:

- The question states the focus and what stays out, so the user can correct it
  (eg "A diagram of how a login gets a token, leaving out password reset. Which
  type?").
- The options: your recommendation first, its label ending in "(Recommended)",
  then the runners-up. Each description says, in one line, what that diagram
  would show in this case.

If the user already named the type, use it without asking; if another one fits
clearly better, ask with both, yours recommended. Without AskUserQuestion, ask the
same in a message and wait for the answer.

## 4. Draw

Read the chosen type's section in [types.md](types.md) (syntax, budget, a checked
example), then draw within its budget. In general:

- Size: about 10 nodes, 5 participants or 6 entities at most; fewer is better.
- Over budget: leave out what doesn't answer the question (error paths, retries,
  logging, auth, config, every field), unless the question is about it; collapse a
  group into one node; or split into an overview plus zoom-ins, offered and not
  drawn unasked. Say in one line what was left out.
- Labels: a few words, the user's own terms, in the language of where the diagram
  goes (the document's, or the conversation's in chat).
- One direction: `LR` for flows and pipelines, `TD` for hierarchies and decision
  trees. Declare things in flow order, so lines don't cross.
- No colors, `classDef`, styles or themes, unless they carry something the
  question needs (eg the part that changed).

Syntax that breaks the render or silently draws something else (each one checked
with mmdc):

- Quote a label with punctuation such as `( ) [ ] { } : ;`: `a["Call f(x)"]`, and
  edge labels too: `a -->|"retry (3x)"| b`.
- Double quotes inside a quoted label vanish: write `#quot;`.
- `end` (lowercase) can't be a node or participant id: `done[End]`.
- Spaces around edges: `a---ops` draws a circle-ended edge to a node `ps`.
- Ids are letters, digits, `_` and `-`, without spaces; the text goes in the label.
- In `sequenceDiagram` messages, `;` ends the statement and `#` drops the rest of
  the text: write `#59;` and `#35;`.
- In `erDiagram`, every relationship needs a label (`: places`, quoted with
  spaces) and every attribute a type (`int id PK`).
- Close every `subgraph`, `alt`, `opt`, `loop` and `par` with `end`.
- Accents and other non-ASCII text are fine in labels.

## 5. Check

Run every diagram through the checker, from stdin:

```bash
bash ~/.claude/skills/mermaid/check.sh - <<'EOF'
flowchart LR
  a --> b
EOF
```

or a file: `check.sh diagram.mmd`, or `check.sh doc.md` for every ```` ```mermaid ````
block of a Markdown file (after editing one, check the file itself).

- `INVALID` with mmdc's error: the line counts from the diagram's first line (the
  failing block's, in a Markdown file) and the caret shows where parsing stopped.
  Fix it and run again until `OK`.
- `INVALID ... error diagram`: a syntax error mmdc rendered instead of reporting;
  look for the mistake in the type's syntax in types.md.
- Exit 2: mmdc isn't installed. Stop and tell the user (the dotfiles package
  `mermaid-cli` installs it).

## 6. Look

`OK` lists one PNG per diagram: open each one with Read before delivering, and
check that:

- every node, label and arrow is the one you wrote, nothing extra or missing (some
  mistakes render without an error);
- the labels are readable and the lines don't tangle;
- it reads in a few seconds without zooming.

If it looks crowded, cut it down (step 4) and check again.

## 7. Deliver

- In chat or a Markdown file: a ```` ```mermaid ```` block, after one line saying
  what it shows and, when something was left out, what.
- As an image, only when asked, to the path the user names, from the checked code:
  `mmdc -q -i - -o <path>.svg <<'EOF'` (or `.png` / `.pdf`). Options: `-b
  transparent`, `-t dark`, `-s 2` for a sharper PNG, `-f` to fit a PDF to the
  diagram.
- Leave no `.mmd` files or renders in the project unless the user asked for them.
