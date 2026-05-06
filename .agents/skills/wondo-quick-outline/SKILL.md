---
name: wondo-quick-outline
description: Prompt-asset bundle for generating a Wondo Ink outline (20-30 knots, 3-4 endings, one short prose paragraph per knot) on a small/fast LLM running on Cloudflare Workers AI. Use when the user mentions "quick outline," "fast outline," "Workers AI Ink," "small-LLM gamebook scaffold," or wants to deploy Wondo authoring as a hosted endpoint rather than a Claude Code session. Distinct from `wondo-interactive-fiction` (full 9-gate Claude authoring) and `wondo-rework` (compressed Claude rework).
---

# Wondo Quick Outline

This skill is **not a Claude authoring session** like `wondo-interactive-fiction` or `wondo-rework`. It is a **prompt-asset bundle** — a single `bundle.json` plus a human-readable cheatsheet — designed to be deployed inside a Cloudflare Worker that calls Workers AI.

The deploying Worker reads `bundle.json`, builds a `messages` array, and sends one round-trip per gate to a small/fast model (target: Kimi 2.5). The author drives the flow through 5 simple gates against a story brief; the model returns valid Ink syntax that pastes cleanly into Inky offline.

## Where the bundle lives

```
.agents/skills/wondo-quick-outline/
├── SKILL.md                  ← you are here
├── bundle.json               ← the handoff artifact (single file Workers AI consumes)
└── references/
    └── ink-cheatsheet.md     ← human-readable Ink subset; same content inlined into bundle.systemPrompt
```

`bundle.json` is the **canonical, single source of truth**. Every machine-consumed string (system prompt, gate templates, JSON schemas, few-shot transcripts) lives inside it. Author the markdown sources alongside if you want a human-readable mirror, then hand-update `bundle.json` — there is no build step.

## Editorial tenets surfaced in v1.3.0

