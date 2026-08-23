# SPEC — Feature `adding-gemini`: Google Gemini Enterprise Ecosystem section

**Status:** In progress · **Branch:** `feature/adding-gemini` · **Parent spec:** `../../SPEC.md`

## 1. Goal

Add a new top-level section to `ai-concepts.html` that explains the **Google Gemini Enterprise ecosystem** as a concrete, vendor-specific instance of the abstract concepts the guide already teaches (agents, runtime harness, evaluation harness, swarms). A reader who finishes sections 1–3 should be able to read section 4 and map every Google product name onto a concept they already understand.

Non-goals: product marketing, exhaustive pricing tables, step-by-step tutorials, or anything that requires external assets.

## 2. Placement and numbering

| # | Section | Change |
|---|---|---|
| 1–3 | Agents / Harness / Swarms | unchanged |
| **4** | **Google Gemini Enterprise Ecosystem** | **new** — inserted after Swarms |
| 5 | Summary & Comparison | renumbered from 4; gains one row |
| 6 | Architecture Examples (Appendix) | renumbered from 5 |

## 3. Anchors (contract with nav + `sections[]`)

All new anchors use the `ge-` prefix, in document order:

```
ge-what          What is Gemini Enterprise?  (section head + lineage timeline)
ge-layers        The Three Layers            (app / agent platform / infrastructure)
ge-app           The Workplace App           (search, connectors, prebuilt agents, Agent Studio no-code mode (ex-Agent Designer), Gallery, editions)
ge-platform      The Agent Platform          (ADK, Agent Studio, Agent Engine runtime, Memory Bank, Sessions, Model Garden)
ge-governance    Governance & Operations     (Agent Gateway, Identity, Registry, Model Armor, observability, evaluation, simulation)
ge-protocols     Open Protocols: A2A & MCP
ge-devtools      Developer Tooling           (Gemini CLI → Antigravity, Code Assist, Data Agent Kit)
ge-mapping       Mapping to This Guide       (table: guide concept → Google component)
ge-considerations Considerations & Caveats
```

All nine are added to `#nav` (group `g-gemini`) and to `sections[]`.

## 4. Visual vocabulary

- Section colour: **blue/accent** (`stag-blue`, `nb-blue`, `pill-blue`, `bl-accent`, `callout-blue`) — this is an *agents-in-practice* section, so it reuses the Agents colour rather than adding a palette entry. Green/cyan/amber/rose keep their existing meanings inside the section (runtime, eval, swarm, risk).
- Components: `.layer` stack for the three-layer model, `.grid2/.grid3` + `.card` for component catalogues, `.table-wrap` for the mapping table, `.callout-rose` for caveats, `.hbox` for the closing synthesis.
- No new CSS rules unless a genuinely missing component is needed; prefer none.

## 5. Glossary additions

Two new hover terms (bringing the total to **24**), each marked once on first prose occurrence:

| key | title | Why it isn't a near-duplicate |
|---|---|---|
| `agent-to-agent` | Agent2Agent (A2A) Protocol | Inter-agent interoperability standard; no existing term covers agent-to-agent messaging |
| `mcp` | Model Context Protocol (MCP) | Agent-to-tool/data standard; `tool` describes the concept, MCP the wire protocol |

Cards must complement body text (mechanism, analogy, failure mode, concrete products) — never restate the sentence they sit in.

## 6. Content accuracy bar

Facts are stated as of **August 2026** and sourced from Google Cloud docs, the Linux Foundation / AAIF announcements, and Cloud Next '26 coverage. Where third-party sources give list prices, use "approximately" and per-user/month framing. Name churn (Agentspace → Gemini Enterprise; Vertex AI → Gemini Enterprise Agent Platform; Gemini CLI → Antigravity CLI) must be called out explicitly so the reader can decode older material.

## 7. Acceptance

1. `scripts/check.sh` passes (nav ↔ anchors ↔ `sections[]`, 24 `data-def` == 24 `DEFS`, no external refs, balanced tags).
2. Manual: hover both new terms; collapse/expand `g-gemini`; active-link tracking through all nine `ge-` anchors; layout at 960px and 640px.
3. `SPEC.md` §1, §3.1, §4 and `README.md`, `CLAUDE.md` term counts updated to 24 and the new section listed.
