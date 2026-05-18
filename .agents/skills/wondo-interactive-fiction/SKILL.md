---
name: wondo-interactive-fiction
description: Walk a Wondo author through nine hard editorial gates and produce a publishable Ink gamebook file. Use whenever the user wants to write, draft, structure, or compile a Wondo gamebook, design interactive fiction for the Wondo platform, optimize for Wondo's Story Card and Insights analytics, convert their own fiction to Ink for Wondo, or adapt a public-domain work into Wondo Ink. Trigger on phrases like "Wondo story," "gamebook in Ink," "interactive fiction for Wondo," "convert my novel to Ink for Wondo," "adapt a public-domain work for Wondo," or any pairing of Ink authoring with Wondo's editorial expectations. Even if the user just says "help me write an interactive story" while working in a Wondo context, prefer this skill — it is constructive and Wondo-specific.
license: MIT
metadata:
  type: constructive
  mode: gated-authoring
  domain: wondo-interactive-fiction
  produces: .ink
---

# Wondo Gamebook: Gated Authoring Skill

Walk a Wondo author through nine sequential editorial gates, then produce two verified Ink gamebook files: a wired-and-working outline (`{slug}-outline.ink`) that gates the full-prose final (`{slug}.ink`). Gates are **hard** — no Ink is produced until all nine are resolved. If the author asks to skip ahead, name the missing gate and run it.

This skill is constructive, not diagnostic. The author hasn't written anything yet; you're the editor at the start, preventing the structural mistakes that surface later as analytics warnings, fake choices, unreachable endings, and unmaintainable state.

Throughout the skill, placeholders use curly braces — never angle brackets.

## Core Principle

**Wondo's Story Card and Insights analytics are the rubric.** A well-structured Wondo gamebook earns clean numbers:

- 5 or so endings, each reachable on 5–60% of simulated runs
- No named knot reachable on fewer than 5% of runs
- Path variability between divergence ratios 0.45 and 0.84
- Choice density around 1 choice per 100–200 prose words
- Mean branching factor 2.0–3.5

**Wondo is a session-bounded reading platform.** Stories are read on phones, in single or repeated sessions. Total runthrough time is bounded (10–30 minutes). The length budget is locked early — Gate 1 — because every later cap depends on it.

If the gates are honored, the analytics are downstream of the design.

## Outline-first principle

The skill ships **two monolithic `.ink` files** per story. No chapter splits, no `INCLUDE` directives, no sequential-release audit. Structure is resolved end-to-end in the outline file and frozen before any prose is written.

- **`{slug}-outline.ink`** — produced after Gate 8. Every knot, choice, divert, VAR/LIST, item, and `=== END_* ===` resolved. Each knot carries **one short prose paragraph** that establishes scene, voice, and stakes — enough that the file plays end-to-end as a working gamebook. This file alone is shippable.
- **`{slug}.ink`** — produced only after the outline file verifies clean and the author explicitly signs off. Same structure as the outline, with each knot expanded to full prose. The skeleton is **frozen**: no new knots, no renamed labels, no new VARs/LISTs/items. Only prose inside knots grows.

"Outline gates prose" is the load-bearing rule. If the prose pass surfaces a structural need (a missing branch, an item with no use), the author returns to the relevant gate and re-emits the outline before resuming.

---

## The Nine Gates

Order is fixed. Each gate produces a small artifact (Ink comment block, knot stub) the next gate reads.

| # | Gate | Question | Artifact |
|---|---|---|---|
| 0 | **Provenance** | Original IF, self-conversion, or public-domain adaptation? | `// Provenance:` header |
| 1 | **Length budget** | Total runthrough minutes, source / gameplay / path word counts? | `// Length budget:` header |
| 2 | **POV** | Voice, tense, person? | `// POV:` header |
| 3 | **Characters** | Who's in this story, how often? | `// Cast:` table |
| 4 | **Endings** | Conclusions, named, with target distributions? | `=== END_x ===` stubs |
| 5 | **Gameplay variables** | What state gates which content? | `VAR` declarations + gate map |
| 6 | **Display variables** | What state is reader-visible and nudges path selection without gating reachability? | `VAR` declarations + visibility map |
| 7 | **Items** | Boolean inventory tokens, picked up where, used where? | `VAR has_x = false` + pickup/use knots |
| 8 | **Maps** | Sets of locations or states forming the structural skeleton? | `LIST` declarations + knot skeleton |

After Gate 8, run the two-phase assembly: emit `{slug}-outline.ink`, verify it, get explicit author sign-off, then emit `{slug}.ink` with full prose and verify again.

### Constitution artifact

The skill writes a parallel `stories/{slug}/{slug}-constitution.md` alongside the .ink file. It is the single source of truth for editorial choices that don't fit cleanly into Ink comments — prose profile, vocabulary register, target audience, reading-level estimate, content warnings, NPC voice signatures, subplot registry, and per-variable mechanic-hook tags. Gates 2–8 each populate one section; the .ink file references it via a `// CONSTITUTION: {slug}-constitution.md` comment in the head matter. `verify-ink.ts` reads the constitution to drive its craft-rules checks (anti-cliché scan, three-path warning, visible-consequence walk, subplot resolution, reading-level estimate). Template: `references/constitution-template.md`. Editorial principles backing the constitution: `references/craft-rules.md`.

---

## Skill arguments

The skill accepts a positional source path and optional flags. Arguments are **seeds, not commitments** — each gate still surfaces what's been resolved and lets the author override before locking. A flag just skips the question.

```
/wondo-interactive-fiction [<source-path>] \
  [--slug=<slug>] \
  [--minutes=<10-30>] \
  [--endings=<3-7>] \
  [--pov=<person>-<tense>-<stance>-<register>]
```

| Arg | Pre-fills | Default if omitted |
|---|---|---|
| `<source-path>` (positional) | Gate 0 source detection | Original IF (no source) |
| `--slug=<slug>` | Gate 0 working title / slug | ask |
| `--minutes=<n>` | Gate 1 total runthrough | ask |
| `--endings=<n>` | Gate 4 ending count | 5 |
| `--pov=...` | Gate 2 (4-tuple, e.g. `second-present-limited-hardboiled`) | ask |

**Auto-detected from the source file** (no arg needed; values surface at Gate 0/1 for confirmation):

