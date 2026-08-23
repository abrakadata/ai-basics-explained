# SPEC — AI Systems Guide (Agents, Harnesses & Swarms)

**Status:** Living document · **Owner:** wilding@abrakadata.com · **Repo:** https://github.com/abrakadata/ai-basics-explained

## 1. Purpose

A single-page, zero-dependency reference guide that explains three layers of modern autonomous-AI infrastructure to a technically literate but non-specialist reader:

1. **AI Agents** — what an agent is, the agent formula, anatomy, and the observe → plan → act loop.
2. **AI Harnesses** — the production runtime (memory, tool execution, guardrails, orchestration loops, frameworks), the evaluation harness (trace replays, deterministic verifiers, CI/CD gating, eval tools), and the meta-harness paradigm.
3. **Agent Swarms** — multi-agent architecture patterns, orchestration models, use cases, frameworks, and challenges.
4. **Google Gemini Enterprise Ecosystem** — a vendor case study mapping Google's app / agent platform / infrastructure stack, governance services, and the A2A + MCP protocols onto the concepts above.
5. **Developing Agents with Google ADK** — a developer deep dive: every Agent Development Kit construct (`LlmAgent`, tools, workflow agents, sub-agents, sessions/state/memory, callbacks, `adk eval`, deployment, A2A) presented as the implementation of a concept from sections 1–3, with short Python snippets and a worked example.

Plus a **Summary & Comparison** section and an **Appendix** of eight annotated architecture diagrams (A–H). Design records for the larger additions live in `docs/adding-gemini/` and `docs/google-agentic-dev/`.

The guide is educational content, not a product. Success = a reader can open one file in a browser, navigate it comfortably, and leave with an accurate mental model of the vocabulary.

## 2. Non-negotiable constraints

| Constraint | Rationale |
|---|---|
| **One self-contained HTML file** (`ai-concepts.html`) — all CSS and JS inline, no external requests | Works offline, from `file://`, on GitHub Pages, and when emailed. |
| **No build step, no package manager, no frameworks, no third-party libraries** | Anyone can edit with a text editor; nothing to install. |
| **No tracking, analytics, or remote fonts** | Privacy + the "no external requests" rule. System font stack only. |
| **Dark theme only** (no light-mode variant at present) | Design language is committed; see §5. |
| **Content is prose-first** — diagrams and cards support the text, never replace it | Hover cards *complement* body text; they must not repeat it (see commit `ad21a5e`). |

## 3. Document structure

`ai-concepts.html` (~2,950 lines) is laid out as:

```
<head>
  <style>            one block, ~600 lines, organised by banner comments:
                     Variables · Reset · Scrollbar · LEFT NAV · MAIN CONTENT ·
                     Responsive · Swarm node diagram · Appendix diagram system ·
                     Hover cards (.term, #term-card) · In-body cross-links & code (.xref, pre.code)
<body>
  <nav id="nav">     fixed left sidebar, 290px, 8 collapsible groups
  <main id="main">   hero + 7 numbered sections (incl. appendix)
  <script>           nav toggle / smooth scroll / IntersectionObserver active-link
  <div id="term-card" role="tooltip">
  <script>           IIFE: DEFS object (24 terms) + show/hide/position logic
```

### 3.1 Sections and anchors

Every navigable target is an empty `<span class="anchor" id="…">` placed immediately before its heading. Anchor ids are the contract between nav, content, and the `sections[]` array in the first script. All three must stay in sync.

| # | Section | Anchors |
|---|---|---|
| — | Hero / Introduction | `intro` |
| 1 | What is an AI Agent? | `agent-what`, `agent-formula`, `agent-anatomy`, `agent-loop` |
| 2 | The AI Harness | `harness-overview`; runtime: `rt-memory`, `rt-tools`, `rt-guardrails`, `rt-loops`, `rt-frameworks`; eval: `ev-overview`, `ev-traces`, `ev-verifiers`, `ev-cicd`, `ev-tools`; `meta-harness` |
| 3 | Agent Swarms | `sw-what`, `sw-arch`, `sw-orchestration`, `sw-usecases`, `sw-frameworks`, `sw-challenges` |
| 4 | Google Gemini Enterprise Ecosystem | `ge-what`, `ge-layers`, `ge-app`, `ge-platform`, `ge-governance`, `ge-protocols`, `ge-devtools`, `ge-mapping`, `ge-considerations` |
| 5 | Developing Agents with Google ADK | `adk-what`, `adk-anatomy`; building: `adk-tools`, `adk-workflow`, `adk-multi`, `adk-state`, `adk-callbacks`; shipping: `adk-eval`, `adk-run`, `adk-a2a`; `adk-walkthrough`, `adk-pitfalls` |
| 6 | Summary & Comparison | `summary` |
| 7 | Architecture Examples (Appendix) | `appendix`, `app-single`, `app-hierarchical`, `app-sequential`, `app-parallel`, `app-refinement`, `app-eval`, `app-meta`, `app-blackboard` |

