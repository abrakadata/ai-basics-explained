# PLAN — Feature `adding-gemini`

Implementation steps, in order. Tick as completed.

- [x] **1. Nav** — add a `g-gemini` group (`nav-l0` "Gemini Enterprise" + `nb-blue` badge "Ecosystem") between the Swarms and Summary groups, with nine `nav-l1` links (`ge-*`).
- [x] **2. Hero** — add a `pill-blue` "Gemini Enterprise" pill to the hero pill row.
- [x] **3. Section markup** — insert `<!-- GEMINI ENTERPRISE -->` block after the Swarms `.divider`, before Summary:
  - 4. head + lead + lineage timeline (Agentspace Dec 2024 → Gemini Enterprise Oct 2025 → Agent Platform Apr 2026)
  - Three Layers (`.layer` stack)
  - Workplace App (connectors, prebuilt agents, Agent Studio no-code mode (ex-Agent Designer), Gallery, Workspace Studio, editions)
  - Agent Platform (ADK, Agent Studio/Designer, Agent Engine: Sessions, Memory Bank, code sandbox, Model Garden)
  - Governance & Ops (Gateway, Identity, Registry, Model Armor, Observability, Evaluation, Simulation)
  - Protocols (A2A, MCP — with the two new `.term` markers)
  - Developer Tooling (Gemini CLI → Antigravity CLI, Code Assist, Data Agent Kit)
  - Mapping table (guide concept → Google component)
  - Considerations (`callout-rose` + `bl-rose` cards)
  - closing `.divider`
- [x] **4. Renumber** — Summary `sec-num` 4→5, Appendix 5→6; update Summary lead ("Five" → reflect added row) and add a "Gemini Enterprise" row to the comparison table.
- [x] **5. `sections[]`** — append the nine `ge-*` ids after the `sw-*` ids.
- [x] **6. `DEFS`** — add `agent-to-agent` and `mcp` entries (escape backticks; template literals with HTML).
- [x] **7. Docs** — update `SPEC.md` (§1, §3.1 table, §3.2 none, §4 term list + count, §6 count), `README.md` (22→24, mention section), `CLAUDE.md` (22→24).
- [x] **8. Verify** — `scripts/check.sh`; `scripts/serve.sh` manual checks per SPEC §6.
- [ ] **9. Commit** — `feat: add Google Gemini Enterprise ecosystem section` (one logical change; docs in the same commit since they describe the contract).

## Open questions (resolved assumptions)

- **Colour:** reuse blue/accent rather than adding a palette entry (SPEC §4 of this feature).
- **Pricing:** mention editions and approximate per-seat list prices once; metered platform usage described qualitatively only.
- **Depth:** one paragraph + cards per component; this is a map, not a manual.
