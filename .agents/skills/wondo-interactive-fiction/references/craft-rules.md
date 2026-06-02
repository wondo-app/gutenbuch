# Craft rules — narrative tenets for Wondo Ink gamebooks

Editorial principles imported from [adaumann/speckit-preset-game-narrative-writing](https://github.com/adaumann/speckit-preset-game-narrative-writing) and adapted to Wondo's emotion-first authoring loop. `verify-ink.ts` reads the active prose profile and the universal anti-cliché list directly from this file to drive its constitution-alignment phase.

> This copy belongs to the emotion-first `wondo-interactive-fiction` skill: the mechanic hook taxonomy below is the **eleven** Tier 1 hooks (no `knowledge` — folded into `clue`) and reader-visible state uses **`# OBSERVE` + `# TOOLBAR`**. The `wondo-rework` and `wondo-quick-outline` copies still carry the older 12-hook list and the `# DISPLAY`/`# ITEMS`/`# PLACES` directives; reconcile them in a later toolchain pass.

These tenets are scoped to *prose and choice quality*. They sit alongside Wondo's structural rubric (knot reach, ending distribution, length budget, sequential release) — they do not replace it.

---

## Prose profiles

The author picks one profile at Gate 2. The choice locks the prose register and activates the per-profile anti-cliché list below. If unsure, default to `environmental` for adaptations and `dialogue-heavy` for original IF.

### dialogue-heavy
- NPC voices distinct and conversational; dialogue carries story momentum.
- Description density minimal — only essential world-building.
- Sentence rhythm variable per character (clipped for sharp NPCs, longer for thoughtful ones).
- Interiority integrated into dialogue or short internal reactions.
- Scene pacing: dialogue-first, action minimal between beats.

### environmental
- NPC voices balanced with world detail; dialogue shares page space with description.
- Description density medium — locations, objects, and atmosphere are characters.
- Sentence rhythm balanced; dialogue interrupts description, description contextualizes dialogue.
- Interiority: character observations about the world shape voice.
- Scene pacing: alternates dialogue and environmental detail.

### action-forward
- NPC voices functional and clipped; dialogue serves choice points, not character development.
- Description density low — only obstacles and mechanics matter.
- Sentence rhythm short and punchy; long sentences rare except after high-tension moments.
- Interiority minimal; characters react, then act.
- Scene pacing: fast; choices and consequences move quickly.

### atmospheric
- NPC voices sparse, haunting, or cryptic; silence louder than speech.
- Description density high — setting and mood are the primary narrative engine.
- Sentence rhythm long and winding; language mirrors environment.
- Interiority: character perception shapes world description; pathetic fallacy permitted if grounded in POV.
- Scene pacing slow and deliberate; reflection time built in.

### minimalist
- NPC voices clipped, declarative; no ornament; subtext through silence.
- Description density bare minimum; only what serves mechanics or character.
- Sentence rhythm short and direct; no elaborate prose.
- Interiority almost absent; show internal state through action and dialogue.
- Scene pacing fastest possible; every beat functional.

---

## Anti-AI cliché filter

Verify-ink scans all knot prose for these phrases (case-insensitive, word-boundary). Each match reports knot + line + matched phrase. Default behavior is warning; `--strict-craft` fails the build.

### Universal — never acceptable in any profile
- "a journey of self-discovery"
- "more than they bargained for"
- "a world turned upside down"
- "everything they knew was a lie"
- "nothing would ever be the same"
- "in a world where"
- "against all odds"
- "the fate of … rested on … shoulders"
- "suddenly"
- "you can't help but feel"
- "as if on cue"
- "little did they know"

### dialogue-heavy
- "greetings, traveler"
- "as you know"
- "you have no choice"
- "welcome to"
- "the prophecy foretold"
- "a hero arrives"

### environmental
- "a sense of foreboding"
- "the air grew thick"
- "something didn't feel right"
- "the walls seemed to whisper"
- "time seemed to stand still"

### action-forward
- "heart pounding"
- "adrenaline surged"
- "split-second decision"
- "no time to waste"
- "fight or flight instinct"

### atmospheric
- "an oppressive silence"
- "the darkness seemed alive"
- "she could feel the weight of"
- "the place had a way of"
- "wrapped in mystery"

### minimalist
- "it was what it was"
- "there was no turning back"
- "everything changed in that moment"
- "she knew what she had to do"
- "despite everything"

---

## Choice integrity

A Wondo choice node is the unit of player agency. These rules apply to every non-ending knot.

### Three-path minimum (warning at 2)
Every choice node *should* offer 3 distinct paths. Two-option nodes are tolerated but flagged for review — binary choices collapse the simulator's path variability and almost always reduce to "the obvious one + the one the author put in for symmetry." A 2-option node is acceptable when the choice is intentionally a fork between two equally weighty values; not when it's structural laziness.

### Visible consequence within 1–2 knots
When a choice mutates a gameplay or display variable, the next 1–2 knots reached on that branch must reference the mutation either in prose or via a `{var: …}` conditional. Example:

```ink
=== porch ===
+ [Knock now.] -> threshold
    ~ confronted = true

=== threshold ===
{confronted: The door opens before your hand touches it. | The door does not open.}
```

A choice that mutates a variable nothing downstream reads is cosmetic, and the simulator will treat it as a fake fork.

### Choice labels indicate tone or consequence
Choice text must signal what the player is *deciding*, not just what they're doing. "Lie to her" beats "Talk to her." "Leave without explaining" beats "Leave." If two choices' labels could be swapped without changing the player's mental model, rewrite.

### Forced-branch detection
If two or more choices in a node both lead to the same `END_*` AND set no different variables on the way, the choice is illusory. Verify-ink walks each branch to detect this. Resolve by giving each branch a distinct mutation, a distinct ending, or a distinct mid-game state divergence.

---

## Scene integrity

Every non-ending knot's prose paragraph must accomplish at least **two** of:

- **Agency** — the player's state has changed (variable mutated, item picked up, location entered, knowledge gained).
- **Character** — an NPC or the protagonist reveals a new facet, contradiction, or relationship dynamic.
- **World** — a sensory detail, environmental rule, or piece of lore is established or reinforced.

A knot that delivers only one is a candidate for cutting or merging into a neighbor. A knot that delivers none is an interstitial page-flip — refuse to ship it.

### Off-balance endings (knot-level)
A non-ending knot's prose should not end on resolution or satisfaction. End on:

- An unanswered question.
- A new complication.
- Unresolved tension.
- A hook to the next beat.

This is the *knot* rule — distinct from Wondo's `END_*` ending knots, which can and often should land their final note.

### Grounding detail rule
Every named location, surfaced at least once, must include one specific sensory detail (a smell, a sound, a temperature, the texture of a surface, a flicker of light). "The kitchen smelled like old paper and dust" beats "The kitchen was old and dusty." Atmosphere without specificity reads as AI haze.

---

## NPC voice

### Voice homogeneity warning
If a scene's dialogue could plausibly be reassigned to a different character without the name tags, rewrite until it cannot. The author should be able to point at a line and say "only Lin would say this." Each named NPC at Gate 3 records:

- Vocab register (formal / casual / slang / period / technical).
- How speech fragments under stress (do they ramble? clip? fall silent?).
- Deflection strategy (how they avoid the difficult topic).
- One speech tic or recurring phrase, if any.
- At least one concrete, non-functional particular (see below).

### Character via particulars
Every named character — protagonist included — gets **≥1 concrete, non-functional particular**: a specific physical or behavioral detail that does no plot work. A chipped front tooth, folding receipts into thirds, a son's name dropped twice, a coat too big for them. A character defined only by their plot function ("the witness," "the boss") reads as a *role*, not a person, and the reader cannot form attachment to a role — which starves the attachment and complicity loops the rest of the skill is trying to build.

The particular is also a ready **reactive-text** hook (`references/ink-atrament-mechanics.md` Layer 3): surface it through environmental detail or an `[info]` tag that fires whenever the character is on screen, so the world keeps quietly reminding the reader who this is. This is the *environmental-particulars* technique — character established by the specific objects and habits around them, not by description of their inner state.

### Deflection-first dialogue
NPCs do not answer directly first. They deflect, misinterpret, dodge, or use silence. The honest answer arrives last, not first. This is craft — not realism — and it preserves choice meaningfulness, because if NPCs always say what they mean, the player has no inference to make.

### Physical presence
Every NPC in a dialogue scene gets at least one physical action per beat. Not tagged with emotion, just described. Mundane actions carry more weight than deliberate gestures: shifting a weight, not looking up, refilling a cup, going completely still, a long breath.

### Subtext over exposition
Dialogue must not explain world mechanics or backstory directly. Show mechanics through choices and consequences. Weave lore into NPC speech naturally or leave it for scene description.

| Exposition trap | Subtext |
|---|---|
| "As you know, the Veil shattered in the Cataclysm 200 years ago…" | "They say the old road leads to places the Veil doesn't protect anymore." |
| "You need this herb to cure the curse." | "My grandmother swore by this herb. Wouldn't take much to know if she was right." |

---

## Sensory truth

Prioritize sensory truth over lofty metaphors. Avoid statistics and abstract explanations unless they directly serve NPC voice or player understanding.

| Less believable | More believable |
|---|---|
| "The silence was a heavy blanket of forgotten dreams." | "The room smelled like old paper and dust. Even the air scrubber had given up." |
| "It was a vast cosmic horror beyond comprehension." | "Looking at it made her eyes water. She couldn't hold her focus on any single part." |

---

## Subplot tracking

A subplot is a secondary narrative thread (a relationship arc, a side mystery, a recurring object). Wondo gamebooks should not have more than 3 active subplots — the simulator's path-space and the reader's working memory both collapse beyond that.

Each subplot in the constitution registers:

- **id** — short snake_case identifier.
- **start** — the knot where the thread first surfaces.
- **develop** — 1–3 knots that advance it.
- **resolve** — the knot where the thread closes (can be an `END_*` or a mid-game knot).

Verify-ink walks each subplot's start → develop → resolve path and warns if no simulated walk completes the chain. Threads that never resolve are dangling — readers feel the gap even when they can't name it.

---

## Mechanic hook taxonomy (Phase 2 → Phase 4)

Each state variable carries a hook-type tag — chosen in Phase 2 (Emotion → Mechanic) when the mechanic map selects which hook reinforces a beat's warranted emotion, and declared as `VAR`/`LIST` in Phase 4 (Endings & State Realization). The vocabulary is the **eleven Tier 1 hooks**; tags are advisory at verify-time but become the constitution's record of *why* the variable exists and *which beat-emotion* it serves.

| Tag | Meaning | Typical Ink shape |
|---|---|---|
| `flag` | Boolean state (something happened or didn't) | `VAR informed = false` |
| `counter` | Integer incremented or decremented | `VAR resolve = 0` |
| `visited` | Tracks first-visit-vs-revisit to a knot | `VAR seen_attic = false` |
| `inventory` | Item possession (also realized at Phase 4 items) | `VAR has_letter = false` |
| `timer` | Countdown or turn-based pressure | `VAR turns_left = 5` |
| `trust` | Per-NPC relationship score | `VAR trust_lin = 0` |
| `currency` | Spendable resource | `VAR coins = 3` |
| `npc_state` | Categorical NPC state (e.g. mood) | `VAR lin_mood = "guarded"` |
| `ending_condition` | Combined state that selects an ending | `VAR victory_path = false` |
| `clue` | A discovered fact or evidence token the protagonist carries | `VAR found_polaroid = false` |
| `choice_memory` | Records a past choice for later callback | `VAR lied_to_lin = false` |

**There is no `knowledge` hook.** Information the player has learned is modeled as `clue` — a `clue` is any discovered fact the protagonist carries, whether evidence in a mystery or a truth in a drama. (Quick Outline v2.1.0 dropped the old 12th `knowledge` hook as redundant; one term avoids the soup.)

These eleven are **Layer 1** of a four-layer mechanics surface. The full surface — flow/choice mechanics (Layer 2), reactive text (Layer 3), and Atrament runtime/presentation (Layer 4: meters, pacing, media), plus the Wondo stdlib and randomness discipline — is documented in **`references/ink-atrament-mechanics.md`**, and the emotion-keyed lookup that stacks the layers per feeling is **`references/emotion-mechanic-map.md`**. Phase 2 reads those; this taxonomy is just the Layer 1 vocabulary that becomes variables.

Display variables (the visible subset realized in Phase 4) are not separately tagged — they are ordinary hooks made *visible* via the directive pair below.

### Reader-visible state — `# OBSERVE` + `# TOOLBAR`

Any hook can be visible or hidden; visibility is an emotional dial (show state to make a feeling *inexorable* or to implicate the reader; hide it to produce *unease*). Wondo surfaces state through Atrament's two load-bearing tags:

- **`# OBSERVE: var`** — registers the variable as reactive UI state (prerequisite for rendering it live).
- **`# TOOLBAR: fn`** — an author-defined persistent surface; the function emits a status line, a `[progress]` bar, or a `[button]` that opens an overlay for inventory / places / stats.

A declaration with no `# OBSERVE` stays hidden — the runtime tracks the state but does not render it. Example:

```ink
# OBSERVE: resolve
# OBSERVE: locations
# TOOLBAR: hud

VAR has_letter = false  // inventory      (shown via the toolbar overlay button)
VAR resolve    = 0      // counter         — visible meter
VAR lied_to_lin = false // choice_memory   — hidden
LIST locations = library, attic, garden  // visited — places overlay

=== function hud() ===
[progress value={resolve} min=0 max=10 style=accent]Resolve[/progress]
[button=inventory]Inventory[/button]
```

> **Deprecation note.** The old fixed directives **`# DISPLAY`, `# PLACES`, `# ITEMS` are deprecated.** They are replaced by `# OBSERVE` + a `# TOOLBAR` render — the author decides what the toolbar shows, so there are no longer separate fixed "items" vs "places" panels. `verify-ink.ts` emits a non-gating warning when it sees the old directives (see `references/verify-ink.md`). Migrate `# DISPLAY` → `# OBSERVE` + a status line / `[progress]` bar; `# ITEMS`/`# PLACES` → `# OBSERVE` + a toolbar overlay button.

The display contract still applies to anything surfaced: the value must be reader-perceptible and meaningfully nudge choices.

---

## Accessibility (constitution fields)

The constitution records:

- `target_audience` — `all-ages | young-adult | new-adult | adult`.
- `reading_level_target` — Flesch-Kincaid grade level (estimate). Verify-ink computes the actual FK grade across all knot prose and warns if it diverges by ≥2 grades.
- `content_warnings` — list of advisories surfaced to the reader (e.g. `["violence:moderate", "loss-of-loved-one"]`).

These are not editorial scolds — they're publish-time metadata Wondo can show on the Story Card and audience filters.

---

## When the author pushes back

These rules are warnings by default. Verify-ink reports them; the author chooses whether to act. `--strict-craft` escalates each warning to a build failure for authors who want a clean publish.

The point of the rules isn't compliance. It's that authors who violate them on purpose can articulate why, and authors who violate them by accident can find out before publish.
