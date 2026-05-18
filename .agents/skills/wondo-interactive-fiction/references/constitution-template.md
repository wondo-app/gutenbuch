# Story constitution — `{slug}-constitution.md`

The skill writes one of these per story at Gate 2 and appends to it through Gates 3–8. It is the single source of truth for craft-rules verification: `verify-ink.ts` reads it, and `wondo-pixellab-assets` reads it (for prose_profile and content_warnings) when it runs downstream.

The .ink file references it via a `// CONSTITUTION: {slug}-constitution.md` comment in the head matter so verifier and author both know where to look.

Lives at `stories/{slug}/{slug}-constitution.md`.

---

```markdown
---
slug: {slug}
title: {Story Title}
provenance: {original | self-conversion | public-domain-adaptation}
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

## Provenance (Gate 0)
{One-paragraph summary: original IF, self-conversion of {source}, or public-domain adaptation of {source} ({author}, {year}). Cultural-context stance, attribution line, edition risk.}

## Length budget (Gate 1)
- Total runthrough: {N} minutes
- Average single-path words: ~{N × 200}
- Total prose budget (multi-path ~2×): ~{N × 400}
- Approximate knot count: ~{N}–~{2N}

## POV (Gate 2)
- Person, tense, narrator stance, register: {p, t, s, r}
- Prose profile: **{dialogue-heavy | environmental | action-forward | atmospheric | minimalist}**
- Vocabulary register: **{plain | literary | colloquial | technical | elevated}**
- Target audience: **{all-ages | young-adult | new-adult | adult}**
- Reading-level target: grade {N}
- Content warnings: {list}

## Cast voice signatures (Gate 3)
| Character | Vocab register | Stress fragmentation | Deflection strategy | Speech tic |
|---|---|---|---|---|
| {protagonist} | {register} | {how speech fragments under stress} | {how they avoid the difficult topic} | {one phrase, optional} |
| {npc 1} | … | … | … | … |
| {npc 2} | … | … | … | … |

## Endings (Gate 4)
| Ending ID | Target % | Stance |
|---|---|---|
| `END_{name}` | {%} | {one sentence on what the protagonist is left with} |

## Mechanic taxonomy (Gate 5 mapping)
| VAR name | Hook type | Initial value | Notes |
|---|---|---|---|
| {var} | {flag/counter/visited/inventory/timer/trust/currency/npc_state/ending_condition/knowledge/clue/choice_memory} | {value} | {what it gates or accumulates} |

## Display variables (Gate 6 — Wondo-only)
| VAR name | Reader-visible tell | Nudge direction |
|---|---|---|
| {var} | {what the reader sees in prose / UI} | {which choice this state quietly points toward} |

## Items (Gate 7)
| VAR name | Pickup knot | Use knot(s) | Counterfactual |
|---|---|---|---|
| `has_{item}` | {knot} | {knot} | {what happens at the use knot when missing} |

## Maps (Gate 8)
| LIST name | Members | Semantics | Mutators | Readers |
|---|---|---|---|---|
| {list} | {members} | {set or enum} | {knots that mutate} | {knots that read} |

## Subplot registry
| Subplot ID | Start knot | Develop knots | Resolve knot |
|---|---|---|---|
| `{id}` | {knot} | {knot, knot, knot} | {knot or `END_{name}`} |

## Active anti-cliché list
The universal list (always active) plus the per-profile list selected at Gate 2. Verify-ink loads this directly from `references/craft-rules.md` based on `prose_profile` above; the section here is for the author's reference. Re-print or link as needed:

- See `references/craft-rules.md § Anti-AI cliché filter`.
- Active per-profile list: **{prose_profile}**.

## Override log
Any deliberate violations of the craft rules or Wondo thresholds, with rationale.

| Rule | Violation | Why this is correct here |
|---|---|---|
| {e.g. NR-3path} | {2-option choice at knot `crossroads`} | {fork is two equally weighty values; binary is the point} |
```

---

## Authoring sequence

1. **Gate 2** writes the frontmatter + provenance + length-budget + POV sections.
2. **Gate 3** populates the cast voice signatures table.
3. **Gate 4** populates the endings table.
4. **Gate 5** populates the mechanic taxonomy table.
5. **Gate 6** populates the display variables table.
6. **Gate 7** populates the items table.
7. **Gate 8** populates the maps table.
8. **After Gate 8** (or earlier if the author articulates them) the subplot registry is filled in.
9. The override log accumulates as the gates surface deliberate threshold violations.

`ratified` is set on the day Gate 8 closes and `{slug}-outline.ink` passes verify-ink (the Phase A hard gate). Update it when the constitution is materially edited (don't update for typos).

## Sequence with the .ink files

The skill writes the constitution **alongside** the two .ink files (`{slug}-outline.ink` and `{slug}.ink`), not into them. Each .ink file keeps its own gate-artifact comment headers (`// Cast (locked at Gate 3):` etc.) so a single-file Ink reader still gets the structural picture. The constitution carries the editorial layer (prose profile, voice signatures, accessibility, subplots) that doesn't fit cleanly into Ink comments.

All three should agree. If they drift, the constitution is canonical for editorial questions; the Ink files are canonical for structure. The outline and prose files share the same skeleton — they differ only in knot-body prose — so structural drift between them is itself a bug to fix.

## Frozen skeleton (Phase A → Phase B)

After Phase A emits `{slug}-outline.ink` and the author signs off, the skeleton is **frozen**. Phase B may not add knots, rename labels, reroute diverts, or introduce new VARs/LISTs/items. Only prose inside each knot grows. If prose drafting surfaces a real structural need, return to the relevant gate, re-emit the outline, re-verify, re-sign-off, then resume Phase B. The constitution should reflect the current outline at all times — re-emit alongside any outline change.
