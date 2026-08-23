# CLAUDE.md — AI Systems Guide

Single-file educational web page: `ai-concepts.html` (dark-themed reference guide on AI agents, harnesses and swarms). The other folders in this directory (Movie Buddy, StellaMemoryGame, …) are unrelated, untracked side projects — ignore them unless asked. Read `SPEC.md` first for structure, anchors, class vocabulary, and the glossary contract.

## Ground rules

- **One file, zero dependencies.** Everything lives in `ai-concepts.html`. Never add external scripts, stylesheets, fonts, images, or a build step. No npm, no frameworks.
- **Use the existing vocabulary.** Reuse the CSS custom properties (`--accent`, `--bg2`, …) and component classes listed in SPEC §3.3 / §5. Don't introduce hard-coded colours or one-off class names when an existing one fits.
- **Keep the three anchor lists in sync** whenever you add/rename/remove a section: the `<span class="anchor" id>` in `<main>`, the `<a href="#id">` in `#nav`, and the `sections[]` array in the first `<script>` (appendix ids are deliberately excluded from `sections[]`).
- **Glossary rules** (hover cards): one `data-def` per term, first prose occurrence only, never inside nav/diagrams/tables/pills; every `data-def` key must exist in `DEFS` and vice versa. Card text must *complement* the body text, not repeat it. Cards are centred in the viewport on purpose — don't reintroduce anchored positioning.
- **Prose quality matters as much as code.** Plain language, expand acronyms on first use, concrete examples. Match the existing voice.

## Workflow

```bash
scripts/serve.sh          # http://localhost:8080 — open in a browser, hover terms, test nav
scripts/check.sh          # static consistency checks (anchors, DEFS keys, no external refs)
scripts/deploy.sh         # check + build public/ + firebase deploy  → https://ai-basics-explained.web.app
scripts/deploy.sh preview # same, but to a temporary preview channel
```

Deploy only when asked; `public/` is a generated artefact — never edit it by hand or commit it. `/deploy [message]` (project skill in `.claude/skills/deploy/`) commits, pushes the current branch, and runs `scripts/deploy.sh` to production with no preview and no post-deploy check — the user verifies in PROD.

Run `scripts/check.sh` before every commit. After CSS/JS changes, also do the manual checks in SPEC §6 (hover a few terms, toggle nav groups, resize to 960px / 640px).

## Editing tips for this file

- It's ~2,100 lines; locate by anchor id or the banner comments (`/*  LEFT NAV  */`, `<!--  AI AGENTS  -->`, `<!-- ── Hover Definition Cards`) rather than line numbers.
- `DEFS` entries use template literals containing HTML — escape backticks inside definitions.
- Prefer targeted edits over rewriting large blocks; the diagram markup (`.ad-*`) is dense and easy to break.
- The 24 glossary terms are enumerated in SPEC §4; check there before adding a 25th to avoid near-duplicates (e.g. "tool" vs "tool execution"). Glossary keys and anchor ids must match `[a-z-]+` — `scripts/check.sh` ignores keys containing digits.

## Commits

Conventional prefixes already in use: `feat:`, `fix:`, `style:`, `refactor:`, `copy:` (prose-only changes). One logical change per commit.

## Don'ts

- Don't rename `ai-concepts.html` or move it out of the root — `scripts/deploy.sh` and external links depend on it.
- Don't add light-mode, analytics, or a mobile nav toggle unless asked — they're roadmap items in SPEC §8, not assumed work.
- Don't touch `docs/PLAN-hover-cards.md` except to add a note; it's the historical design record.
