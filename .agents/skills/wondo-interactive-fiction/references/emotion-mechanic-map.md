# Emotion → Mechanic Map (Phase 2)

The reference that turns a beat's emotional fingerprint into the mechanics that reinforce it — across **all four layers** of the mechanics surface (`ink-atrament-mechanics.md`): state hooks, flow/choice, reactive text, and Atrament presentation. Phase 2 reads a beat's **emotion** + **trajectory** (named in Phase 1) and looks up the *stack* of reinforcement the feeling is asking for.

The governing rule, applied everywhere: **a mechanic reinforces an emotion the narrative already warrants; it never manufactures one.** If Phase 1 named the emotion honestly, this file makes it land harder. If it didn't, no mechanic rescues the beat — go back.

## The three things this file does

1. **Two axes pick the spine.** *Trajectory* selects the mechanic **shape** (state over time); *emotion* selects **which hook** fills that shape. Read both — *dread rising* and *complicity rising* are both accumulators but want different hooks.
2. **Layers stack the reinforcement.** A feeling reinforced across state + structure + prose + presentation lands hardest. *Urgency* is a `timer` (state) **+** an `# AUTO_CHOICE` timeout (forced choice) **+** a draining `[progress]` bar (presentation). But stacking has a ceiling — see the noise anti-pattern.
3. **Only Layer 1 becomes variables.** The eleven Tier 1 hooks are what Phase 4 declares as `VAR`/`LIST` (and what the constitution's mechanic taxonomy records). Layers 2–4 become the constitution's *presentation cues* — prose guidance, structural notes, `# OBSERVE`/`# TOOLBAR`, pacing, and stdlib hints — not declarations.

---

## Part 0 — The loop is the unit of interaction

Before trajectory or hook, decide the **loop**. A branch is traversed once and outputs which ending you reach; a hook only does emotional work inside a loop — *act → mutate a hook → the world re-renders → the reader feels the change → act again*. The emotion is in the feedback step. The canonical closed-loop scaffold (sticky action → hook mutation → conditional-text feedback → divert-back → threshold exit) lives in **`ink-atrament-mechanics.md § Layer 2.5`**; every recipe in Part C below is a named instance of it. The Core-Loop Declaration gate (`SKILL.md`) requires at least one before structure is drawn — a story with no loop is a branch-tree, and its hooks will be inert no matter how many are declared.

### Loop polarity — which way does the loop point? *(Serpa Ch9)*

A loop's **polarity** is an emotional lever the trajectory axis can't name: does the loop *accelerate* or *resist*?

- **Reinforcing (positive)** — the loop feeds its own growth: the more you have, the faster you get more. Reads as **empowerment, momentum, the snowball, the slide, runaway dread.** (`counter` that makes the next gain cheaper.)
- **Balancing (negative)** — the loop self-corrects: each success makes the next step costlier. Reads as **struggle, tension held taut, the grind, hope-against-odds, the climb.** (`currency`/`timer` that bites harder as it depletes; a gate that raises its threshold.)

**The same hook flips feeling by polarity.** A rising complicity `counter` in a *reinforcing* loop accelerates — each dark choice makes the next easier (the slide). The *same* counter in a *balancing* loop resists — each step costs more (the climb). Same variable, opposite feeling, decided entirely by the loop's polarity. Which feelings want which:

| Want this feeling | Reach for | Why |
|---|---|---|
| empowerment, momentum, snowballing dread, the slide | **reinforcing** | the loop's own output lowers the cost of the next pass |
| struggle, the grind, hope-against-odds, the climb | **balancing** | each pass costs more; progress is fought for |

Polarity is a required field in the Core-Loop Declaration and is carried by every Part C recipe. `verify-ink.ts` runs an advisory **polarity-mismatch** check (does the feedback prose trend opposite to the declared needle?).

### Dynamic range — pacing is a curve, and loops stack to make it *(Sellers wave-stacking + Yerkes-Dodson)*

The layer budget (§ Part E, the over-stack refusal) is not just a Wondo-simulator constraint — it is the craft principle of **dynamic range**, and it has two halves:

- **The arousal curve (Yerkes-Dodson).** Engagement rises with arousal *up to a point*, then collapses into anxiety. A reader stacked with a meter + music + a timed choice on *every* beat is pushed down the right side of the curve into overwhelm, not deeper into the story. Quiet beats are not filler — they are where a newly-learned mechanic *solidifies* (the challenge/break rhythm). Buzz refused = keeping the reader on the top of the curve, not shoving them off it.
- **Stacked wavelengths (the structural half).** Core loops nest at different periods: a fast **inner loop** (each choice) rides inside a slow **outer loop** (the chapter, the relationship, the whole story), like small waves on long ocean rollers. Tension and release are the *interference pattern* of loops running at different speeds — not decoration sprinkled on a tree. This is dynamic range at the interaction level; it is why the Core-Loop Declaration tags each loop **inner** or **outer** and a healthy story stacks at least one of each.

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

**Clue delivery — surprise vs. known reward** *(Serpa §3.4, the GAR loop).* A `clue` is a *reward* the reader's action earns, and the kind of reward changes the feeling: prefer **surprise** delivery for clues that fuel reckoning — the reader doesn't know what, or whether, they'll find — because an unknown reward drives *curiosity and exploration*. Reserve **known** rewards (a visible meter, a `# OBSERVE`-ed count) for beats where you want the reader to *plan* (resource/scarcity feelings). This is the loop behind the interrogation hub (Part C): query → maybe find a clue → the hub re-renders with it known → curiosity renews → query again. Don't over-specify a reward you want to stay mysterious.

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

## Part C — Composite recipes, now as loops

Each recipe is a **named loop** the author drops in — not a variable they hope pays off. Every one is an instance of the core loop scaffold (`ink-atrament-mechanics.md § Layer 2.5`): a repeated reader **action** that **mutates** a hook, **feedback** that re-renders the world, a **loop-back**, and a threshold **exit**. The recipe is the design intent; the **Tier 1 hook is what Phase 4 declares as `VAR`/`LIST`**.

Read the loop table first (it is what the Core-Loop Declaration gate wants), then the scaffold for the shape you're building.

| Recipe | Reader action (the loop) | Hook | Feedback (world answers) | Polarity | Exit |
|---|---|---|---|---|---|
| **bond meter** | return to a shared scene | `counter` | dialogue/warmth shifts | reinforcing | threshold → payoff beat |
| **interrogation hub** | ask a question | `clue` (LIST) | new questions unlock; old ones grey out | reinforcing (Loop-and-Grow) | enough clues → accusation |
| **opposition axis** | make a weighted choice | signed `counter` | `[progress]` moves; the world tilts | author's choice (slide vs. struggle) | axis extreme → ending fan |
| **ticking clock** | spend a turn | `timer` | `[progress]` drains; options close | balancing (pressure) | timer 0 → crisis |
| **status register** | interact with an NPC | `trust` | the register of replies changes | either | trust band → branch |
| **resource strain** | spend to act | `currency` | scarcity bites; choices gate shut | balancing | depleted → hard beat |
| **insight set** | uncover a fact | `clue` (LIST) | a `[spoiler]`/`[info]` opens; the count climbs | reinforcing | count ≥ N → re-perception |
| **re-perception scene** | revisit a knot after a flag flips | `flag`/`clue` | same scene re-reads with new meaning | — (a one-pass inversion, not a meter) | the flip itself |

> **Reinforcing vs. balancing** is defined in Part 0. Pick it deliberately: it is the difference between *the slide* and *the climb* on the same hook.

### The cleanest expression — stitch-based Spoke-and-Hub (Loop-and-Grow)

The interrogation hub is the canonical loop because its parts map exactly onto Ink stitches. The hub knot's **stitches are the spokes**; each spoke mutates the `clue` LIST and diverts back to a selector; the gather is the exit:

```ink
=== interrogation ===
# OBSERVE: case
# TOOLBAR: hud
= menu
{ LIST_COUNT(case) >= 3: -> accuse }       // EXIT: enough pieced together
She waits. { case ? lie: You've caught her in one lie already. }   // FEEDBACK at the hub
+ [Her alibi.]        -> alibi              // ACTION (sticky spoke)
+ [The missing hour.] -> the_hour
= alibi
~ case += lie                              // MUTATE the clue set
"I was home all night." A half-beat too fast.   // FEEDBACK on the spoke
-> menu                                     // LOOP back — a new spoke may now be reachable
= the_hour
~ case += gap
The clock on the mantel is twenty minutes slow. Deliberately?
-> menu
= accuse
```

This is **Loop-and-Grow**: each pass unlocks possibilities as `case` grows. Strip the `clue` LIST and it degenerates into a plain hub with unchanging prose — the hook is what gives the loop something to remember. The bond meter, opposition axis, and ticking clock are the same scaffold with `counter`/`timer` in place of the `clue` LIST.

### Complicity & the moral-disengagement turn *(Serpa §13.1–13.2)* — the opposition-axis & re-perception loops

The opposition axis is Wondo's single best payoff because only IF makes the reader *responsible*. The psychology underneath it: readers accept fictional immorality through **moral disengagement** — they reconstrue the act, discount their agency, devalue the victim. The craft move is to *use* this, then break it:

1. **Let the reader disengage to act.** Make the dark choices *frictionless* — the axis reads as a game to optimize, a `[progress]` bar to push. A reinforcing polarity here is the engine: each dark choice makes the next cheaper (the slide). The reader slides because it's easy.
2. **Break the framing at the inversion.** At the reckoning beat, strip the game framing so the *accumulated* choices re-read as real — the bar they were happily moving is now a ledger of what they did. This is the re-perception loop: the same `counter`/`choice_memory` the reader built, read back with a `# BACKGROUND` shift to mark the world re-seen. The reckoning is a deliberate **re-engagement**.

Flip the polarity and the same axis becomes *the climb*: each step costs more, complicity is fought against rather than slid into. Choose the polarity to choose the feeling.

**Morality axes as a Phase-1 engine generator.** When Phase 1 needs a unity-of-opposites engine, a morality axis can be the source: a **Light↔Dark** internal axis, a **Red↔Green** factional opposition (two incompatible goods). These give the opposition-axis loop its signed `counter`. Keep the break *reflective, not gratuitous* (Serpa §13.3 on violence) — the inversion exists to make the reader feel the weight, not to spectacle it.

The two highest-value Wondo payoffs remain **complicity** (the opposition-axis loop above) and **reckoning** (the insight-set / re-perception loop — the riddle click, marked with a `# BACKGROUND` shift).

### Teach the loop before it's load-bearing — the Forced-Obvious first pass *(Serpa §3.3)*

A loop's exit reads the hook at a decisive beat. The reader must have *felt that hook move, harmlessly, earlier* — or the mechanic lands at the crisis as a confusing UI element instead of a gut-punch. The rule: **no hook may first appear at the beat where it's decisive.** Each load-bearing hook gets a teach-beat sequence before its payoff:

1. **Forced Obvious** — the reader moves the hook once, can't fail, low stakes. *This is the loop's first iteration.* (The morphine-dose choice that nudges the mercy/justice axis once, harmlessly.)
2. **Experimentation** — a safe pass where the hook *colors* a scene (the axis tints a confession beat).
3. **Assessment** — the decisive beat where the hook's exit threshold fires (the crisis the axis decides).

The teach beat and the loop's first pass are the *same thing*: the first turn through the scaffold (`ink-atrament-mechanics.md § Layer 2.5`) is where the reader learns the loop exists. Place it well before the exit. `SKILL.md`'s mechanic-mapping phase carries this as a check.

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
- **Presentation noise (the over-stack).** Stacking all four layers on every beat is exhausting and reads as a slot machine. **Rule: lead with one mechanic per beat; add a second layer only if the emotion is a peak (crisis, climax, the inciting spike).** Quiet beats often want *no* mechanic at all — just prose. This is the **dynamic range** principle (Part 0): over-stacking pushes the reader down the right side of the arousal curve into overwhelm; quiet beats are where a mechanic solidifies.
- **The branch-tree (no loop).** Choices fan out to endings and the hooks are declared but never the engine of a repeated action. Symptom: the design driver collapses onto ending distribution because that's the only thing the tree's shape controls. Fix: declare at least one core loop (Part 0; the Core-Loop Declaration gate) and build it on the Layer 2.5 scaffold. `verify-ink.ts` warns on a branch-only story.
- **The inert hook.** A hook mutated but never read back on a later pass (or read but never mutated) — a hook outside a closed loop is dead weight, no matter how emotionally promising. Put it inside a loop or cut it. (Distinct from the cosmetic mechanic above: an inert hook may *change reachability* yet still never close a feedback loop.)
- **The polarity contradiction.** A loop whose feedback prose trends opposite to its declared needle — a "dread rising" (reinforcing) loop whose text relaxes each pass, or a "the climb" (balancing) loop whose prose gets easier. The feedback must move the way the polarity says.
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

First, **Part 0** — what is the reader doing repeatedly, which hook does it move, and which way does the loop point (polarity)? Declare at least one loop (the gate requires it) before touching trajectory. Then, for each beat: trajectory → **Part A** (shape across layers) → **Part B/C** (which hook, which loop/stack) → **Part D** (visibility & pacing dials) → **Part F** (does this beat want uncertainty?) → **Part E** (refusals, including the over-stack and dead-loop checks). Then collapse to two outputs:

1. **Consolidated Tier 1 declarations** (Layer 1 only) → the constitution's mechanic taxonomy, declared as `VAR`/`LIST` at Phase 4. Small, frozen-up-front, simulator-friendly.
2. **Presentation, pacing & computation cues** (Layers 1.5–4) → the constitution's presentation-cues section telling Phase 5 assembly (and the author) which beats want `[progress]` bars in a toolbar, click-to-continue, `# AUDIOLOOP`, once-only choices, a `chance()` skill check, the pronoun stdlib for reader-identification, and so on — plus any `INCLUDE wondo/…` the design implies.

`ink-atrament-mechanics.md` is the full surface; this file is the emotion-keyed lookup into it.