### 3.2 Navigation

- Three nesting levels: `.nav-l0` (group), `.nav-l1`, `.nav-l2`.
- Collapsible groups use `toggle(id)`; each group has a children container `#g-<name>` and a caret `#g-<name>-c`. Groups: `agents, harness, runtime, eval, swarms, gemini, adk, adk-build, adk-ship, appendix` (`runtime`/`eval` nest inside `harness`; `adk-build`/`adk-ship` nest inside `adk`). All groups default to `open`.
- Links call `navClick(event, id)` → `scrollIntoView({behavior:'smooth'})`.
- An `IntersectionObserver` (rootMargin `-8% 0px -82% 0px`) marks the link whose anchor is near the top of the viewport as `.active`. Appendix anchors are intentionally **not** in `sections[]`.
- Nav scrolls on hover with an auto-hiding scrollbar (commit `ec997df`).

### 3.3 Content component vocabulary

Reusable classes used in `<main>` (keep using these rather than inventing new ones):

| Family | Classes | Use |
|---|---|---|
| Layout | `.section`, `.subsection`, `.grid2/.grid3/.grid4`, `.divider`, `.table-wrap` | Page rhythm and grids |
| Typography | `.hero-title`, `.lead`, `.sec-num`, `.stag` (+`-blue`), `.anchor` | Headings & eyebrow tags |
| Cards | `.card`, `.callout` + `.callout-icon`, `.ico`, `.dbox`, `.hbox`, `.layer*`, `.cmp-item`, `.bl-{accent,green,amber,rose,cyan}` (left-border colour) | Boxed content |
| Badges | `.pill` + `.pill-{blue,green,amber,cyan,violet}`, `.nbadge` + `.nb-*` | Inline labels |
| Diagrams | `.diag`, `.flow-arrow`, `svg.swarm-svg`, appendix system `.ad`, `.ad-node`, `.ad-node-lg`, `.ad-ttl`, `.ad-desc`, `.ad-lbl`, `.ad-sm-title`, `.ad-sm-desc`, `.ad-va`, `.ad-ha`, `.ad-g2`, `.ad-center`, `.ad-cap` | Pure HTML/CSS box-and-arrow diagrams (one inline SVG) |
| Glossary | `.term[data-def]`, `#term-card`, `.tc-title`, `.tc-examples`, `.fterm`, `.flist` | Hover definitions & formula lists |
| Cross-links & code | `a.xref` (+ `navClick`), `pre.code` (+ `.c` for comments), `#main code` | In-body links to other anchors (heading-coloured at rest, accent on hover); ≤ 12-line Python snippets that scroll inside themselves; inline code |

## 4. Feature: hover definition cards

Full design rationale lives in `docs/PLAN-hover-cards.md`. Summary of the **current** behaviour (which supersedes the plan where they differ):

- Exactly **25 terms** are marked, each on its **first prose occurrence only**, in document order:
  `ai-agent, agent-loop, tool, llm, harness, context-window, production-runtime, memory, sandboxing, guardrails, ralph-loop, evaluation-harness, trace, cicd, meta-harness, agent-swarm, orchestrator, blackboard, sequential-pipeline, parallel-fanout, iterative-refinement, prompt-injection, mcp, agent-to-agent, workflow-agent`
