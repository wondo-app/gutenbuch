# Story constitution — `{slug}-constitution.md`

The skill writes one of these per story at **Phase 1** (Narrative Design — the Beat Sheet section is written first) and appends to it through Phases 2–4. It is the single source of truth for craft-rules verification: `verify-ink.ts` reads it, and `wondo-pixellab-assets` reads it (for prose_profile and content_warnings) when it runs downstream.

The .ink file references it via a `// CONSTITUTION: {slug}-constitution.md` comment in the head matter so verifier and author both know where to look.

Lives at `stories/{slug}/{slug}-constitution.md`.

---

```markdown
---
slug: {slug}
title: {Story Title}
provenance: {original | self-conversion | public-domain-adaptation}
logline: "{protagonist} must {goal} or {stakes}"
theme: "{one moral statement the story argues}"
pov: {first | second | third}
tense: {past | present}
narrator_stance: {limited | omniscient | unreliable}
register: {literary | conversational | hard-boiled | lyrical | comedic | period | technical}
prose_profile: {dialogue-heavy | environmental | action-forward | atmospheric | minimalist}
vocabulary_register: {plain | literary | colloquial | technical | elevated}
target_audience: {all-ages | young-adult | new-adult | adult}
reading_level_target: {grade-N integer estimate, e.g. 8}
content_warnings: [list, e.g. "violence:moderate", "loss-of-loved-one"]
length_budget_minutes: {N, 10–30}
ratified: {YYYY-MM-DD}
---

# {Story Title} — Constitution

## Provenance (Phase 0)
{One-paragraph summary: original IF, self-conversion of {source}, or public-domain adaptation of {source} ({author}, {year}). Cultural-context stance, attribution line, edition risk.}

## Length budget (Phase 0)
- Total runthrough: {N} minutes
- Average single-path words: ~{N × 200}
- Total prose budget (multi-path ~2×): ~{N × 400}
- Approximate knot count: ~{N}–~{2N}

## Beat sheet (Phase 1)
**Logline:** {one sentence}
**Engine (unity of opposites):** {who/what opposes the protagonist so fundamentally compromise is impossible}
**Theme:** {one moral statement}
**Want vs. need:** {conscious goal} vs. {actual requirement}

Every beat names the emotion it should produce, the trajectory that emotion sits on, and the change it leaves in the reader. A beat that can't fill all three is **hollow** — cut, merge, or raise its stakes. Validate the contour: no flat middle (3+ consecutive `sustained` beats), crisis = the emotional floor, hook earns the inciting incident. Vocabulary: `references/emotion-vocabulary.md`.

| # | Beat | Role | Warranted emotion | Trajectory | Change left behind |
|---|------|------|-------------------|------------|--------------------|
| 1 | {description} | hook | {curiosity…} | {rising…} | reader wants {X} for the protagonist |
| 2 | {description} | inciting incident | {unease…} | {spiking…} | reader knows the safe world is gone |
| … | | | | | |
| N | {description} | climax (ending fan) | {emotion per ending} | {trajectory} | {change per ending} |

The climax row is the **ending-fan intent**: name the emotion each distinct ending should leave the reader with. It is realized as `END_*` stubs + targets in Phase 4 (Endings table below).

## Mechanic map (Phase 2)
For each beat: trajectory → mechanic *shape*, emotion → *which hook* fills it, across four layers (state / flow / reactive text / Atrament presentation). Lead with one mechanic per beat; add a second layer only at emotional peaks (crisis, climax, inciting spike, key inversion). Leave quiet beats quiet. References: `references/emotion-mechanic-map.md` (lookup) and `references/ink-atrament-mechanics.md` (full surface).

**Per-beat stack** (lead mechanic in bold; extra layers only at peaks)

| Beat | Emotion / trajectory | Lead mechanic | Reinforcing layers | Rationale |
|------|----------------------|---------------|--------------------|-----------|
| {beat} | {emotion} / {trajectory} | **{Layer-1 hook or recipe}** | {L2–L4 cues, or — for quiet beats} | {why this reinforces the warranted emotion; if you can't write it, drop it} |

**Core-Loop Declaration(s)** (Step 2.5 — the rail; one row per loop). Each load-bearing hook must be the engine of a declared loop, or it's inert decoration on a branch-tree. A healthy story stacks at least one inner and one outer loop. Build each on the scaffold in `references/ink-atrament-mechanics.md § Layer 2.5`.

| Loop | Reader action | Hook moved | Feedback (world answers) | Emotional needle | Polarity | Exit condition | Wavelength |
|---|---|---|---|---|---|---|---|
| {name} | {what the reader does repeatedly} | {Tier-1 hook} | {how the changed hook visibly re-renders} | {feeling each pass} | reinforcing / balancing | {threshold or event that ends it} | inner / outer |

**Branching shape** (chosen at assembly; `references/branching-shapes.md`): **{Branch-and-Bottleneck (default) | Spoke-and-Hub | Loop-and-Grow | Gauntlet | Quest}** — {one line on how it connects the loops above; bottlenecks / hub named}.

**Tier-1 vocabulary** (3–5 hooks; the Layer-1 declarations realized as `VAR`/`LIST` in Phase 4)
- `{var}` — {hook} — {which beats/emotions it carries} — {which declared loop it drives}

**Presentation, pacing & computation cues** (Layers 1.5–4 — prose/structure guidance, not variables)
- {per beat or global: once-only choices, `# OBSERVE` + `# TOOLBAR` meters / `[progress]` bars, pacing (`# continue_maximally: false`, `[>>>N]`, `# AUTO_CHOICE`), `# AUDIOLOOP`/`# BACKGROUND`, stdlib (`INCLUDE wondo/…`: `chance`, `raise`/`lower`, pronouns), any `RANDOM`/`chance()` skill check — each tagged with the beat it serves and a one-line rationale.}

