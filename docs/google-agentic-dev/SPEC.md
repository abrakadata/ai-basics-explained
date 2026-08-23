# SPEC — Feature `google-agentic-dev`: Developing AI Agents with Google ADK

**Status:** Implemented (2026-08-23) · **Branch:** `feature/google-agentic-dev` · **Parent spec:** `../../SPEC.md` · **Builds on:** `../adding-gemini/`

## 1. Goal

Add a new top-level section to `ai-concepts.html` that takes the reader from *knowing what the Agent Development Kit (ADK) is* (one card in section 4, Layer 2) to *being able to build, test, and ship an agent with it*. Every ADK construct is introduced as the concrete implementation of a concept the guide already teaches: `LlmAgent` is the agent anatomy from section 1, `Runner` + session/memory services are the runtime harness from section 2, workflow and supervisor agents are the swarm patterns from section 3 and appendix C–E, `adk eval` is the evaluation harness.

The existing ADK card in **Layer 2 · The Agent Platform** stays as it is — a short positioning paragraph. It becomes the *second* way into the deep dive (see §4).

Non-goals: an installation tutorial for every language, an API reference, pricing, or anything that needs external assets, live code execution, or a build step. Code appears only as short illustrative snippets (§5).

## 2. Placement and numbering

| # | Section | Change |
|---|---|---|
| 1–3 | Agents / Harness / Swarms | unchanged |
| 4 | Google Gemini Enterprise Ecosystem | unchanged, except the ADK card title becomes a link (§4) |
| **5** | **Developing Agents with Google ADK** | **new** — inserted after Gemini Enterprise, before Summary |
| 6 | Summary & Comparison | renumbered from 5; gains one row ("ADK" — *developer framework* scale) |
| 7 | Architecture Examples (Appendix) | renumbered from 6 |

## 3. Anchors (contract with nav + `sections[]`)

All new anchors use the `adk-` prefix, in document order. The nav group is `g-adk` (`nav-l0` "Google ADK" + `nb-blue` badge "Deep dive"), with two collapsible sub-groups in the style of `g-runtime` / `g-eval`:

```
adk-what          What is ADK?             positioning vs Agent Studio; languages (Python, TypeScript, Go, Java); install; the 60-second "hello agent"
adk-anatomy       Anatomy of an ADK Agent  LlmAgent fields (name, model, instruction, tools, sub_agents, output_key) mapped onto section 1's Goal/Reason/Act/Observe/Memory layers

  sub-group g-adk-build  "Building"
adk-tools         Tools                    function tools, built-in tools (search, code execution), MCPToolset, OpenAPI toolsets, AgentTool (agent-as-tool)
adk-workflow      Workflow Agents          SequentialAgent / ParallelAgent / LoopAgent — deterministic orchestration, cross-linked to appendix C, D, E
adk-multi         Multi-Agent Hierarchies  sub_agents, LLM-driven transfer/delegation, supervisor pattern — cross-linked to section 3 and appendix B
adk-state         Sessions, State & Memory  Runner, SessionService (in-memory → database → Agent Engine), state scopes (session / user / app / temp), MemoryService
adk-callbacks     Callbacks & Guardrails   before/after agent, model, and tool callbacks as the guardrail hook points from section 2

  sub-group g-adk-ship   "Shipping"
adk-eval          Evaluating Agents        evalset files, `adk eval`, trajectory vs response scoring, running in CI — the evaluation harness made concrete
adk-run           Running & Deploying      `adk web` / `adk run` / `adk api_server`; deploy targets: Agent Engine, Cloud Run, anywhere a container runs
adk-a2a           Interoperability (A2A)   exposing an ADK agent over A2A, consuming a remote agent; MCP recap from section 4

adk-walkthrough   Worked Example           one end-to-end agent (research → draft → critique loop) that touches every construct above
adk-pitfalls      Pitfalls & Considerations  context fragmentation between sub-agents, tool-call cost, state key discipline, version churn, lock-in boundary (ADK open / Engine managed)
```

All twelve are added to `#nav` and to `sections[]`. Appendix-style diagrams are **not** added here; the section cross-links to the existing appendix diagrams instead.

## 4. Alternate navigation: the card-title link

The `<h4>🛠️ Agent Development Kit (ADK)</h4>` title of the ADK card in `#ge-platform` becomes an in-page link to `#adk-what`:

```html
<h4><a class="xref" href="#adk-what" onclick="navClick(event,'adk-what')">🛠️ Agent Development Kit (ADK) →</a></h4>
```