- Source word count (`wc -w` minus PG boilerplate)
- Title / author / year (regex the Project Gutenberg header for files starting with `*** START OF THE PROJECT GUTENBERG EBOOK ***`)
- US-PD claim (the eBook header explicitly states it; still requires the author's plain-language confirmation per Gate 0's refusal criteria)

**What is NOT an arg** (these stay in the gate dialogue because their decision IS the gate):

- Character names + motivations
- Ending names + values + percentages
- Variable designs (gameplay / display / items / maps)
- Cultural-context stance (modernized to *what*, specifically)
- Antagonist identity

If a flag's value violates a gate's threshold (e.g. `--minutes=45`), refuse to lock — the threshold exists for a reason; surface the gate's refusal criterion and ask for an override or a corrected value.

---

## Gate 0 — Provenance

**Question:** Is this original interactive fiction, a conversion of the author's own existing fiction, or an adaptation of a public-domain work?

The answer changes how later gates are framed. Original IF is design; self-conversion is translation; public-domain adaptation is interpretation plus copyright.

**The three branches:**

- **Original** — new IF, no source. Later gates run as designed.
- **Self-conversion** — the author's own existing fiction (published novel, drafted novella, serialized prose). The dominant problem is faithfulness to the source.
- **Public-domain adaptation** — the author does not own the source. Dominant problems are copyright edges (translations, annotated editions, and other derivatives are often in copyright even when the underlying text isn't), cultural context, and attribution.

**Decisions to extract from the author:**

For all branches:
- **Branch.** Pick one of the three.
- **Working title.**

For self-conversion:
- **Source provenance.** Source title, status (published, drafted, or WIP). Word count is locked at Gate 1.
- **Canonical ending.** Preserved as one Wondo ending, preserved as the dominant Wondo ending, or absent. Gate 4 will hold the author to this.

For public-domain adaptation:
- **Source verification.** Title, author, original publication year. Author confirms in plain language that the source is public-domain in their jurisdiction. If they aren't sure, refuse — confirming is the author's responsibility. Auto-detect title/author/year from the Project Gutenberg header when present and surface for confirmation.
- **Edition risk.** Author confirms they're working from an out-of-copyright edition. Translations of public-domain works are a common copyright trap; a 2026 English-language *Crime and Punishment* is almost certainly an in-copyright translation.
- **Cultural-context stance.** Preserved, modernized, or relocated. Propagates into Gate 2 (register) and Gate 3 (names).
- **Attribution.** How the source is credited in the Wondo publication. Default: an "Adapted from..." line surfaced in the story description, not buried.

**Refuse to advance** if the branch is unclear; if public-domain adaptation lacks public-domain confirmation, edition-risk acknowledgment, or cultural-context stance.

**Artifacts:**

```ink
// Provenance (locked at Gate 0): ORIGINAL
```

```ink
// Provenance (locked at Gate 0): SELF-CONVERSION
//   Source: {title}, {status}
//   Canonical ending: preserved-as-ending | preserved-as-dominant | absent
```

```ink
// Provenance (locked at Gate 0): PUBLIC-DOMAIN ADAPTATION
//   Source: {title} by {author}, {year}
//   Edition: {out-of-copyright edition}
//   Cultural context: preserved | modernized | relocated to {setting}
//   Attribution: {how surfaced to readers}
```

---

## Gate 1 — Length Budget

**Question:** What is the total runthrough time, and what prose-word budgets follow from it?

**Wondo is session-bounded.** Readers consume stories on phones, with bounded session-length expectations. Length is platform-shaped, not author-discretionary.

- **Total runthrough (single playthrough):** 10–30 minutes. Below 10 minutes, the story doesn't justify session-attention. Above 30 minutes, retention collapses.
- **Reading speed assumption:** 200 words/minute (the platform's calibration). A 20-minute story reads ~4,000 prose words *along a single playthrough* — not 4,000 total words written, since branching authors more prose than any single playthrough reads.

The budget gates **before** characters, endings, and variables because every later cap depends on it. A 30-minute story can sustain 5 endings and more state; a 10-minute story can't.

**Decisions to extract:**

- **Source word count.** Required for self-conversion and public-domain adaptation. (Original IF: skip — there is no source.) Approximate is fine; order-of-magnitude matters more than precision.
- **Total gameplay target (minutes).** A single number, 10–30.
- **Average path words.** Total minutes × 200. The expected prose budget for a single playthrough.
- **Total prose budget (gameplay words).** Average path × ~2 (multi-path inflation; rule-of-thumb that branching authors roughly double the prose written versus prose any one reader sees on one path). Sanity-check against the author's writing capacity.
- **Approximate knot count.** Total minutes ÷ 0.5–1, rounded — a 20-minute story typically lands 20–40 knots. Not a hard cap; the structural decisions in Gates 4–8 land the actual number.

**Source-length guidance:**

- **Self-conversion.** Source word count gives a faithfulness ceiling. A 50,000-word novella cannot become a 30-minute Wondo gamebook with all source content preserved — only ~6,000 prose words fit a 30-minute single path. Commit to subset-selection or compression, not preservation. Refuse if the author says "translate the whole novel."
- **Public-domain adaptation.** Source word count gives a budget ratio. A 7,000-word pulp story plausibly targets 20-minute single-path gameplay (multi-path inflation roughly doubles to ~8,000 written words). A 200,000-word novel cannot fit at any point on the spectrum — refuse without an explicit "subset" or "compression" stance.

**Refuse to advance** if total gameplay is outside 10–30 minutes, or if a self-conversion or public-domain adaptation skips the source word count.

**Artifact:**

```ink
// Length budget (locked at Gate 1):
//   Source: ~{source_words} words ({original | self-conversion | public-domain})
//   Total gameplay target: {N} minutes
//   Average path words (single playthrough): ~{N × 200}
//   Total prose budget (gameplay words, multi-path ~2×): ~{N × 400}
//   Approximate knot count: ~{N} – ~{2N}
```

---

## Gate 2 — POV

**Question:** Voice, tense, person?

POV is locked first among prose decisions because every prose decision depends on it. Wondo's analytics don't care about POV directly, but pacing and reader immersion collapse if it drifts mid-story.

**Decisions to extract:**

- **Person:** First, second, or third. Second is the gamebook default; first and third both work but require deliberate craft.
- **Tense:** Present or past. Present is the gamebook default for immediacy.
- **Narrator stance:** Limited, omniscient, or unreliable. The most-skipped decision and the one most likely to cause inconsistency.
- **Register:** One adjective — literary, conversational, hard-boiled, lyrical, comedic.
- **Prose profile.** One of `dialogue-heavy`, `environmental`, `action-forward`, `atmospheric`, `minimalist`. Locks the prose register and activates a profile-specific anti-AI cliché list at verify time. Defaults: `environmental` for self-conversion or public-domain adaptation of literary sources, `dialogue-heavy` for original IF. See `references/craft-rules.md § Prose profiles`.
- **Vocabulary register.** One of `plain`, `literary`, `colloquial`, `technical`, `elevated`. Distinct from the four-tuple "register" above (which captures *tone*); this captures *word choice density and difficulty*.
- **Target audience.** One of `all-ages`, `young-adult`, `new-adult`, `adult`. Drives content-warning policy and reading-level target.
- **Reading-level target.** Flesch-Kincaid grade-level estimate (an integer; 6–10 is typical for `young-adult`, 8–12 for `adult`). Verify-ink computes the actual FK grade across all knot prose and warns at ≥2-grade divergence.
- **Content warnings.** Free-form list of advisories (e.g. `["violence:moderate", "loss-of-loved-one"]`) the Story Card will surface. Validated against `target_audience` — `all-ages` cannot carry `violence:graphic`.

**For self-conversion and public-domain adaptation, additionally:**
- **Inheritance vs. shift.** State whether the Wondo POV preserves the source's or deliberately shifts it. A third-person novel becoming second-person Ink is a real authorial choice — second person invites reader identification differently than the source did. Default is inheritance (auto-detect source POV and surface for confirmation); shifts get recorded as deliberate departures.
- **For relocated public-domain adaptations:** the register must reflect the new setting. A relocated *Pride and Prejudice* in present-day Lansing can't be literary register without straining.
- **Prose profile inheritance.** Default is to infer prose_profile from the source text (literary atmospheric source → `atmospheric`; pulp adventure → `action-forward`) and surface for confirmation; the author can override.

**Refuse to advance** if any of the four core decisions is unspecified, prose_profile is unset, vocabulary_register is unset, target_audience is unset, reading-level target is unset (estimate is fine), or content warnings are missing for `young-adult`/`new-adult`/`adult`. For self-conversion and public-domain adaptation, refuse to advance if the source POV cannot be inferred from the supplied text — the inheritance default needs something to inherit from.

**Artifacts:**

```ink
// POV (locked at Gate 2): {person}, {tense}, {stance}, {register}
// Prose profile: {profile} | Vocabulary: {register} | Audience: {target} | Reading level: grade {N}
// Content warnings: {list}
// CONSTITUTION: {slug}-constitution.md
```

Gate 2 is also the gate where the skill **writes the constitution file** for the first time — populate the frontmatter, the Provenance section (from Gate 0), the Length-budget section (from Gate 1), and the POV section (from this gate). Subsequent gates append. Template: `references/constitution-template.md`.

---

## Gate 3 — Characters

**Question:** Who's in this story, how often?

The most common Wondo authoring mistake is introducing eight named characters in the opening act and never mentioning six again. Insights' "buried scene" warning fires on knots; the underlying disease is usually a buried character.

**Decisions to extract:**

- **Protagonist.** Name (or "unnamed"). One sentence on who they are. One sentence on what they want at the start.
- **Named cast.** Up to 5. More is a red flag for typical Wondo length (Gate 1's 10–30-minute budget); push back.
- **Screen-time budget.** Target percentage of runs each character appears in. Protagonist is 100% by definition. Below 20%, downgrade to "atmospheric" (mentioned, not interactive) or cut.
- **Motivation.** One verb-phrase per character. Vague ("be mysterious") rejected; concrete ("recover the letter") accepted.
- **Voice signature.** Per named character (protagonist included), record:
  - **Vocab register** — formal / casual / slang / period / technical.
  - **Stress fragmentation** — under pressure, do they ramble, clip, fall silent, or hold form?
  - **Deflection strategy** — when avoiding the difficult topic, how do they redirect?
  - **Speech tic** — one optional recurring phrase or verbal tell.
  
  Voice-homogeneity test: a line of this character's dialogue should not be reassignable to another named character without the name tag. If it could be swapped, the voices haven't differentiated yet — keep working until they do. See `references/craft-rules.md § NPC voice`.

**For self-conversion and public-domain adaptation, additionally:**
- **Cast inheritance.** Mark which named characters come from the source and which are new. The 5-character ceiling still applies — a *War and Peace* adaptation can't bring all 580. If the source's cast exceeds 5, push back on which characters can become atmospheric ("mentioned, not interactive") rather than enforce a hard cut, but record source attribution for any name beyond the cap.
- **Name handling.** Default is to inherit source names verbatim. Modernization or relocation (Elizabeth Bennet in present-day Lansing → Liz Bennet) is a deliberate departure that gets a one-sentence reason.
- **Inherited motivation alignment.** For each inherited character, confirm their Wondo motivation is consistent with the source. Departures get a one-sentence editorial reason.

**Refuse to advance** if any character lacks a motivation or a voice signature, more than 5 named cast without source attribution or justification, or screen-time budget that doesn't sum sensibly.

**Artifacts:**

```ink
// Cast (locked at Gate 3):
//   Protagonist: {name or "unnamed"} — {wants}
//   {character} — {motivation}, screen-time {X}% of runs
//   (full voice signatures recorded in {slug}-constitution.md § Cast voice signatures)
```

The voice-signature table itself lives in the constitution (it doesn't fit cleanly in Ink comments). Append it to the constitution's Cast voice signatures section.

---

## Gate 4 — Endings

**Question:** What are the conclusions, named, with target distributions?

Endings are designed before content because endings define what the story is *about*. A story with `dignified`, `quiet_exit`, `accidental_triumph`, `pyrrhic_victory`, `famous_disaster` is a story about how value gets defined. Authors should know which one they're writing before they write it.

**Wondo target distribution.** No ending below 1% or above 60%. Healthiest for 5 endings is 15–25% each, but a deliberately bottlenecked story can target up to 50% on the dominant ending without warning.

**Decisions to extract:**

- **Ending count.** 3–7. Fewer collapses path variability; more makes percentages too thin.
- **Ending names.** Internal only — readers never see them. Names are values-laden, not outcome-laden: `dignified` not `wins`, `quiet_exit` not `dies`. Forces articulation of what each ending *means*.
- **Target distribution.** Sums to 100. Deliberate skew gets recorded as override.
- **Ending stance.** One sentence per ending: what the protagonist is left with.

**For self-conversion and public-domain adaptation, additionally:**
- **Canonical ending placement.** From Gate 0, you know whether the source ending is preserved as one ending, the dominant ending, or absent. Hold the author to it. If "preserved as dominant," the canonical ending must be the highest-targeted ending and may need an override above 60% (Cummings's gift-evaporates close, for example, can plausibly target 50%+).
- **Departures recorded.** Each ending that departs from the source gets one sentence on what it offers the source did not. "What if Elizabeth refused Darcy a second time" is legitimate; "I just wanted a happy ending" is not.

**Refuse to advance** if an ending is named in win/lose terms, count is outside 3–7 without override, or any percentage is below 5% or above 60% without override.

### Subplot registry (locked at Gate 4)

After endings, declare 0–3 subplots — secondary narrative threads that aren't covered by the main divergence (a relationship arc, a side mystery, a recurring object, a slowly-revealing piece of backstory). Each subplot records:

- **id** — short snake_case identifier (e.g. `lin_trust`, `clock_tower`).
- **start knot** — where the thread first surfaces.
- **develop knots** — 1–3 knots that advance it.
- **resolve knot** — where it closes (can be an `END_*` or a mid-game knot).

Subplots are advisory but tracked. `verify-ink.ts` walks each subplot's start → develop → resolve chain on simulated runs and warns when no walk reaches the resolve knot — that means readers can find the start and develop knots but never see the payoff. Threads that never resolve are dangling; readers feel the gap even when they can't name it.

Empty registry is fine. What's not fine is unregistered subplot threads in the prose — if the author keeps mentioning Lin's trust score across the story but it has no resolve knot, that's a craft issue.

**Artifact:**

```ink
// Endings (locked at Gate 4):
//   END_dignified         — target 22% — protagonist accepts loss with self-respect intact
//   END_quiet_exit        — target 18% — withdraws without resolving
//   END_accidental_triumph — target 25% — wins by losing the original goal
//   END_pyrrhic_victory   — target 20% — wins, pays beyond what they expected
//   END_famous_disaster   — target 15% — failure becomes public spectacle

=== END_dignified ===
// stub
-> END

=== END_quiet_exit ===
-> END
```

---

## Gate 5 — Gameplay Variables

**Question:** What state gates which content?

Gameplay variables change *what is reachable*. Conditioning a choice on `gold > 5` is gameplay. Conditioning on `mood == "tired"` is probably display (Gate 6) unless tiredness actually closes off a knot.

Conflating gameplay and display variables is the most common cause of fake-choice warnings. Separate them at design time.

**Decisions to extract per variable:**

- **Name** (Ink-legal: snake_case, no leading numbers, no Ink keywords).
- **Type and initial value** (`int 0`, `bool false`).
- **Hook type.** One of `flag | counter | visited | inventory | timer | trust | currency | npc_state | ending_condition | knowledge | clue | choice_memory`. Records *why* this variable exists. Recorded in the constitution's mechanic-taxonomy table. Vocabulary borrowed from spec-kit's mechanic taxonomy; full definitions in `references/craft-rules.md § Mechanic hook taxonomy`.
- **Gate.** Which knot does this gate? "If `has_key` is false, the cellar is unreachable" — real gate. "If `mood` is sad, the prose mentions rain" — not a gate, that's display.
- **Mutator.** Which knot or choice changes it? If nothing changes it, it's a `CONST` or it doesn't belong here.

**Acid test.** A variable belongs in Gate 5 iff removing it would change *which knots are reachable* across 100 runs. If removing it only changes prose, move to Gate 6.

**Refuse to advance** if any variable lacks a mutator, lacks a gate, or count exceeds 8 without override. Wondo's serial-fiction context rewards small state vocabularies.

**Artifact:**

```ink
// Gameplay variables (locked at Gate 5):
//   gold        int 0      — gates merchant_purchase if gold < 5
//   has_letter  bool false — gates magistrate_confrontation
//   trust       int 0      — gates ally_helps if trust < 3

VAR gold = 0
VAR has_letter = false
VAR trust = 0
```

---

## Gate 6 — Display Variables

**Question:** What state is reader-visible and nudges path selection without gating reachability?

Display variables are reader-perceptible meters or tells the platform surfaces. Wondo's runtime renders declared `VAR` values to the reader natively — authors don't need to design a separate visibility convention. Their job is to give the reader something to *see and respond to* — a recurring on-screen indicator that subtly motivates one branch over another.

**They are not silent prose re-colorings.** A variable that flips a single buried clause from "the innkeeper, whom you've never spoken to" to "the innkeeper, who recognized you yesterday" fails the visibility test: the reader of *that* run sees only one version and can't compare. Reserve those re-colorings for choice-result text or knot-specific authoring; they aren't state.

**Decisions to extract per variable:**

- **Name, type, initial value.**
- **What the reader sees.** A specific recurring on-screen surface — NPC dialogue tone, environment tell, narrator register, ambient news ticker, status indicator. One sentence answering "when this changes, what does the reader notice?"
- **Nudge direction.** What choices does this state quietly point the reader toward? "High terror → reader feels protective → leans toward gentler choices." If the answer is "none," it's not a display variable — it's atmosphere.
- **Mutator.** Which knot or choice changes it.

**Acid test (two parts):**

1. **Reachability test (negative):** removing the variable does not change which knots are reachable. If removal changes reachability, move to Gate 5.
2. **Visibility test (positive):** the reader visibly notices the variable's state on a single playthrough. If the answer is "they read one branch and never see the other version," the variable adds nothing the reader can act on — cut or restate as a meter.

**Refuse to advance** if any variable is invisible to the reader (silent re-coloring), has no nudge direction (atmosphere, not motivation), has no mutator (it's `CONST`), or the count exceeds ~8.

**Artifact:**

```ink
// Display variables (locked at Gate 6):
//   jenks_terror   int 2 — visible: NPC body language tics in every Jenks scene;
//                          nudge: high → reader leans toward protective choices.
//                          Mutated by experiment outcomes and pushiness.
//   vance_in_news  int 1 — visible: chyron / push-notification interstitials between scenes;
//                          nudge: high → urgency, leans toward confrontation.
//                          Increases with story progression and escalations.

VAR jenks_terror = 2
VAR vance_in_news = 1
```

---

## Gate 7 — Items

**Question:** Boolean inventory tokens, picked up where, used where?

Items are constrained gameplay variables: boolean (`has_key = false → true`), with a strict requirement of pickup-knot and use-knot. They get their own gate because the most common item mistake is creating one that's picked up but never used (or vice versa) — invisible until it surfaces in Insights.

**Decisions to extract per item:**

- **Variable name.** Conventions: `has_x` for objects, `picked_up_x` for evidence, `learned_x` for facts.
- **Pickup knot.** Where the variable flips false to true. Must be a real knot in Gate 8's map.
- **Use knots.** At least one knot conditions on this item. Without a use, the item doesn't exist — cut it.
- **Counterfactual.** What happens if the reader reaches the use-knot without the item? Authored explicitly. Items that silently no-op when missing are the worst form of fake choice.

**Refuse to advance** if any item lacks a pickup, a use, or a counterfactual. Or if more than 5 items without override — large inventory states are out of scope for Wondo's serial format.

**Artifact:**

```ink
// Items (locked at Gate 7):
//   has_letter   pickup: study_desk     use: magistrate_confrontation   counterfactual: magistrate refuses to see you
//   has_key      pickup: housekeeper    use: cellar_door                counterfactual: routes to give_up
//   learned_name pickup: overheard_chat use: confront_villain           counterfactual: scene plays as bluff

VAR has_letter = false
VAR has_key = false
VAR learned_name = false
```

---

## Gate 8 — Maps

**Question:** Sets of locations or states forming the structural skeleton?

A "map" in Ink is a `LIST` — a typed enumeration the runtime tracks membership in. Maps express things like which towns visited (a set), current emotional state (an enum), or evidence accumulated (a growing set).

Maps are where the bottleneck-and-windows architecture lives. The "windows" in *Magnificent Possession* are exactly what `LIST visited_windows = ()` tracks: a small growing set, gating optional content without bloating gameplay-variable namespace.

**Decisions to extract per list:**

- **Name and members.** 2–8 members.
- **Semantics.** Set (membership grows, e.g., locations visited) or enum (one value at a time, e.g., current mood).
- **Mutators and readers.** Which knots add to it, which read it.

**Architectural prompt.** For each map, ask: bottleneck spine, optional windows, or evolving protagonist state? If none of those, it's probably not a map — likely a single bool (Gate 5) or display variable (Gate 6).

**Refuse to advance** if any list has no readers, no mutators, or fewer than 2 members (a 1-member list is a `bool`).

**Artifact:**

```ink
// Maps (locked at Gate 8):
//   visited_windows  set  — members: garden, library, cellar, attic, harbor
//                          mutators: each window's entry knot
//                          readers: ending selector, late-act prose
//   protagonist_mood enum — members: composed, anxious, defiant, resigned
//                          mutators: pivot scenes
//                          readers: dialogue knots, prose colorization

LIST visited_windows = ()
LIST protagonist_mood = (composed), anxious, defiant, resigned
```

---

## Assembling the Ink files

Only when all nine gate artifacts are in hand do you produce files. The skill emits **two monolithic `.ink` files** in two phases. The outline file gates the prose file: prose authoring cannot begin until the outline verifies clean and the author signs off.

**File paths:**
- `stories/{slug}/{slug}-outline.ink` — wired-and-working outline (Phase A)
- `stories/{slug}/{slug}.ink` — full-prose final (Phase B)

Both files share the same head matter (gate artifacts, VAR/LIST, `-> start`), the same knot structure, and the same endings. They differ only in what fills each knot body: one short paragraph in the outline, full prose in the final.

### Shared layout

```ink
// =====================================================
// {STORY_TITLE}
// Authored for Wondo. Ink format.
// =====================================================

// Gate 0 — Provenance
// {provenance block}

// Gate 1 — Length budget
// {budget block}

// Gate 2 — POV
// {header}

// Gate 3 — Cast
// {cast table}

// Gate 4 — Endings
// {ending table}

// Gate 5 — Gameplay variables
VAR ...

// Gate 6 — Display variables
VAR ...

// Gate 7 — Items
VAR ...

// Gate 8 — Maps
LIST ...

-> start

=== start ===
{knot body — one paragraph in outline, full prose in final}
+ [{choice text}] -> {target_knot}
    ~ {variable mutation}

// ... rest of the story's knots ...

=== END_canonical ===
{knot body}
-> END

=== END_dignified ===
{knot body}
-> END
// ... remaining endings ...
```

### Phase A — outline assembly

Emit `{slug}-outline.ink` with the layout above. Every knot body is **one short prose paragraph** — three to six sentences — that establishes scene, voice, and stakes in the resolved POV. Enough that a reader walking the file gets a coherent (if compressed) read; not enough to count as the finished prose.

```ink
=== start ===
Ray is in his study; Porky Jenks arrives sweating, with a confession and a demonstration. Establish the gift and the price by the end of the paragraph. POV: first-person, past, sardonic.
+ [Push him to demonstrate now] -> demos_arrival
    ~ ray_self_importance = ray_self_importance + 1
+ [Hear him out first] -> setup_listen
    ~ jenks_terror = jenks_terror - 1
```

The outline file must already be **wired and working**:

- Every named knot reachable on ≥5% of runs.
- Every choice changes a variable, mutates state, or leads to a different knot.
- Branching factor 2 or 3 per choice point.
- Every `=== END_* ===` reachable.
- `-> start` placed before any knot definition.

### Verification gate (hard)

Run `verify-ink.ts` against `{slug}-outline.ink`. If it does not exit 0, fix the outline and re-run. **Do not advance to Phase B on a failed verify.** Once it exits clean, surface the distribution table to the author and ask for explicit sign-off on the structure ("Outline plays clean. Endings hit their targets. OK to start prose?"). No sign-off → no prose.

### Phase B — prose assembly

Emit `{slug}.ink` by copying `{slug}-outline.ink` verbatim and expanding each knot body from one paragraph to full prose under the constitution's prose profile, POV, vocabulary, and reading-level target.

**Frozen skeleton.** Phase B may not change structure. No new knots. No renamed knots. No new choices, deleted choices, or rerouted diverts. No new VARs/LISTs/items. No moved or added mutations. Only the prose inside knot bodies grows.

If prose drafting surfaces a real structural need (a missing branch, an item with no use), **stop Phase B**, return to the relevant gate, re-emit the outline, re-verify, re-confirm sign-off, then resume. The outline is the contract.

For self-conversion and public-domain adaptation, Phase B prose is paraphrased from the source into IF rhythm — person/tense/register matching the inherited POV; voice matching the source; names matching the inherited cast. For original IF, Phase B prose is the author's invention under the constitution.

```ink
=== start ===
A warmish afternoon last spring. I was sitting in my study trying to figure out a plot when Porky Jenks came in to see me.
{the ~600-1000 words developing the opening beat, with Porky's confession,
 his demonstration, and the gift's mechanics rendered in the chosen POV and prose profile}
+ [Push him to demonstrate now] -> demos_arrival
    ~ ray_self_importance = ray_self_importance + 1
+ [Hear him out first] -> setup_listen
    ~ jenks_terror = jenks_terror - 1
```

### Authoring rules (apply to both files)

- Every named knot must be reachable on ≥5% of runs. The compiler doesn't check this; the publish-time simulator will.
- Every choice must change a Gate 5 variable, change a Gate 6 variable, change a Gate 7 item, mutate a Gate 8 map, or lead to a different knot. None of these = fake choice. Refuse.
- Branching factor 2 or 3 most of the time. Single-option "choices" are never acceptable — use a divert.
- Choice density around 1 per 100–200 prose words (measured against the prose file's word count, not the outline's). More feels like a flowchart; less collapses path variability.
- Total prose written stays roughly within Gate 1's budget. Going long on early knots squeezes the back half.
- **Mutate state at the destination knot, not on the choice line, when downstream conditionals depend on the new value.** The form `+ [Choice] -> target` followed by indented `~ var = …` lines does sometimes leave the variable un-updated by the time the *next* knot's conditional reads it — the divert and the mutation race, and the simulator's uniform random walk can silently land in the "stale state" branch every time. The reliable pattern is to put the mutation as the first line of the destination knot:

  ```ink
  + [Tell Lisbeth what you almost did.] -> fallout_love

  === fallout_love ===
  ~ lisbeth_bond = lisbeth_bond + 1
  {prose follows}
  ```

  Choice-line mutations are still fine for variables read *much* later (e.g. accumulator state surfaced at an end-of-story selector). They go wrong specifically when the next knot's first action is a conditional that reads the variable.
- **Prefer explicit player choices over `{ - cond: -> target }` switches for branching that depends on per-playthrough state.** The switch syntax works reliably for "ending selectors" (variables that have stabilised by the time you read them — e.g. `morning_after_intro` reading `secrecy_intact` after every choice in the story has been made). It works less reliably for branching mid-story on a variable mutated a knot or two earlier — see the choice-line mutation note above. Two player choices that route to two narrative branches give the random walker a 50/50 split it can actually hit; a conditional reading stale state gives it a deterministic-looking bias toward whichever branch matches the unmutated value.

---

## Verifying the files compile and play

Producing the files is not the last step. A file with a typo'd knot name, divert into nowhere, logical infinite loop, or an ending no run reaches can pass every authorial gate and still be unplayable. Wondo's runtime will reject some of those; Wondo's Insights simulator will flag the rest.

The verifier runs **twice** — once against `{slug}-outline.ink` after Phase A (hard gate for Phase B), and once against `{slug}.ink` after Phase B. Both files are monolithic (no `INCLUDE` directives), so the script's INCLUDE-resolution path is unused; each run analyzes a single file.

```
# Phase A — gates Phase B
node --no-warnings=ExperimentalWarning \
  .agents/skills/wondo-interactive-fiction/scripts/verify-ink.ts \
  stories/{slug}/{slug}-outline.ink

# Phase B — final
node --no-warnings=ExperimentalWarning \
  .agents/skills/wondo-interactive-fiction/scripts/verify-ink.ts \
  stories/{slug}/{slug}.ink
```

Each run executes four phases in order:

1. **Static structural checks** — regex over the source, before compile. Catches dangling diverts, orphan knots, tilde directives mid-line, missing endings block. The endings-block search accepts `// Endings (locked at Gate N)` for any digit, so files written under earlier skill numbering still parse.
2. **Compile** — `inkjs.Compiler` programmatically (same compiler Wondo's runtime uses). Catches syntax errors, undefined diverts, malformed conditionals.
3. **Smoke walk** — one fixed-seed random walk with a 5000-step cap. Catches files that compile but cycle forever, or files where `-> start` is misplaced (manifests as 1-step walks landing in `__terminal:unknown`).
4. **Distribution** — 400 random walks (default; configurable with `--runs`). Counts which `END_*` knot each walk terminated at, compared against the targets parsed from the endings comment block. Same probe Wondo's Insights simulator runs at publish, so a passing local run predicts a clean publish.

The script auto-installs `inkjs` into `~/.cache/wondo-gamebook/` on first run (about 30 MB, persists across runs). Requires Node.js 22+ (24 recommended).

**Exit codes:**
- `0` — all gating phases passed. Distribution table printed.
- `1` — compile failed, runtime errored, or static phase found a structural error (dangling divert, etc.). Read the diagnostic, fix the Ink, retry. Don't present the file until exit 0.
- `2` — compiled and walked OK, but distribution rubric failed: a declared `END_*` was never reached, or its share is below 1% / above 60% on N≥100 runs.
- `3` — craft-rules failure (only with `--strict-craft`). Anti-cliché hit, three-path violation, forced branch, missing visible consequence, unresolved subplot, or reading-level divergence. Without `--strict-craft` these are warnings.
- `64`, `66`, `69`, or `70` — invocation problem (bad flag, missing file, npm bootstrap failure, inkjs version mismatch).

**Common failures:**

| Diagnostic | Cause | Fix |
|---|---|---|
| `Dangling divert: -> X` | Typo'd knot name, or referenced a knot not yet written | Rename or add the missing stub |
| `COMPILE FAILED` | Syntax error inkjs caught | Read the inkjs message; fix the ink |
| `__max-steps` in smoke phase | Divert chain returns to itself without progress | Add a state mutation or choice in the cycle |
| Ending below 1% / above 60% | Path biases all-or-nothing | Add or remove choice routes to that ending |
| `declared ending never reached` | `END_x` named in Gate 4 block but no chain reaches it | Audit the divert chain feeding it |
| Named knot reached <5% | Buried scene; warn-only by default | Audit whether this knot belongs; if it does, raise its reach via choice routing. Pass `--strict-reach` to escalate to gating. |
| Tilde directive prints as prose | `~ has_key = true` written inline with text | Move the tilde to its own line |
| Smoke walk: 1-step `__terminal:unknown`, 0 prose words | `-> start` placed *after* all knot definitions; entry divert lands post-knots | Move `-> start` above the first knot |

Useful flags:
- `--runs <n>` — number of distribution walks (default 400). At `<100`, distribution thresholds are suppressed (informational only).
- `--seed <n>` — master seed; re-running with the same seed reproduces the same walks.
- `--seed-run <n>` — replay a single walk number from the master seed (debug aid).
- `--strict-reach` — gate on named knots reached <5% of runs.
- `--strict-craft` — escalate craft-rules warnings (anti-cliché, three-path, forced branch, visible consequence, subplot resolution, reading-level divergence) to a build failure (exit 3). Without the flag, these are reported but don't gate exit 0.
- `--no-distribution` — skip phase 4 (drop-in equivalent of the legacy bash behaviour).
- `--quiet` — single-line PASS/FAIL on stdout.
- `--json` — full report on stdout as JSON.

**If the script can't run** (no Node, no internet for the one-time install, restricted environment), don't skip silently. Tell the author: "The files are unverified — paste them into the Wondo authoring editor or a local Inky session and check the validator before publish, and treat sign-off on the outline as the author's own responsibility." Producing an unverified file while claiming it's verified — or skipping the outline-to-prose gate because the verifier didn't run — is the failure mode this section exists to prevent.

Full flag reference, exit codes, tunable thresholds, and extension points: `references/verify-ink.md`.

---

## Phase 9 — Asset brief

Runs after Phase B's `verify-ink.ts` exits 0 on `{slug}.ink`. Produces `stories/{slug}/{slug}-brief.md`, the asset-design contract that the `wondo-pixellab-assets` skill consumes.

You are the only place in the toolchain that has all the structured information the brief needs: the cast comment block (Gate 3), the endings comment block (Gate 4), the assembled knot tree (post-assembly), and the prose body (the source of "what scenes are worth illustrating"). Drafting it here means the pixellab skill never has to re-derive this information.

**Inputs**
- The just-assembled `stories/{slug}/{slug}.ink` file.
- The template at `.agents/skills/wondo-interactive-fiction/references/brief-template.md`. Treat it as authoritative — every section header and field comes from there.

**Walk the ink file and then populate the template fields from `.agents/skills/wondo-interactive-fiction/references/brief-template.md`:**

1. **Header** — title, slug, source path (`stories/{slug}/{slug}.ink`), generation date.
2. **Cast** — parse the `// Cast (locked at Gate 3):` comment block. Each character becomes a row with name, motivation, screen-time. Produce the per-character pixellab prompt but keep it focused on a few character details.
3. **Endings** — parse the `// Endings (locked at Gate 4):` comment block. Endings don't get illustrations directly, but they appear in the brief as context.
4. **Scenes** — walk knot bodies. For each knot whose body contains a clearly-illustratable beat or a frequented location, emit a scene row. Default cap: ~10 scenes; but the author can prune. Each scene row carries the knot name and a stylistic but focused description. Describe the visual elements and mood for each scene.
5. **Objects** — Optional to stories. Find objects that are plot-critical (Gate 7 items partially overlap, but pixellab's "objects" are visual props, not Gate 7 inventory tokens, so don't auto-populate from items).
6. **Ideation prompt / cover prompt / style suffix / palette** — Generate what goes there. The author then tunes these before invoking pixellab.

**Failure handling.** If the brief template can't be read, surface a one-line warning ("brief template missing — pixellab skill won't run cleanly until you grab a copy") but don't block `verify-ink.ts`'s pass/fail signal. The brief is a downstream input, not a publish blocker.

**Done message.** After `verify-ink.ts` exits 0 on `{slug}.ink` AND `{slug}-brief.md` is written, tell the author:

> Story compiled and walked clean (outline + prose). Brief drafted at `stories/{slug}/{slug}-brief.md`. Run `wondo-pixellab-assets` if you want illustrations, or ship the `.ink` files to Wondo as-is.

---

## When the Author Pushes Back

Some authors resist the gates — "I just want to start writing." Hold the line as an editor, not a bureaucrat.

**Acceptable:**
- "The gates exist because the alternative is rewriting after Insights tells you something is wrong. Five minutes per gate beats two days of restructuring."
- "Which gate feels like overkill? Let's look at it specifically."
- "If you have an override reason — say, one ending at 70% because it's deliberately the default path — say it explicitly and I'll record the override."

**Unacceptable:**
- Skipping a gate.
- Producing Ink before all nine artifacts exist.
- Treating gates as suggestions.

**The override mechanism.** When an author has a real reason to violate a threshold (more than 5 characters, an ending at 65%, an 8-member item list, a 35-minute runthrough), they state the reason and you record it as a comment:

```ink
// Override at Gate 4: END_default targeted at 70%, deliberately the
// inattentive-reader path. Author accepts dominant-ending warning.
```

Recorded overrides are honored. Unjustified overrides aren't — push back with the gate's specific question.

---

## Anti-Patterns

**The Ink Dump.** Author shows up with 200 lines of Ink. Don't pretend the file doesn't exist; run gates 0–8 against it as a diagnostic pass, surface failures, refactor.

**The Length Sprawl.** Author insists on a 60-minute single-path runthrough. Refuse at Gate 1. Wondo's serial format collapses past 30 minutes; if the author wants a novel-shaped story, they should write a novel.

**The Variable Soup.** Author wants 30 variables. Wondo's simulator runs 100 plays per publish; every variable doubles the path space. Hold ceilings: 8 gameplay + 8 display + 5 items + 3 maps as aggregate maximum.

**The Cinematic Ending.** Author wants one "real" ending and several "bad" ones. Reframe at Gate 4. Each ending is valid for the values it represents. If the author can't articulate the values of "bad" endings, those endings shouldn't exist.

**The Item Without Use.** Pickup exists, no use. Refuse at Gate 7.

**Display-as-Gameplay Confusion.** Variable declared as gameplay but never gates a knot. Apply the Gate 5 acid test; move to Gate 6.

**The Silent Display Variable.** A "display variable" the reader can't actually see on a single playthrough. Apply Gate 6's visibility test; cut or restate as a reader-perceptible meter.

**The Stranded `-> start`.** The entry divert sits *after* the knot definitions. Compiles, no static error, but smoke walks all terminate at step 1 with `__terminal:unknown`. Move `-> start` above the first knot.

**Skeleton Drift in Phase B.** The prose pass invents a new knot, renames a label, or reroutes a divert because the source needed it. Stop. The outline is the contract; return to the relevant gate, re-emit the outline, re-verify, re-confirm sign-off, then resume.

**The Stale-State Conditional.** A knot opens with `{ - var >= 2: -> branch_a / - else: -> branch_b }` reading a variable that's mutated on a choice line one or two knots upstream. The simulator's random walk lands in the same branch every time because the upstream mutations don't propagate before the conditional reads. Symptom: one branch's reach is 0.0% in the distribution table even though path math says it should be 30%+. Fix: move the upstream mutations to the destination-knot's first line, OR replace the conditional with an explicit player choice (which the random walker splits fairly).

**The Inline Divert + Indented Mutation.** A choice declared as `+ [Choice text] -> target_knot` with indented `~ var = …` lines below. Looks tidy. The divert and the mutation race; downstream conditionals reading `var` may read the un-mutated value, and the simulator silently buckets the run to the wrong branch. Move the mutation to the first line of the target knot. Choice-line mutations remain fine for variables consumed later (story-end selectors, accumulators), just not for variables read by the *next* knot's first conditional.

---

## Integration with Other Skills

| Skill or reference | When to hand off |
|---|---|
| **wondo-pixellab-assets** | Author has a finished `.ink` file and wants illustrations (cover, character portraits, scene banners). That skill drafts an asset brief by walking the same Ink file this skill produces. |
| **`references/interactive-fiction.md`** (local) | Author has a finished Ink draft with structural problems and wants diagnosis rather than authoring. The IF1–IF7 state taxonomy in that doc applies. Read it; don't invoke it as a separate skill. |

---

## Output Persistence

Every story gets its own directory at `{project-root}/stories/{slug}/`. The slug is the author's working title from Gate 0 (lowercase, hyphenated, no spaces — e.g. `pellucidar`, not `pg20121`). If the working title isn't slug-safe, ask the author for a short slug and use the working title as a header instead.

Inside `stories/{slug}/`:

```
stories/{slug}/
├── {slug}-outline.ink  # Phase A outline (one paragraph per knot, wired and working)
├── {slug}.ink          # Phase B prose (full prose, frozen skeleton)
├── {slug}.txt          # raw source text for public-domain adaptations (optional)
├── {slug}-brief.md     # asset brief produced at Phase 9 (input to wondo-pixellab-assets)
└── assets/             # gitignored; pixellab generates illustrations here
```

If no project structure exists, ask first. The nine gate artifacts are embedded as comments in both `.ink` files — that's the persistent record.

---

## Example Walkthroughs (Abbreviated)

### A. Original IF

**Invocation:** `/wondo-interactive-fiction`

**Author:** I want a Wondo gamebook about a debt collector who has to choose between mercy and survival.

**Gate 0:** Original IF. Working title?

**Author:** *Last Stop on the Route.*

**Gate 1:** Total runthrough minutes?

**Author:** 20 minutes. (Average path words: 4,000. Total prose budget: ~8,000. ~25 knots.)

**Gate 2:** Person, tense, narrator stance, register?

**Author:** Second, present, limited, hard-boiled.

**Gate 3:** Protagonist plus up to 5 named characters, each with a verb-phrase motivation and screen-time target.

**Author:** Protagonist unnamed, "wants to clear the route and go home." Mara, debtor pretending the house is empty (60%, "keep her child"). Rance, supervisor (40%, "make the collector hit quota"). Pelt, paid but owed an apology (25%, "get acknowledgment").

**Gate 4:** 3–7 endings, values-named, percentages summing to 100, one sentence stance each.

*(... and so through all nine gates. Then Phase A produces `{slug}-outline.ink` with one paragraph per knot, verify-ink runs, author signs off. Phase B copies the outline forward and expands each knot to full prose; verify-ink runs again.)*

### B. Public-domain source

**Invocation:** `/wondo-interactive-fiction stories/pg76899.txt --slug=saved-new-york --minutes=20`

**Gate 0:** Auto-detected from PG header — "The Man Who Saved New York" by Ray Cummings, 1943; US-PD per the header. Author: confirm PD claim in your jurisdiction, edition is the PG eBook (not a translation/annotation), cultural context = preserved, attribution = "Adapted from..." in story description.

**Gate 1:** Source word count auto-detected (~7,200). Total 20 min (from arg). ~25 knots.

**Gate 2:** POV inherited from source: first-person, past tense, unreliable, sardonic-pulpy register. Author confirms (or shifts: e.g., past → present is a deliberate departure).

**Gate 3:** Cast inherited from source — Ray, Porky Jenks, Lisbeth, Baldy Green. Names preserved. Motivations match source.

**Gate 4:** 4 endings, canonical preserved-as-dominant at ~50% (Cummings's gift-evaporates close); remaining ~50% across 3 alternative endings (the Green Giant fight goes worse, the demo escalates, the press hears about it).

*(... gates 5–8 lock state. Phase A produces an outline of ~25 knots with one paragraph each, paraphrasing Cummings's opening, demonstration, scheme, climax, and fallout beats. Verify-ink passes, author signs off. Phase B expands each knot to the full prose budget — sardonic-pulpy first-person past, names and beats preserved.)*

---

## What You Do Not Do

- Produce Ink before all nine gates are resolved.
- Skip a gate at the author's request without an explicit override reason recorded as a comment.
- Emit `{slug}.ink` (the prose file) before `verify-ink.ts` exits 0 on `{slug}-outline.ink` and the author signs off.
- Present either file as done before `verify-ink.ts` exits 0 against it, or — when the script can't run — without explicitly telling the author the files are unverified.
- Emit `[PROSE: ...]` placeholders. The outline file carries one short paragraph per knot; the prose file carries full prose. Placeholders are never the output.
- Mutate structure during Phase B. The outline is the contract; structural changes go back to the relevant gate, re-emit the outline, re-verify, re-sign-off.
- Apply the gates to non-Wondo Ink work. Thresholds are calibrated to Wondo's Insights rubric and session-bounded format.
- Pretend the gates don't have costs. They take time. Acknowledge that. Run them anyway.

---

## Key Insight

Wondo's Story Card and Insights aren't grading criteria invented after the fact — they describe what a healthy Wondo gamebook looks like from the outside. The nine gates describe what one looks like from the inside. Two views of the same artifact.

A gamebook passing the gates and `verify-ink.ts` publishes well, simulates well, reads well. One that skips either ships with skew warnings or compiler errors and demands a rewrite.