## POV (Phase 3)
- Person, tense, narrator stance, register: {p, t, s, r}
- Prose profile: **{dialogue-heavy | environmental | action-forward | atmospheric | minimalist}**
- Vocabulary register: **{plain | literary | colloquial | technical | elevated}**
- Target audience: **{all-ages | young-adult | new-adult | adult}**
- Reading-level target: grade {N}
- Content warnings: {list}

## Cast voice signatures (Phase 3)
| Character | Vocab register | Stress fragmentation | Deflection strategy | Speech tic | Concrete particular |
|---|---|---|---|---|---|
| {protagonist} | {register} | {how speech fragments under stress} | {how they avoid the difficult topic} | {one phrase, optional} | {≥1 specific, non-functional detail — a chipped tooth, folds receipts in thirds} |
| {npc 1} | … | … | … | … | … |
| {npc 2} | … | … | … | … | … |

## Endings (Phase 4)
Realizes the Phase 1 ending-fan as named conclusions with target distributions. Each carries the warranted emotion it should leave the reader with.

| Ending ID | Target % | Warranted emotion | Stance |
|---|---|---|---|
| `END_{name}` | {%} | {emotion} | {one sentence on what the protagonist is left with} |

## Mechanic taxonomy (Phase 4 realization)
The Tier-1 hooks from the mechanic map, declared as `VAR`/`LIST`. The vocabulary is the eleven Tier 1 hooks (no `knowledge` — model learned information as `clue`). Each records which beat-emotion it serves.