- Reuses the existing `navClick()` so smooth-scroll and active-link behaviour match the sidebar.
- `.xref` is a **new class** (see §5) because `<main>` currently contains no `<a>` elements at all and has no link style. It must look like the surrounding heading at rest and only reveal itself as a link on hover/focus (colour shift to `--accent2`, underline), so the card does not read as a button.
- `scripts/check.sh` rule 1 already resolves *every* `href="#…"` in the file against an `id`, so the cross-link is covered by the existing check; no new rule needed for this. Any further `.xref` links added later (e.g. workflow agents → appendix C/D/E) get the same coverage for free.
- The reverse direction — a short "← Back to Layer 2" — is **not** added; the sidebar already provides it.

## 5. Visual vocabulary

- Section colour: **blue/accent** (`stag-blue`, `nb-blue`, `pill-blue`, `bl-accent`) — it is part of the Google family introduced in section 4. Inside the section, green/cyan/amber/rose keep their existing meanings (runtime, eval, multi-agent, risk).
- Components: `.grid2/.grid3` + `.card` for construct catalogues, `.table-wrap` for the anatomy-mapping and state-scope tables, `.callout-*` for the "this is section N's X" bridges, `.hbox` for the walkthrough synthesis, `.flow-arrow` rows for the workflow-agent illustrations.
- **New classes** (record in root `SPEC.md` §3.3 / §5 when implemented):

| Class | Purpose | Constraint |
|---|---|---|
| `.xref` | in-body cross-link (card titles, "see appendix C") | heading-coloured at rest; `--accent2` + underline on hover/focus; no new colours |
| `.code` (on `<pre>`; `.c` spans for comments) and `#main code` for inline code | short code snippet block | `--bg3` background, `--border` border, `--radius`, monospace stack already used by `#term-card code`; horizontal scroll inside the block, never the page; **≤ 12 lines** per snippet, Python only (the other three languages are mentioned, not shown) |

No other CSS additions; if a snippet needs syntax colouring, don't — plain monospace keeps the file small and dependency-free.

## 6. Glossary additions

At most **two** new hover terms (total → 26), each marked once on first prose occurrence, decided at implementation time against the near-duplicate rule in root `SPEC.md` §4:

| key | title | Why it isn't a near-duplicate | Status |
|---|---|---|---|
| `workflow-agent` | Workflow Agent | The ADK *construct* (code-driven, no LLM in the control flow) as distinct from the *patterns* `sequential-pipeline` / `parallel-fanout` / `iterative-refinement` it implements | added — marked on its first prose occurrence, which is the Layer 2 ADK card in section 4 |
| `agent-card` | Agent Card (A2A) | The discovery document a remote agent publishes; `agent-to-agent` covers the protocol, not the manifest | not added — explained inline in `adk-a2a` instead |

Rejected as near-duplicates: `function-tool` (→ `tool`), `session` (→ `memory`), `callback` (→ `guardrails`).

## 7. Content accuracy bar

Facts are stated as of the implementation date and verified against the current ADK docs (`google.github.io/adk-docs`) and release notes **at implementation time** — API names in this spec (`LlmAgent`, `SequentialAgent`, `Runner`, `MCPToolset`, `adk eval`, state-scope prefixes) reflect ADK 1.x and must be re-checked before they go into the page. Call out version churn explicitly where the reader is likely to hit older material (ADK 0.x samples, pre-1.0 `Agent` alias, Vertex AI Agent Engine → Gemini Enterprise Agent Engine naming).

## 8. Acceptance

1. `scripts/check.sh` passes: nav ↔ anchors ↔ `sections[]` for all twelve `adk-` ids; `data-def` count == `DEFS` count (24 + additions); `href="#adk-what"` on the card resolves; no external refs; balanced tags.
2. Manual (`scripts/serve.sh`): click the ADK card title → scrolls to §5 and the sidebar marks `adk-what` active; collapse/expand `g-adk`, `g-adk-build`, `g-adk-ship`; hover new terms; `.code` blocks scroll horizontally inside themselves at 640px; layout at 960px and 640px.
3. Root `SPEC.md` updated in the same change: §1 (new item), §3.1 (new row + renumbering), §3.2 (nav groups), §3.3 + §5 (`.xref`, `.code`), §4 (term list + count), §6 (count), §8 (tick roadmap item). `README.md` and `CLAUDE.md` term counts and the "6 sections" wording updated.
4. `docs/adding-gemini/` is **not** edited (historical record); this folder carries the cross-reference instead.