- Markup: `<span class="term" data-def="KEY">…</span>`. Never inside nav, diagram labels, table header cells (`<th>`), pills, or `pre.code`. A term's first prose occurrence may be the name column of a table body (`sequential-pipeline`, `parallel-fanout`, `iterative-refinement` live in the §3 orchestration-patterns table).
- Definitions: `DEFS[KEY] = { title, body (HTML, 1–2 <p>), examples? (HTML, optional) }` in the second `<script>`. Every `data-def` must have a `DEFS` entry and vice versa.
- Card: one shared `#term-card`, filled on `mouseenter`/`focus`, hidden after a 120 ms delay on `mouseleave`/`blur`. **Positioned centred in the viewport** (`top:50%; left:50%; translate(-50%,-50%)`) — the plan's above/below flip logic was replaced in commit `1849a91`.
- Text colour is uniform throughout the card (no dimmed examples block — commit `9b42d1f`).
- Writing rule: the card must add something the surrounding paragraph does **not** say (mechanism, failure mode, analogy, concrete products). Do not restate the sentence the term sits in.
- Known gap: no tap-to-show on touch devices (deferred in the plan; still open).

## 5. Visual design

CSS custom properties define the palette; use them, never hard-coded hex in new rules:

```
--bg #0d0f18 · --bg2 #131623 · --bg3 #1a1d2e · --border #252840
--accent #6366f1 · --accent2 #818cf8 · --green #10b981 · --amber #f59e0b
--rose #f43f5e · --cyan #06b6d4 · --violet #a78bfa
--text #e2e8f0 · --muted #94a3b8 · --dim #4b5568 · --nav-w 290px · --radius 10px
```

Colour semantics: **blue/accent = Agents** (also the Gemini Enterprise and Google ADK sections, as agents-in-practice), **green = Harness/runtime**, **cyan = Meta-harness**, **amber = Swarms/emerging**, **violet = Appendix**, **rose = warnings/risks**.

Responsive breakpoints: `≤960px` nav narrows to 210px and grids collapse to 1–2 columns; `≤640px` nav is hidden entirely and content goes full-width. There is currently no mobile nav toggle (open issue).

## 6. Quality bar / acceptance checks

Run `scripts/check.sh` before committing. It verifies, without a browser:

1. Every `href="#id"` in the file — nav links and in-body `.xref` links alike — has a matching `id="…"` anchor.
2. Every id in the `sections[]` array exists in the document.
3. The set of `data-def` keys equals the set of `DEFS` keys (25 each), and no `data-def` key appears more than once.
4. No `http(s)://` `src`/`href` references (self-containment).
5. `<style>` and `<script>` tags are balanced.

Manual checks after UI changes: hover every underlined term; collapse/expand every nav group; scroll to confirm active-link tracking; resize to 960px and 640px.

## 7. Deployment

- **Primary: Firebase Hosting** — project `ai-basics-explained` (display name "Agents-101"; the project ID is immutable), live at https://agents-101.web.app. The project has two Hosting sites, both declared in `firebase.json`: `agents-101` serves the guide; `ai-basics-explained` (the original URL, https://ai-basics-explained.web.app) holds no content and 301-redirects every path to `agents-101.web.app`. `scripts/deploy.sh` runs the checks, copies `ai-concepts.html` into `public/` as both `index.html` and `ai-concepts.html` (so `/` and `/ai-concepts` both work), creates the empty `public-redirect/` root for the redirect site, then runs `firebase deploy --only hosting`. `scripts/deploy.sh preview` publishes a 7-day preview channel of `agents-101` instead. `public/` and `public-redirect/` are generated and git-ignored; `firebase.json` / `.firebaserc` are committed.
- Source of truth is `main` on GitHub (https://github.com/abrakadata/ai-basics-explained). `ai-concepts.html` stays at the repo root under that name.

Feature-level specs and plans live under `docs/<feature>/` (`docs/adding-gemini/`, `docs/google-agentic-dev/`).

## 8. Roadmap (not committed)

- Mobile: hamburger toggle for `#nav` at ≤640px; tap-to-show for `.term` cards.
- Optional light theme via `prefers-color-scheme`, reusing the custom-property layer.
- Extract `DEFS` to a JSON block (`<script type="application/json">`) to make glossary edits less error-prone while staying single-file.
- Print stylesheet (hide nav, expand all cards).
- Keep product/model examples in the glossary current (some cite 2025-era models).

## 9. Out of scope

- Any backend, CMS, auth, or analytics.
- Splitting into multiple HTML files or adopting a static-site generator.
- Interactive playgrounds / live LLM calls.