| VAR name | Hook type | Initial value | Beat / emotion served |
|---|---|---|---|
| {var} | {flag/counter/visited/inventory/timer/trust/currency/npc_state/ending_condition/clue/choice_memory} | {value} | {which beat's warranted emotion this reinforces} |

## Visible state (Phase 4 — `# OBSERVE` + `# TOOLBAR`)
Any hook can be made reader-visible by registering it with `# OBSERVE: var` and rendering it in a `# TOOLBAR: fn` (status line, `[progress]` bar, or overlay button). Visibility is an emotional dial: show to make a feeling inexorable or to implicate; hide (no `# OBSERVE`) to produce unease. (The old `# DISPLAY`/`# ITEMS`/`# PLACES` directives are deprecated.)

| VAR/LIST | Shown? (`# OBSERVE`) | Toolbar render | Nudge direction |
|---|---|---|---|
| {var} | yes / no | {status line / `[progress]` bar / overlay button / —} | {which choice this state quietly points toward} |

## Items (Phase 4)
| VAR name | Pickup knot | Use knot(s) | Counterfactual |
|---|---|---|---|
| `has_{item}` | {knot} | {knot} | {what happens at the use knot when missing} |

## Maps (Phase 4)
| LIST name | Members | Semantics | Mutators | Readers |
|---|---|---|---|---|
| {list} | {members} | {set or enum} | {knots that mutate} | {knots that read} |

## Subplot registry
| Subplot ID | Start knot | Develop knots | Resolve knot |
|---|---|---|---|
| `{id}` | {knot} | {knot, knot, knot} | {knot or `END_{name}`} |

## Active anti-cliché list
The universal list (always active) plus the per-profile list selected at Phase 3. Verify-ink loads this directly from `references/craft-rules.md` based on `prose_profile` above; the section here is for the author's reference.

- See `references/craft-rules.md § Anti-AI cliché filter`.
- Active per-profile list: **{prose_profile}**.

## Override log
Any deliberate violations of the craft rules, emotion-validation gates, or Wondo thresholds, with rationale.

| Rule | Violation | Why this is correct here |
|---|---|---|
| {e.g. NR-3path} | {2-option choice at knot `crossroads`} | {fork is two equally weighty values; binary is the point} |
| {e.g. flat-contour} | {3 sustained beats mid-story} | {deliberate breathing room between two spikes} |
```

---

## Authoring sequence

1. **Phase 1** creates the constitution: frontmatter (logline, theme) + Provenance (from Phase 0) + Length budget (from Phase 0) + the **Beat sheet** section.
2. **Phase 2** appends the **Mechanic map** (per-beat stack, Tier-1 vocabulary, presentation cues).
3. **Phase 3** appends POV + the cast voice signatures table.
4. **Phase 4** appends Endings, Mechanic taxonomy, Visible state, Items, Maps, and the Subplot registry.
5. The override log accumulates as the phases surface deliberate threshold or emotion-validation violations.

`ratified` is set on the day Phase 4 closes and `{slug}-outline.ink` passes verify-ink (the outline hard gate). Update it when the constitution is materially edited (don't update for typos).

## Sequence with the .ink files

The skill writes the constitution **alongside** the two .ink files (`{slug}-outline.ink` and `{slug}.ink`), not into them. Each .ink file keeps its own artifact comment headers (`// Cast (locked at Phase 3):`, `// Endings (locked at Phase 4):`, etc.) so a single-file Ink reader still gets the structural picture. The constitution carries the design + editorial layer (beat sheet, mechanic map, prose profile, voice signatures, accessibility, subplots) that doesn't fit cleanly into Ink comments.

All three should agree. If they drift, the constitution is canonical for design + editorial questions; the Ink files are canonical for structure. The outline and prose files share the same skeleton — they differ only in knot-body prose — so structural drift between them is itself a bug to fix.

## Frozen skeleton (outline → prose)

After the outline file (`{slug}-outline.ink`) is emitted and the author signs off, the skeleton is **frozen**. The prose pass may not add knots, rename labels, reroute diverts, or introduce new VARs/LISTs/items. Only prose inside each knot grows. If prose drafting surfaces a real structural need, return to the relevant phase, re-emit the outline, re-verify, re-sign-off, then resume. The constitution should reflect the current outline at all times — re-emit alongside any outline change.
