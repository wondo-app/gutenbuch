# Emotion → Mechanic Map (Phase 2)

The reference that turns a beat's emotional fingerprint into the mechanics that reinforce it — across **all four layers** of the mechanics surface (`ink-atrament-mechanics.md`): state hooks, flow/choice, reactive text, and Atrament presentation. Phase 2 reads a beat's **emotion** + **trajectory** (named in Phase 1) and looks up the *stack* of reinforcement the feeling is asking for.

The governing rule, applied everywhere: **a mechanic reinforces an emotion the narrative already warrants; it never manufactures one.** If Phase 1 named the emotion honestly, this file makes it land harder. If it didn't, no mechanic rescues the beat — go back.

## The three things this file does

1. **Two axes pick the spine.** *Trajectory* selects the mechanic **shape** (state over time); *emotion* selects **which hook** fills that shape. Read both — *dread rising* and *complicity rising* are both accumulators but want different hooks.
2. **Layers stack the reinforcement.** A feeling reinforced across state + structure + prose + presentation lands hardest. *Urgency* is a `timer` (state) **+** an `# AUTO_CHOICE` timeout (forced choice) **+** a draining `[progress]` bar (presentation). But stacking has a ceiling — see the noise anti-pattern.
3. **Only Layer 1 becomes variables.** The eleven Tier 1 hooks are what Phase 4 declares as `VAR`/`LIST` (and what the constitution's mechanic taxonomy records). Layers 2–4 become the constitution's *presentation cues* — prose guidance, structural notes, `# OBSERVE`/`# TOOLBAR`, pacing, and stdlib hints — not declarations.

---

## Part A — Trajectory → shape, across layers

The trajectory Phase 1 named selects a shape; each shape has a characteristic mechanic in every layer.

| Trajectory | Shape | Layer 1 (state) | Layer 2 (flow) | Layer 3 (prose) | Layer 4 (presentation) |
|---|---|---|---|---|---|
| **rising** | accumulator climbs | `counter`/`trust` `+=` | — | `{x > T: …}` block | `[progress]` filling; `# AUDIOLOOP` building |
| **falling** | resource depletes | `timer`/`currency` `-=` | — | `{x <= 0: …}` | `[progress]` draining; `# AUTO_CHOICE: delay`; `[>>>N]` timed |
| **spiking** | one-shot fires | `flag = true` | once-only choice `*` | `{!once-only}` text | `# IMAGE`, `# AUDIO`, `[banner]` |
| **sustained** | held coloring | read-only `counter`/`npc_state` | sticky hub `+` | `{state: …}` across knots | `# AUDIOLOOP`, `# PAGE_BACKGROUND`, `# continue_maximally: false` |
| **inverting** | flip / re-perceive | `clue`/`flag` re-read | — | `{knew: scene re-reads}` | `# BACKGROUND` change; `[spoiler]` reveal |
| **releasing** | gated discharge | `ending_condition`/threshold | gather convergence `-` | `{x >= T: discharge}` | `# AUDIOLOOP: false` (silence); `[banner]` final |

Start here (trajectory → row), then refine the hook by emotion (Part B), then decide *how many* layers to stack (Part D).

---

## Part B — Emotion → mechanic stack

Per emotion: the **Layer 1 hook** (what becomes a variable), then the reinforcing mechanics in the other layers, then the *one* that matters most. "Lead with" names the single highest-leverage mechanic when you can only afford one.

### Anticipatory

| Emotion | Layer 1 hook | Reinforce with | Lead with |
|---|---|---|---|
| **curiosity** | `clue` (LIST) | L4 `[spoiler]`, `[layers]`/`[area]` clickable image, hypertext `[link]`; L2 sticky exploration hub | `[spoiler]` — the reader *chooses* to uncover |
| **unease** | hidden `counter`/`flag` (no `# OBSERVE`) | L3 sustained `{state: …}` coloring; L4 `# PAGE_BACKGROUND` subtly off, low `# AUDIOLOOP` | hidden state + L3 coloring (the unseen is the point) |
| **dread** | `counter` rising, **shown** | L4 `[progress style=accent]` climbing, `# AUDIOLOOP`, `# continue_maximally: false`; L3 block conditionals | visible `[progress]` the reader watches climb |
| **hope** | `trust`/`counter` rising, shown | L4 `[progress]`, background lightening; L3 lift in prose | visible meter improving |

### Pressure

| Emotion | Layer 1 hook | Reinforce with | Lead with |
|---|---|---|---|
| **urgency** | `timer`, shown | L4 `[progress]` draining + `# AUTO_CHOICE: delay=N` + `[>>>N]` timed continue; L2 once-only choices | `# AUTO_CHOICE: delay` — the clock is real and visible |
| **tension** | opposed `counter`/axis | L4 `[progress]` balanced, `# PROMPT` framing; L3 switch on state | the visible balance |
| **suspense** | `flag` set, consequence deferred | L4 `# continue_maximally: false`, click-to-continue `[>>>]`, `[spoiler]`; L2 withheld choice | click-to-continue pacing — control the reveal rhythm |
| **panic** | `timer` near zero / past threshold | L4 `# AUTO_CHOICE: delay=short` (choice times out), `# SHUFFLE_CHOICES`, `# AUDIO` jolt | the timing-out choice — genuine loss of control |

### Moral / relational

| Emotion | Layer 1 hook | Reinforce with | Lead with |
|---|---|---|---|
| **complicity** | signed `counter` + `choice_memory`, shown | L4 `[progress]` the reader *moves themselves*; L2 once-only (irreversible) choices; L3 `{knot.label: …}` callbacks | once-only choice + visible axis — they did it, and they can see it |
| **trust / betrayal** | `trust` | L3 status-register coloring of dialogue; L2 gated choices; L4 `# OBSERVE`+toolbar | dialogue that *sounds* different by trust level |
| **guilt** | `choice_memory` (`flag` set early) | L3 late `{lied: …}` callback; L4 `# IMAGE`/`[info]` of the past surfacing | the delayed callback — the bill arriving |
| **attachment** | `counter` (bond), often hidden | L4 overlay character screen (`[button=character]`), shared-scene `# IMAGE`; L3 warm coloring | accumulate on *shared* beats (see bond meter, Part C) |

### Resolution

| Emotion | Layer 1 hook | Reinforce with | Lead with |
|---|---|---|---|
| **grief** | read high `bond` at a loss | L4 `# AUDIOLOOP` shift then `false`, `# BACKGROUND` change, `[banner]`; L3 `{bond >= N: …}` | the bond payoff — silence (`# AUDIOLOOP: false`) often hits hardest |
| **triumph** | `ending_condition` after a build | L4 `[banner style=accent]`, music swell, background lift; L2 gather convergence | the earned `[banner]` |
| **relief** | `timer` survived / `counter` discharged | L4 `# AUDIOLOOP: false`, background lighten, slower pacing returns | the music *stopping* |
| **reckoning** | `clue` set count read at climax | L4 `[spoiler]`/`[info]` reveal, `# BACKGROUND` change; L3 re-perception `{knew: …}` | the re-perception flip (see Part C) |

---

## Part C — Composite recipes (Tier 2 patterns), now across layers

Named compositions of Tier 1 hooks + discipline, each now with its presentation layer. The recipe is the *design intent*; the **Tier 1 column is what Phase 4 declares as `VAR`/`LIST`** (and what the constitution's mechanic taxonomy records).

| Recipe | Tier 1 it compiles to | Stacked reinforcement | Serves |
|---|---|---|---|
| **opposition axis** | signed `counter` (+ `ending_condition`) | L4 `[progress]` the reader moves; L2 once-only choices; endings read its *position* | tension, complicity |
| **bond meter** | `counter` | L4 character overlay; L3 warm/cold coloring; increment only on *shared-meaning* beats | attachment → grief |
| **insight set** | `clue` (LIST) | L4 `[info]` evidence boxes, `[spoiler]` reveals; climax reads the *count* | reckoning, curiosity |
| **re-perception scene** | `flag`/`clue` + revisitable knot | L4 `# BACKGROUND` change on the re-read, `[spoiler]`; author *both* readings | inverting (dread, reckoning) |
| **status register** | `trust` | L3 register-selected dialogue; L4 optional toolbar readout | trust/betrayal, tension |
| **character driver** | `npc_state` (stable) | L3 driver-conditioned responses storywide; L4 overlay stats | any relational |
| **reactive block** | reads existing `counter`/`flag`/`trust` | L3 in a *commonly reached* knot; L4 `# PAGE_BACKGROUND`/`# AUDIOLOOP` for mood | sustained moods |
| **interrogation hub** | `clue` (LIST) + sticky choices | L2 sticky hub; L4 `[layers]`/`[area]` clickable scene, `# PROMPT` | curiosity, suspense |
| **ticking clock** | `timer` | L4 `[progress]` draining + `# AUTO_CHOICE: delay` + `[>>>N]`; L2 once-only | urgency → panic |
| **forced hand** | `flag` | L4 `# AUTO_CHOICE` (no real choice) or single fallback `*`; L3 prose acknowledges the non-choice | panic, fatedness |

The two highest-value Wondo payoffs remain **complicity** (opposition axis — only IF makes the reader *responsible*, and a `[progress]` bar they move themselves makes the responsibility visible) and **reckoning** (insight set / re-perception — the riddle click, now with a `# BACKGROUND` shift to mark the world re-seen).

---

## Part D — Pacing & visibility levers (the Layer 4 dials)

These cross-cut every emotion. Choosing them *is* emotional design.

**Visibility (does the reader see the state?):**
- **Show** state (register with `# OBSERVE`, render in a `# TOOLBAR` as a status line or `[progress]` bar) to make a feeling *inexorable* (dread climbing) or to implicate (complicity the reader moves). Visible numbers intensify.
- **Hide** state (no `# OBSERVE`) to produce *unease* — tracked but unseen. Most unease/suspense beats want hidden state.
- **`[progress]` bar vs status number:** a bar is *felt* (filling/draining, embodied); a number is *read* (precise, cognitive). Both live in the toolbar function. Use the bar for visceral meters (timer, dread), the number for resources the reader does arithmetic on (currency).

**Pacing (how fast does the reader move?):**
- **`# continue_maximally: false`** slows the whole story to one line at a time — gravity, dread, suspense. A global mood-setter; use deliberately.
- **Click-to-continue `[>>>]`** isolates a beat so it lands alone before the reader moves on — the single most useful pacing tool for a spike or a gut-punch.
- **Timed `[>>>N]` / `# AUTO_CHOICE: delay`** removes the reader's control of time — inevitability, panic, the moment passing whether they're ready or not.

**The pacing insight:** a story that lets the reader click forward at will *feels* low-stakes; the moment you take away their control of time (auto-advance, timeout), stakes spike. Spend that sparingly — it's the strongest rhythmic lever and it exhausts if overused.

---

## Part E — Anti-patterns (what Phase 2 refuses)

- **The cosmetic mechanic.** A hook whose mutation nothing downstream reads (Berger's sword-vs-knife). Delete-test: if removing it changes no reader-visible prose and no reachable knot, cut it.
- **The mechanic in search of an emotion.** A hook (or a `[progress]` bar, or background music) the author wants because it's *cool*, with no beat warranting the feeling it carries. If no Phase 1 beat asks for it, it doesn't ship. Mechanics follow emotion.
- **Presentation noise (the over-stack).** Stacking all four layers on every beat is exhausting and reads as a slot machine. **Rule: lead with one mechanic per beat; add a second layer only if the emotion is a peak (crisis, climax, the inciting spike).** Quiet beats often want *no* mechanic at all — just prose. A story where every beat buzzes has no dynamic range.
- **Media as load-bearing.** Never put plot-critical information *only* in sound, image, or video — a reader may have them off. Layer 4 deepens; prose carries.
- **Gating knots behind deep state (reach-floor trap).** Prefer gating *prose within reached knots* (reactive blocks, L3) over gating *whole knots* behind accumulated state — a knot behind four clues may fall under Wondo's 5%-reach floor.
- **Variable soup.** `inkVars` freezes at publish and the simulator rewards small vocabularies. A 7-beat arc resolving to 3–5 distinct Tier 1 hooks is healthy; one hook should serve several beats (one opposition-axis counter carries tension, complicity, *and* the ending fan).

**Refuse to advance** if any surviving Tier 1 hook fails the delete-test, if the Tier 1 vocabulary exceeds ~5 without an override reason, if any mechanic can't name the beat-emotion it reinforces, or if every beat is mechanically buzzing (no dynamic range).

---

## Part F — Randomness as an emotional mechanic

Randomness (Ink's `RANDOM`, the stdlib's `chance(x)`, `pick`, `bucket_random`) is the one mechanic that produces a feeling the others can't: **uncertainty** — and its relatives suspense, luck, the dread of the dice, and the sense of a world indifferent to the reader's will. A skill check (`~ roll = RANDOM(1,20)` then `{roll + trust/10 >= 15: …}`) makes the reader *invested in a number*; a `chance(x)` gate makes an outcome feel earned-but-not-owed.

It maps to emotion like this:

| Feeling | Random tool | Shape |
|---|---|---|
| **suspense** (will it work?) | `chance(x)`, `RANDOM` skill check | a roll the reader awaits |
| **luck / hope** | `chance(x)` favorable | an unearned good turn |
| **dread of the dice** | `RANDOM` with bad odds | the reader knows the numbers are against them |
| **world's indifference** | `pick`/`bucket_random` flavor | events that happen *to* the reader, not because of them |

**The hard caution — randomness vs. the simulator.** Wondo's publish-time analytics run ~100 random walks to check reachability and ending distribution. Randomness in the *story* compounds that variance:

- **Texture randomness is free.** Random prose (`{~a|b|c}`, `pick`), a guard's random mood, flavor rolls that don't change reachability — use freely; they only enrich.
- **Structural randomness is expensive.** A roll that decides *which ending* or *which knot* fires can push a knot under the 5%-reach floor or an ending outside the 5–60% band, unpredictably across 100 walks. Prefer letting the reader's *choices* decide structure and reserving randomness for *how a chosen path feels*. If the dice must gate structure, narrow the odds so every branch stays reachable and flag it for the simulator.

Rule of thumb: **randomness colors freely, but structure should be chosen, not rolled.**

---

## How Phase 2 uses this file

For each beat: trajectory → **Part A** (shape across layers) → **Part B/C** (which hook, which stack) → **Part D** (visibility & pacing dials) → **Part F** (does this beat want uncertainty?) → **Part E** (refusals, including the over-stack check). Then collapse to two outputs:

1. **Consolidated Tier 1 declarations** (Layer 1 only) → the constitution's mechanic taxonomy, declared as `VAR`/`LIST` at Phase 4. Small, frozen-up-front, simulator-friendly.
2. **Presentation, pacing & computation cues** (Layers 1.5–4) → the constitution's presentation-cues section telling Phase 5 assembly (and the author) which beats want `[progress]` bars in a toolbar, click-to-continue, `# AUDIOLOOP`, once-only choices, a `chance()` skill check, the pronoun stdlib for reader-identification, and so on — plus any `INCLUDE wondo/…` the design implies.

`ink-atrament-mechanics.md` is the full surface; this file is the emotion-keyed lookup into it.