Beyond Ink syntax, the bundle teaches the small LLM the **tenets of game narrative writing** (adapted from spec-kit's preset). Specifically:

- **Anti-AI cliché filter** — universal banned phrases (always active) plus per-prose-profile lists (active when the brief sets `prose_profile`). The Gate 3 prose pass avoids them; verify-ink scans for them after.
- **Visible consequences** — natural-language constraint in Gate 3: when a choice mutates a variable, the next 1–2 knots reached on that branch must reference the mutation in prose or via a `{var: …}` conditional. Cosmetic-only mutations are flagged at verify time as illusory.
- **Scene-integrity rule** — every non-ending knot's prose paragraph must accomplish ≥2 of {agency = state shifts; character = NPC/protagonist reveals a facet; world = sensory detail or rule established}.
- **Subplot tracking** — if the brief implies a secondary thread, the prose weaves a start beat, 1–3 develop beats, and a resolve beat. 0–3 subplots; single-arc stories are fine.
- **Three-path preference** — choice nodes prefer 3 distinct options when feasible; 2-option nodes are tolerated only when the fork is between two equally weighty values.

These rules live in `bundle.json` systemPrompt + Gate 3 userTemplate as natural-language constraints. They mirror the editorial layer that `wondo-interactive-fiction` and `wondo-rework` apply via their constitution artifact (`references/craft-rules.md`); the small-LLM bundle inlines a compressed version since it can't load files at runtime on Workers AI.

## v1.3.0 — dropped intermediate skeleton gate

v1.2.0 had four gates (brief → state_metrics → skeleton → assemble) where the model first emitted a JSON knot graph and then re-emitted it as Ink in a separate pass. In practice small/fast LLMs underperformed at producing strict-schema knot graphs and then maintaining graph fidelity through the prose pass. v1.3.0 collapses the back half: **Gate 3 (assemble) writes the .ink directly** from the brief + state declarations, with the editorial tenets enforced as natural-language constraints in the user template. The few-shots already labelled their assemble step as "Gate 3 (assemble)", so they are now consistent with gate numbering.

## The five author-facing gates

The Worker (not the model) advances the gate index. Each gate is one round-trip.

| # | Gate | Author input | Model output |
|---|---|---|---|
| 1 | **Brief** | 200-800 word story brief | Echo summary + 0-5 clarifying questions |
| 2 | **Style & voice** | POV, tense, register choices | `// POV:` block + 1-paragraph voice sample |
| 3 | **Items & locations review** | Author edits model-proposed list (≤5 items, ≤4 locations) | `VAR has_<item> = false` lines + `LIST locations = (...)` |
| 4 | **Endings review** | Author edits model-proposed 3-4 endings with target % | `// Endings (locked at Gate 4):` block + `=== END_<name> ===` stubs |
| 5 | **Assets review** | Author edits model-proposed cover + 4-6 scene-beat ideas | Inline `// ASSET:` comments to attach to specific knots |

Then a **Gate 6 assemble** call (orchestrator-fired, not author-facing) returns the final `.ink` as `{ "ink": "..." }`.

## Ink concepts the model teaches

The skill is pedagogical: every output should expose authors to real game-dev ideas. The bundle's `systemPrompt` and few-shots push the model to use:

- **Stitches** (`= stitch`) — knots aren't just nodes; they can hold sub-beats. Authors learn to think in scenes-within-scenes.
- **Weaves with gather points** (`+ choice` blocks that converge at `- (label)`) — the canonical "branch and re-merge" pattern that distinguishes IF from a flat choose-your-own-adventure.
- **String variables** (`VAR partner = "Maya"`) — state isn't only numbers; names and labels carry voice.
- **Conditional text family** — sequences `{first | second | else}`, cycles `{& a | b | c}`, once-only `{!line}`, shuffles `{~ a | b | c}`. Each form is a different idea about *time and repetition* in interactive prose.
- **Sticky vs. once-only choices** (`+` vs `*`) — agency over what re-appears.
- **Suppressed-text choices** (`+ [Knock.] You knock anyway.`) — the choice the player sees and the prose they read can diverge.

See `references/ink-cheatsheet.md` for the full surface with examples. Functions, tunnels, threads, `INCLUDE`, and list arithmetic are deliberately out of scope.

## Consuming from a Worker

```ts
import bundle from "./wondo-quick-outline.bundle.json";

const out = await env.AI.run(bundle.model.id, {
  messages: [
    { role: "system", content: bundle.systemPrompt },
    ...bundle.fewShots[0].transcript,
    { role: "user", content: render(bundle.gates[gateIdx].userTemplate, input) },
  ],
  temperature: bundle.model.temperature,
  max_tokens:  bundle.model.maxTokens,
  response_format: {
    type: "json_schema",
    json_schema: bundle.schemas[bundle.gates[gateIdx].responseSchema],
  },
});
```

Where `render(template, input)` is a trivial `{{key}}` substitution. Pick a few-shot label by tone (cozy vs. tense) — the bundle ships two.

## Editing the bundle

`bundle.json` is hand-edited. Edits will be infrequent (model swap, prompt tightening, adding a gate, refreshing few-shots). To keep the cheatsheet and `systemPrompt` in sync, edit `references/ink-cheatsheet.md` first, then paste the updated content into `bundle.systemPrompt`'s cheatsheet section. No tooling enforces this — it's a two-file discipline.

To add a gate: append an entry to `bundle.gates[]` and a matching schema to `bundle.schemas{}`. The Worker iterates `bundle.gates` so no Worker code change is needed.

## Model swap

Change `bundle.model.id`. Kimi 2.5 is the design target; `bundle.model.fallbacks` lists known-compatible Workers AI models the deploying Worker can use as a failover. The prompt uses no Kimi-specific tags or tool-use, so portability is high.

## Out of scope for this skill

- Ink validation runs (`verify-ink.ts` belongs to `wondo-interactive-fiction`; outputs of this skill are tested by the deploying app, not here)
- Full prose authoring (output is one short paragraph per knot — the author finishes prose later in Inky or via `wondo-interactive-fiction`)
- Assets generation (downstream `wondo-pixellab-assets` consumes the inline `// ASSET:` comments this skill emits)
- A runnable Worker (this is prompt assets only; the Worker itself is the deploying app's responsibility)
