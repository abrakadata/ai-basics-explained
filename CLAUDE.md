# CLAUDE.md — AI Systems Guide

Single-file educational web page: `ai-concepts.html` (dark-themed reference guide on AI agents, harnesses and swarms), live at https://agents-101.web.app. This folder (`AI Concepts Guide/`) is the repo root — run `claude`, `git`, and the scripts from here. Sibling folders under `~/Projects` are unrelated side projects. Read `SPEC.md` first for structure, anchors, class vocabulary, and the glossary contract.

## Layout

```
ai-concepts.html        the entire site — source of truth, must stay at the repo root under this name
SPEC.md                 structure, anchor ids, class vocabulary, glossary terms, manual test checklist, roadmap
README.md               one-screen overview for humans
scripts/                serve.sh / check.sh / deploy.sh
docs/                   design records (PLAN-hover-cards.md, adding-gemini/, google-agentic-dev/) — historical, append-only
.claude/skills/deploy/  the /deploy skill (tracked); .claude/settings*.json are per-machine and ignored
firebase.json .firebaserc   hosting config (committed; two sites — agents-101 serves, ai-basics-explained redirects); public/, public-redirect/ and .firebase/ are generated and ignored
```

## Ground rules

- **One file, zero dependencies.** Everything lives in `ai-concepts.html`. Never add external scripts, stylesheets, fonts, images, or a build step. No npm, no frameworks. Never create a second copy of the file (`index.html`, `… dup.html`, `… - Copy.html`) — they're git-ignored for a reason; `deploy.sh` generates `public/index.html`.
- **Use the existing vocabulary.** Reuse the CSS custom properties (`--accent`, `--bg2`, …) and component classes listed in SPEC §3.3 / §5. Don't introduce hard-coded colours or one-off class names when an existing one fits.
- **Keep the three anchor lists in sync** whenever you add/rename/remove a section: the `<span class="anchor" id>` in `<main>`, the `<a href="#id">` in `#nav`, and the `sections[]` array in the first `<script>` (appendix ids are deliberately excluded from `sections[]`).
- **Glossary rules** (hover cards): one `data-def` per term, first prose occurrence only, never inside nav/diagrams/table headers/pills/code blocks; every `data-def` key must exist in `DEFS` and vice versa. Card text must *complement* the body text, not repeat it. Cards are centred in the viewport on purpose — don't reintroduce anchored positioning.
- **Prose quality matters as much as code.** Plain language, expand acronyms on first use, concrete examples. Match the existing voice.

## Workflow

```bash
scripts/serve.sh          # http://localhost:8080/ai-concepts.html — hover terms, test nav
scripts/check.sh          # static consistency checks (file present, anchors, DEFS keys, no external refs)
scripts/deploy.sh         # check + build public/ + firebase deploy  → https://agents-101.web.app
scripts/deploy.sh preview # same, but to a temporary 7-day preview channel
```

Deploy only when asked; `public/` is a generated artefact — never edit it by hand or commit it. `/deploy [message]` (project skill in `.claude/skills/deploy/`) commits, pushes the current branch, and runs `scripts/deploy.sh` to production with no preview and no post-deploy check — the user verifies in PROD.

Run `scripts/check.sh` before every commit. After CSS/JS changes, also do the manual checks in SPEC §6 (hover a few terms, toggle nav groups, resize to 960px / 640px).

## Adding a feature

This project is now actively growing. For anything bigger than a copy fix or a single new section:

1. **Plan in `docs/<feature-slug>/`** with a short `SPEC.md` (what/why, acceptance criteria) and `PLAN.md` (steps) — follow the pattern of `docs/adding-gemini/`. Keep them short; they're a design record, not a novel.
2. **Update `SPEC.md`** in the same change: new anchors in §3, new classes in §5, new glossary terms in §4, and tick or amend the roadmap in §8. SPEC must always describe the file as it is.
3. **Extend `scripts/check.sh`** when a feature introduces a new invariant (a new id list, a new data attribute, …). Every rule in "Ground rules" that can be checked statically should be.
4. **Keep it single-file.** If a feature seems to need a library, an API call, or a build step, stop and discuss alternatives first — that constraint is the product.
5. **Content features** (new sections, case studies, diagrams) reuse the existing diagram (`.ad-*`), card, and pill markup; look at a neighbouring section and copy its structure. In-body links to other anchors use `<a class="xref" href="#id" onclick="navClick(event,'id')">`; code snippets use `<pre class="code">`, ≤ 12 lines, Python only.

## Editing tips for this file

- It's ~2,950 lines; locate by anchor id or the banner comments (`/*  LEFT NAV  */`, `<!--  AI AGENTS  -->`, `<!-- ── Hover Definition Cards`) rather than line numbers.
- `DEFS` entries use template literals containing HTML — escape backticks inside definitions.
- Prefer targeted edits over rewriting large blocks; the diagram markup (`.ad-*`) is dense and easy to break.
- The 25 glossary terms are enumerated in SPEC §4; check there before adding a 26th to avoid near-duplicates (e.g. "tool" vs "tool execution"). Glossary keys and anchor ids must match `[a-z-]+` — `scripts/check.sh` ignores keys containing digits.

## Commits

Conventional prefixes: `feat:`, `fix:`, `style:`, `refactor:`, `copy:` (prose-only changes), `docs:`, `chore:`. One logical change per commit. No AI-attribution trailers.

## Don'ts

- Don't rename `ai-concepts.html` or move it out of the repo root — `scripts/deploy.sh`, `scripts/check.sh` and external links depend on it.
- Don't add light-mode, analytics, or a mobile nav toggle unless asked — they're roadmap items in SPEC §8, not assumed work.
- Don't touch `docs/PLAN-hover-cards.md` except to add a note; it's the historical design record.
