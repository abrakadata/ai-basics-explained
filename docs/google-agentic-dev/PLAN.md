# PLAN — Feature `google-agentic-dev`

Implementation steps, in order. Tick as completed. Steps 1–12 done 2026-08-23 on `feature/google-agentic-dev`. Steps 1–3 are the only CSS/JS changes; everything else is markup and prose.

- [x] **1. Branch** — `git checkout -b feature/google-agentic-dev`.
- [x] **2. CSS** — add `.xref`, `pre.code` and `#main code` rules (the last was not in the SPEC: card `h4`s are uppercase-transformed, so inline `<code>` needed `text-transform:none`) in `<style>` under the MAIN CONTENT banner, using only existing custom properties (feature SPEC §5).
- [x] **3. Nav** — add group `g-adk` (`nav-l0` "Google ADK" + `nb-blue` "Deep dive") between `g-gemini` and the Summary link, with `nav-l1` links for `adk-what`, `adk-anatomy`, sub-groups `g-adk-build` (`adk-tools`, `adk-workflow`, `adk-multi`, `adk-state`, `adk-callbacks`) and `g-adk-ship` (`adk-eval`, `adk-run`, `adk-a2a`) as `nav-l2`, then `adk-walkthrough`, `adk-pitfalls`. Copy the `g-harness` / `g-runtime` markup exactly.
- [x] **4. Card-title link** — in `#ge-platform`, wrap the ADK card's `<h4>` text in `<a class="xref" href="#adk-what" onclick="navClick(event,'adk-what')">…</a>` (feature SPEC §4). No other change to section 4.
- [x] **5. Hero** — add a `pill-blue` "Google ADK" pill after "Gemini Enterprise".
- [x] **6. Section markup** — insert `<!--  GOOGLE ADK  -->` block after the Gemini `.divider`, before Summary, with `sec-num` 5 and the twelve anchors in SPEC §3 order. Per subsection: one bridging callout ("in section 2 this was called X") + cards/table + at most one `pre.code` snippet. Verify every API name against current ADK docs while writing (SPEC §7).
- [x] **7. Cross-links** — from `adk-workflow` to `#app-sequential`, `#app-parallel`, `#app-refinement`; from `adk-multi` to `#app-hierarchical` and `#sw-orchestration`; from `adk-eval` to `#ev-overview`. All as `.xref` + `navClick`.
- [x] **8. Renumber** — Summary `sec-num` 5→6, Appendix 6→7; Summary lead wording; add an "ADK" row (*developer framework* scale) to the comparison table.
- [x] **9. `sections[]`** — append the twelve `adk-*` ids after the `ge-*` ids (before `summary`).
- [x] **10. `DEFS`** — add `workflow-agent` (and `agent-card` if kept); mark each term once, first prose occurrence, not inside the nav, tables, pills, or `pre.code`.
- [x] **11. Docs** — root `SPEC.md` §1, §3.1, §3.2, §3.3, §4, §5, §6, §8; `README.md`; `CLAUDE.md` (term count, section count, "~N lines"). Set this feature's SPEC status to *Done*.
- [x] **12. Verify** — `scripts/check.sh`; `scripts/serve.sh` manual checks per feature SPEC §8.
- [ ] **13. Commit** — `feat: add Google ADK developer deep-dive section` (one logical change, docs included). Merge to `main` and `/deploy` only when asked.

## Open questions (resolved assumptions)

- **Top-level section vs. sub-section of Gemini Enterprise:** top-level. Section 4 is a *map* of a vendor ecosystem; this is a *how-to* and would double section 4's length. The card-title link keeps the two visibly connected.
- **Code snippets in a prose-first guide:** yes, but ≤ 12 lines, Python only, never the sole explanation of a concept — the prose must stand without them (root SPEC §2, "prose-first").
- **Colour:** blue/accent, inherited from section 4; no palette entry added.
- **Depth:** one worked example, not several; the reader should leave able to read any ADK sample, not to have memorised the API.
- **Other languages:** TypeScript/Go/Java named in `adk-what` with a one-line note on parity; no snippets.
