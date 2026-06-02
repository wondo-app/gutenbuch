# The Mechanics Surface: Ink + Atrament

An exhaustive map of the game mechanics reachable to a Wondo story, organized by *where the mechanic lives* and *whether Wondo can actually use it today*. Phase 2 draws its vocabulary from here. The point of this file is to stop the skill from reaching only for the eleven inherited hooks when the substrate offers far more — and to stop it from reaching for things Wondo can't render.

## How to read this file

A "mechanic" is anything that makes the reader's experience vary with state, structure, prose, or presentation. They live in four layers, stacked from most portable to most platform-specific:

1. **State hooks** — what a variable *means* (the eleven, plus composites). Maps to **emotion**.
2. **Flow & choice mechanics** — how the reader *moves and chooses*. Maps to **agency & pacing**.
3. **Reactive-text mechanics** — how the *prose* varies with state. The cheapest emotional reinforcement.
4. **Runtime/presentation mechanics** — what the *engine* does with tags (meters, overlays, media, pacing UI). Maps to **sensory & rhythmic** reinforcement.

Every mechanic carries an **availability tier**:

- **`[Ink]`** — pure Ink language. Compiles and runs anywhere inkjs runs, so **always available to Wondo** (Wondo compiles Ink via inkjs). Zero platform risk. Includes Ink's built-in functions (`RANDOM`, `FLOOR`, etc.) and the Wondo stdlib (`INCLUDE wondo/…`).
- **`[Atrament]`** — requires Atrament's runtime/UI tag layer. The working assumption (set by the platform owner) is that **Wondo exposes the full Atrament tag surface**, so these are usable. Real syntax is given in Layer 4. The two load-bearing presentation tags are `# OBSERVE` (make a variable reactive/visible) and `# TOOLBAR` (an author-defined persistent UI surface).
- **`[Wondo]`** — confirmed in Wondo today: the eleven Tier 1 hooks and native `VAR` handling, surfaced through Atrament's `# OBSERVE` + `# TOOLBAR`.

> **Deprecation note.** Wondo's old fixed display directives — `# DISPLAY`, `# ITEMS`, `# PLACES` — are **deprecated**. They are replaced by Atrament's simpler, more open-ended pair: **`# OBSERVE: var`** (registers the variable as reactive UI state) and **`# TOOLBAR: fn`** (a function whose output renders persistently — a status line, a `[progress]` bar, or a `[button]` that opens an overlay for inventory/places/stats). Anywhere this skill would once have written `# DISPLAY`/`# ITEMS`/`# PLACES`, it now uses `# OBSERVE` + a `# TOOLBAR` render. The author decides what the toolbar shows, so there are no longer separate "items" vs "places" panels — just whatever the toolbar function emits.

When Phase 2 picks a mechanic, prefer `[Ink]`. Reach for `[Atrament]` presentation freely under the full-surface assumption, but keep it *reinforcement*, never load-bearing.

---

## Layer 1 — State hooks (variable as story-role)

A hook is a story-role tag on a piece of state. It answers *why this variable exists*, independent of its Ink type. This is the layer Phase 2 maps emotion to most directly.

### 1a. The eleven canonical hooks `[Wondo]`

These are what the Quick Outline pipeline emits and Wondo renders. All are `[Ink]` at the language level and `[Wondo]` at the platform level.

| Hook | Tracks | Ink type | Canonical shape |
|---|---|---|---|
| `flag` | did X happen | `bool` | `VAR alarm = false` → `{alarm: …}` |
| `counter` | pressure / score / accumulation | `int` | `VAR heat = 0` → `~ heat += 1` → `{heat > 50: …}` |
| `visited` | been to a place/scene | `LIST` (set) **or** read-count | `LIST seen = a, b` → `~ seen += a`; *or natively* `{room_knot: …}` |
| `inventory` | items carried | `bool` per item **or** `LIST` | `VAR has_key = false`; or `LIST kit = (rope), lamp` |
| `timer` | countdown / time pressure | `int` (down) | `VAR secs = 60` → `~ secs -= 10` → `{secs <= 0: …}` |
| `trust` | NPC relationship (0–100) | `int` | `VAR trust = 50` → `{trust < 30: …}` |
| `currency` | spendable resource | `int` | `VAR coin = 5` → `{coin >= 2} * [Bribe]` |
| `npc_state` | NPC mood / named status | `string` **or** `LIST` (enum) | `LIST mood = (calm), angry` → `{mood: -angry: …}` |
| `ending_condition` | gates which ending unlocks | `bool`/`int` | `{vault_secured} * [End] -> end_clean` |
| `choice_memory` | remembers a specific decision | `bool` **or** labelled choice | `VAR lied = false`; or natively `{knot.label: …}` |
| `clue` | discovered mystery info | `bool` **or** `LIST` (set) | `LIST case = ring, lie` → `~ case += ring` |

To make any of these **reader-visible**, register it with `# OBSERVE: var` and render it in a `# TOOLBAR` function (a status line, a `[progress]` bar, or a `[button]` to an overlay). There is no longer a fixed "items" or "places" panel — the toolbar shows whatever its function emits.

**Two hooks have a *native* Ink form better than a variable:**
- `visited` — referencing a knot name returns its **visit count**: `{cellar_knot == 0: …}` means "never been." No bool needed. The `LIST` form exists only to make visited-ness easy to *render* in a toolbar (e.g. a list of places seen).
- `choice_memory` — a labelled choice `* (took_it) …` is referenceable forever as `{knot.took_it: …}`. No string variable, no CONST map.

Prefer the native form unless the value must be displayed or combined arithmetically.

### 1b. The retired hook: `knowledge` → folded into `clue`

Older Wondo skills (`wondo-interactive-fiction`, `wondo-rework`) carried a 13th-ish hook, `knowledge` ("information the player has learned"). Quick Outline v2.1.0 dropped it as redundant with `clue`. **Canonical decision for this skill: there is no `knowledge` hook. Model learned information as `clue`.** A `clue` is any discovered fact the protagonist carries, whether evidence in a mystery or a truth in a drama. Keeping one term avoids the soup.

### 1c. Composite recipes (Tier 2 patterns) `[Ink]`

These are **not new hooks** — they are named compositions of Tier 1 hooks plus authoring discipline, drawn from the mechanics research. They exist because some emotions are best served by a *pattern*, and naming the pattern lets the author think clearly. Each compiles down to Tier 1 declarations for the pipeline.

| Recipe | Composes | Discipline | Serves |
|---|---|---|---|
| **opposition axis** | signed `counter` + `ending_condition` | one counter is the central conflict; endings read its *position* | tension, complicity |
| **bond meter** | `counter` (+ optional `trust`) | increment only on *shared-meaning* beats, never on utility | attachment → grief |
| **insight set** | `clue` as a `LIST` | climax reads the *count*; comprehension colors the ending | reckoning, curiosity |
| **re-perception scene** | `flag`/`clue` + a revisitable knot | author both readings of the same scene; flag flips meaning | inverting (dread, reckoning) |
| **status register** | `trust` | trust changes how a line *sounds*, not just whether a gate opens | trust/betrayal, tension |
| **character driver** | `npc_state` (stable) | one interior trait conditions many responses storywide | any relational |
| **reactive block** | reads existing `counter`/`flag`/`trust` | prose colored by state in a *commonly reached* knot | sustained moods |
| **interrogation hub** | `clue` `LIST` + sticky choices | a hub the reader queries; clues gate deeper questions | curiosity, suspense |
| **recency reaction** | `TURNS_SINCE(-> knot)` | a hub reacts to *what just happened*, no flag needed | freshness at convergence |
| **depth toggle** | `flag` set at start | one global flag scales how much optional content surfaces | reader-appetite control |
| **opposition fan** | `counter` thresholds → multiple `end_*` | one axis yields the small spread of values-named endings | the climax ending-fan |

---

## Layer 1.5 — Computation & randomness (Ink built-ins + Wondo stdlib) `[Ink]`

Functions that *operate on* state rather than store it. They don't add hooks — they give the existing hooks richer behavior, and they open one genuinely new emotional register: **uncertainty**. All `[Ink]` (zero platform risk), but randomness has a sharp interaction with Wondo's analytics — see the caution.

### Ink built-in functions (always available, no include)

- `RANDOM(min, max)` — inclusive random integer. **The dice roll.** `~ roll = RANDOM(1, 20)` is a d20; `{roll + trust/10 >= 15: success}` is a skill check.
- `FLOOR(x)`, `INT(x)`, `FLOAT(x)`, `POW(x, e)` — math.
- `TURNS()`, `TURNS_SINCE(-> knot)`, `CHOICE_COUNT()` — flow introspection (recency, turn count, branching width).
- `LIST_COUNT(l)`, `LIST_MIN(l)`, `LIST_MAX(l)`, `LIST_RANGE(...)`, `LIST_ALL(l)` — set arithmetic over `LIST` hooks (clue counts, etc.).
- knot read-counts — `knot_name` returns visit count (the native `visited` form).
- `SEED_RANDOM(x)` — pin the RNG (useful for deterministic testing; rarely a story choice).

### Wondo stdlib (`INCLUDE wondo/<name>.ink` at the top of the source)

Wondo ships a small standard library (ported from inkutils), inlined at compile time. Only `wondo/` references resolve — no relative paths, absolute paths, or URLs. Four files:

- **`wondo/standard.ink`** — math & stat helpers: `min(a,b)`, `max(a,b)`, `abs(a)`, `round(x)`; `swap(ref a, ref b)`; `alter(ref x, d)` / `alter_mult` / `alter_div` (mutate in place); **`raise(ref x, p)` / `lower(ref x, p)`** (move a 0–100 stat up/down by a percentage, clamped — ideal for `trust`/`counter` hooks); **`chance(x)`** (true `x`% of the time — the cleanest probability gate); `random_without(from, to, without)`; `number_as_word(x)` (0–9 → words).
- **`wondo/random.ink`** — pickers: **`pick2(...)` … `pick20(...)`** (uniformly pick one of N arguments); **`bucket_random4(...)` … `bucket_random20(...)`** (weighted pick; args alternate `"X%"` then value, percentages must sum to 100). (`u3_*` are internal plumbing, not author-facing.)
- **`wondo/pronouns.ink`** — gendered text for up to 6 characters: `init_character(slot, pronoun)` (slot 1–6; pronoun ∈ `he/she/it/you/themselves/themself`); `gend(m,f,n)` … `gend6(m,f,n)` (emit per-character text); plus pronoun VARs (`they`, `them`, `their`, `They`, `s`, … suffixed `2`–`6`) interpolated directly in prose. **The reader-identification / character-customization mechanic** — let the reader set a protagonist's or companion's gender and have prose agree.
- **`wondo/roman.ink`** — `roman(n)` renders 1–9999 as Roman numerals (formatting/flavor).

The shipped stdlib is content-hashed into the publish artifact so the runtime pins a version. Nested `INCLUDE wondo/...` inside a stdlib file works and de-duplicates.

> **Note for this skill:** Phase 2 (Emotion → Mechanic) does not write Ink — it records in the constitution's presentation cues which stdlib functions the design relies on (e.g. "skill check at the confrontation via `chance(trust)`"). Phase 5 (Assembly) adds the actual `INCLUDE wondo/…` line at the top of the `.ink` file when it realizes that cue.

### Randomness as an emotional mechanic — and the analytics caution

Randomness is the one register here that's genuinely *emotional*: it produces **uncertainty, suspense, luck, the dread of the dice, and the feeling of a world indifferent to the reader's will.** A skill check (`RANDOM` + a stat) makes the reader *invested in a number*; a `chance(x)` gate makes an outcome feel earned-but-not-guaranteed.

**But randomness collides with Wondo's simulator.** The publish-time analytics run ~100 random walks to check reachability and ending distribution. If *structural* outcomes are themselves random — which ending fires, which knot is reached — the randomness compounds the path-space variance and can push a knot under the 5%-reach floor or an ending outside the 5–60% band, unpredictably. The discipline:

- **Texture randomness is free.** Random *prose* (`{~a|b|c}` or `pick`), a guard's random mood, flavor rolls that don't change reachability — use freely.
- **Structural randomness is expensive.** A roll that decides which *ending* or which *knot* fires must be designed so every outcome still lands inside the analytics bands across 100 walks. Usually better: let the reader's *choices* (not the dice) decide structure, and reserve randomness for *how* a chosen path feels. If the dice must gate structure, narrow the odds so each branch stays reachable, and flag it for the simulator.

---

## Layer 2 — Flow & choice mechanics (agency & pacing) `[Ink]`

These shape *how the reader moves through the graph and what choosing feels like*. All pure Ink. They don't track emotion as state — they *enact* agency and control rhythm, which is its own emotional lever (a withheld choice creates suspense; a sticky hub creates mastery).

| Mechanic | Ink form | What it does | Emotional use |
|---|---|---|---|
| **once-only choice** | `* [text]` | disappears after use | scarcity, irreversibility — a door that closes |
| **sticky choice** | `+ [text]` | stays available on revisit | mastery, exploration — a hub you return to |
| **conditional choice** | `{cond} + [text]` | appears only if state allows | gating agency on earned state |
| **fallback choice** | `* ->` (no text) | fires when no other choice remains | dead-end pressure, forced hand |
| **labelled choice** | `* (label) [text]` | referenceable later for memory | the `choice_memory` substrate |
| **suppressed-text choice** | `* [Knock.] You knock…` | what's clicked ≠ what's read | irony, the gap between intent and act |
| **gather / weave** | `- (label)` after `*`/`+` | branches re-merge | dovetail convergence — divergence without branch cost |
| **nested sub-choices** | `* *` indented | a sub-conversation inside one branch | depth without new knots |
| **tunnel** | `-> sub ->` / `->->` | run a knot as a subroutine, return | recurring beats: flashbacks, status checks |
| **thread** | `<- knot` | fold another knot's choices in | "who's in the room" — dynamic option sets |
| **parameterized knot** | `=== accuse(who) ===` | one knot, many callsites | reusable scenes, DRY confrontations |
| **function** | `=== function f() ===` | return values, `ref` params | computed prose (trust descriptors), guarded mutations |

**Two flow mechanics are direct emotional tools:**
- **once-only vs sticky** is the agency-over-reversibility dial. Once-only choices make consequences *feel* permanent (regret, dread). Sticky choices make a space *feel* masterable (curiosity, control).
- **gather/weave** is how you get the *feeling* of branching (divergence) without paying for an exploding tree — the single most important structural mechanic for Wondo's analytics rubric.

These flow primitives are not just for branching — **sticky `+`, gather `- (label)`, and stitches are the load-bearing parts of the core loop scaffold below.** Read Layer 2.5 to see them assembled into a closed feedback cycle rather than a tree.

---

## Layer 2.5 — The core loop scaffold (where hooks become an engine) `[Ink]`

Layers 1–2 list the loop's *parts* separately — a sticky choice here, a counter there, a conditional block over in Layer 3. This section is the one artifact the rest are scattered around: the **canonical closed loop** that wires those primitives into a feedback cycle a hook can actually drive.

**Why this layer exists.** A *branch* is a tree: traversed once, its only output is which leaf you reach. A hook does emotional work only inside a *loop* — the reader acts, a hook changes, the world re-renders to reflect the changed hook, the reader *feels* the change, and acts again. **Without loops, hooks have nothing to do; without hooks, loops have nothing to remember.** A branch-to-ending tree has no loop — it has a decision, made once, with the feedback deferred to the ending screen. That is why hook-less stories feel flat in the middle: there is no loop to *be in*. The emotion lives in the feedback step — the moment the world visibly answers what the reader did.

### The scaffold (five labelled parts)

```ink
=== the_ward ===
// a hub/scene the reader passes through repeatedly
= top
{ bond >= 3:
    -> the_turn          // (5) EXIT: threshold met, the loop has done its work
}
You sit with him again. { bond > 0: He knows your face now. | He doesn't look up. }
+ [Adjust his pillow.]   ~ bond++        // (1) ACTION + (2) MUTATE the hook
  { bond == 1: His shoulders ease, a little. | He lets you. }   // (3) FEEDBACK reflects the hook
  -> top                                 // (4) LOOP back — state has changed
+ [Check the chart instead.]             // a non-bonding option keeps the loop honest
  -> top
- (the_turn)
// the bond the reader built by hand is now read by the next beat
```

That is the whole interaction↔emotion cycle in nine lines. The five parts, each assembled from a primitive documented elsewhere in this file:

| # | Part | What it does | Primitive (layer) |
|---|---|---|---|
| 1 | **action** | the thing the reader does repeatedly | sticky choice `+` (Layer 2) |
| 2 | **mutate** | the hook's state changes | `~ bond++` — a Tier 1 hook (Layer 1) |
| 3 | **feedback** | the world *visibly answers* the changed hook | conditional text `{bond …}` (Layer 3); optionally a `[progress]` bar (Layer 4) |
| 4 | **loop-back** | the action stays available; the reader returns changed | divert `-> top` to a stitch (Layer 2) |
| 5 | **exit** | a threshold or event ends the loop and hands to the next beat | guard `{bond >= N: -> …}` + gather `- (label)` (Layers 2–3) |

The reader **builds the bond with their own repeated actions**, then a later beat reads it — attachment the reader *manufactured* rather than was told. No branch-tree can produce that feeling; only a loop can.

### Stitches are the loop's native home

The cleanest Ink expression of a loop is a knot whose **stitches** are the loop's states and whose **gather** is the exit. A hub the reader queries — the Spoke-and-Hub / Loop-and-Grow shape — uses stitches (`= ask_about_X`, `= ask_about_Y`) as spokes, with each spoke diverting back to a selector stitch:

```ink
=== interrogation ===
= menu
{ LIST_COUNT(case) >= 3: -> accuse }     // (5) EXIT
What do you press her on?
+ [Her alibi.]        -> alibi
+ [The missing hour.] -> the_hour
= alibi
~ case += contradiction                  // (1)(2) ACTION + MUTATE
"I was home." She says it a half-beat too fast. { case ? contradiction: You've heard this before. }  // (3) FEEDBACK
-> menu                                   // (4) LOOP back; new spokes may now be reachable
= the_hour
~ case += gap
{ case ? gap: The clock doesn't add up. }
-> menu
= accuse
```

`Loop-and-Grow` *requires* a hook: without a `counter`/`clue`/`trust` changing across passes, there is nothing to grow, and it degenerates into a plain hub with unchanging prose. The loop and the hook are two halves of one mechanism.

### Wavelengths — loops nest

A fast **inner loop** (each pass through a scene) rides inside a slower **outer loop** (the chapter, the relationship, the whole story), the way small waves ride on long ocean rollers. Stacking loops of different periods is what *creates* the rise-and-release rhythm — it is the interaction-level form of **dynamic range** (see `emotion-mechanic-map.md § dynamic range`). A healthy story stacks at least one inner and one outer loop. When Phase 2 declares a loop (Core-Loop Declaration, `SKILL.md`), it tags each as **inner** or **outer**.

> **Where loops feed the skill.** The Core-Loop Declaration gate (`SKILL.md`, before structure) requires at least one loop built on this scaffold; the emotion-map recipes (`emotion-mechanic-map.md § Part C`) are each a named loop with a drop-in scaffold; and `verify-ink.ts` runs dead-loop checks (open loop → error; inert hook / branch-only → warn) against it. This scaffold is the definition all three point at.

---

## Layer 3 — Reactive-text mechanics (prose varies with state) `[Ink]`

The cheapest, safest emotional reinforcement layer. These color prose *inside knots the reader already reaches*, so they never risk the 5%-reach floor the way knot-gating does. When Phase 2 wants to reinforce a *sustained* mood, this layer is almost always the right answer.

| Mechanic | Ink form | Reading |
|---|---|---|
| **if/else inline** | `{flag: A \| B}` | one sentence reshapes on state |
| **conditional block** | `{cond: A - else: B}` | a paragraph-level if/else |
| **switch on value** | `{var: -case1: A -case2: B}` | enum/`LIST` state machine → prose |
| **sequence** | `{a\|b\|c}` | advances each visit, sticks on last |
| **once-only sequence** | `{!a\|b\|c}` | advances, then shows nothing |
| **cycle** | `{&a\|b\|c}` | loops forever |
| **shuffle** | `{~a\|b\|c}` | random each visit |
| **read-count gate** | `{knot_name > 1: …}` | "you've been here before" |
| **recency** | `{TURNS_SINCE(-> x) == 0: …}` | "this just happened" |
| **list-containment** | `{clues ? ring: …}` | "if you know about the ring" |
| **list-count threshold** | `{LIST_COUNT(insights) >= 3: …}` | "if you've pieced enough together" |

The four alternative types (`|`, `!`, `&`, `~`) are the cheapest way to make repeated visits feel different — essential for sticky hubs and any revisited location, where unchanging prose breaks immersion.

---

## Layer 4 — Runtime / presentation mechanics (Atrament) `[Atrament]`

What the *engine* does with Ink tags and markup. This is the authoritative Atrament Web UI surface. **Working assumption (set by the platform owner): Wondo exposes the full Atrament tag surface.** So these are usable mechanics, with real syntax below. (Visible state goes through `# OBSERVE` + `# TOOLBAR`, which replaced the old fixed `# DISPLAY`/`# ITEMS`/`# PLACES` directives.)

These reinforce emotion *sensorially* (image, sound, color) and *rhythmically* (pacing, forced choices) — registers the first three layers can't reach. Tags are knot-level (`# TAG`) or choice-level; markup is inline (`[tag]…[/tag]`).

**The three aesthetic levers.** Every Layer-4 mechanic pulls one of three levers — knowing which tells you *what* it reinforces and stops you reaching for the wrong one. Each entry below is tagged `[mood]`, `[juice]`, or `[afford]`:

- **`[mood]`** — sustained atmosphere set deliberately (the world's color, score, weight). Holds a feeling across a stretch. *Mood-board thinking.*
- **`[juice]`** — audiovisual feedback that *amplifies a single action or beat* the instant it happens (the jolt, the meter ticking, the banner). The Layer-4 half of the loop's **feedback** step (Layer 2.5).
- **`[afford]`** — an element that signals *what it is or does* (a once-only choice that reads as final, a `[progress]` bar that reads as a meter, a `[button]` that reads as openable). UX legibility.

**Presentation is reinforcement, never load-bearing** (restated from the caution below): a reader may have audio muted, images off, motion reduced. Levers deepen what the prose already carries; they never carry it alone.

### 4a. Meters and visible state (via `# OBSERVE` + `# TOOLBAR`)

To surface any state, register it reactive with `# OBSERVE: var`, then render it in a `# TOOLBAR: fn` function. The toolbar is one author-defined surface — it replaces the old fixed `# DISPLAY`/`# ITEMS`/`# PLACES` panels with whatever you choose to emit.

| Mechanic | Syntax | Emotional use |
|---|---|---|
| **make state reactive** | `# OBSERVE: heat` (global tag) | `[afford]` prerequisite — exposes the var to the UI so a toolbar/markup can render it live |
| **toolbar HUD** | `# TOOLBAR: hud` + `=== function hud()` emitting text or markup | `[afford]` the persistent status surface — meters, counts, a clue tally |
| **status line** | inside the toolbar fn: `Heat: {heat}` | `[afford]` a number the reader *reads* (resources, currency) |
| **progress bar** | `[progress value={heat} min=0 max=100 style=accent]Heat[/progress]` | `[juice]` a meter the reader *feels* fill or drain — timers, trust, an opposition axis; the loop's visible feedback |
| **overlay (inventory / places / stats)** | toolbar fn with `[button=inventory]Inventory[/button]` → an `inventory()` function returning `[title]…[/title]` + contents | `[afford]` browsable inventory, explored places, character stats — depth on demand, all author-defined (no fixed panels) |

### 4b. Pacing and forced choices (the rhythm layer)

| Mechanic | Syntax | Emotional use |
|---|---|---|
| **click-to-continue** | `+ [>>>] -> next` | `[juice]` controls the *rhythm of revelation* — a beat lands alone before the reader moves on |
| **timed continue** | `+ [>>>3] -> next` | `[juice]` auto-advances after 3s — inevitability, the moment passing |
| **paced continue** | `+ [>>>(clickable=3 animation=5 continue=10)] -> next` | `[juice]` fine-grained dread pacing — when the reader *can* act, when it acts for them |
| **pause after each line** | `# continue_maximally: false` (global) | `[mood]` slows the whole story to one line at a time — suspense, dread, gravity |
| **auto-choice / timeout** | `# AUTO_CHOICE: delay=10 choice="Run"` | `[juice]` a choice that *times out* and picks for you — genuine loss of control (panic) |
| **shuffle choices** | `# SHUFFLE_CHOICES` (knot) | `[afford]` disorientation; no "first option" safety |
| **prompt framing** | `# PROMPT: What do you do?` | `[afford]` frames the choice's stakes |

### 4c. Sensory grounding

| Mechanic | Syntax | Emotional use |
|---|---|---|
| **scene image** | `# IMAGE: dark_room.jpg` or `[picture]x.jpg[/picture]` | `[juice]` one-shot visual punctuation (spiking beats) |
| **background shift** | `# PAGE_BACKGROUND: storm.jpg` / `# BACKGROUND: CSS(#220000)` | `[mood]` sustained mood; a darkening world |
| **one-shot sound** | `# AUDIO: glass_break.mp3` | `[juice]` a spike — the jolt |
| **looped music** | `# AUDIOLOOP: tension.mp3` / `# AUDIOLOOP: false` | `[mood]` sustained tension scoring; silence as release |
| **layered / clickable image** | `[layers]…[area … to="Choice"]…[/layers]` | `[afford]` exploration, curiosity — a scene to probe |
| **video** | `[video]clip.mp4[/video]` | `[juice]` high-impact set-piece |

### 4d. Set-apart text blocks

| Mechanic | Syntax | Emotional use |
|---|---|---|
| **info box** | `[info side=accent]…[/info]` | `[afford]` letters, intercepts, evidence — text that feels *found* |
| **banner** | `[banner style=accent allcaps=true]…[/banner]` | `[juice]` a hard announcement — a verdict, a death, a chapter turn |
| **spoiler / reveal** | `[spoiler]the truth[/spoiler]` | `[afford]` withheld text the reader chooses to uncover — curiosity, reckoning |
| **highlight** | `[highlight]word[/highlight]` | `[juice]` a word that won't let go |
| **block / table / layers** | `[block width=60%]…`, `[table]…`, `[layers]…` | `[afford]` structured presentation: ledgers, dossiers, maps |

### 4e. Continuity (mostly platform-managed)

`# CHECKPOINT`, `# SAVEGAME`, `# RESTART_FROM_CHECKPOINT`, `# sessions: N`, `# autosave`, `# persist: var`, `# observe: var`. Atrament's save/checkpoint model; on Wondo this overlaps with the platform's own reader-state and chapter model, so treat as platform-managed rather than a story mechanic to design around. `# observe`/`# persist` are useful to know exist but rarely a *design* choice for a single session-bounded story.

**Caution for this layer:** sensory mechanics must be *reinforcement, not load-bearing*. A reader may have audio muted, images off, or reduced motion. Never put plot-critical information *only* in sound, video, or an image — the prose must carry the story; Layer 4 deepens it.

---

## Cross-cutting constraints (apply to every layer)

These come from Wondo's platform reality and bound the whole surface:

- **`inkVars` freezes at publish.** Every state hook (Layer 1) must be declared before the story ships; you cannot add one in a later chapter without breaking saved reader state. Design the full vocabulary up front.
- **Session-bounded.** 10–30 minute reads. Mechanics that only pay off over many hours (deep economies, long-haul reputation) don't land. Favor mechanics whose payoff fits one or two sittings.
- **The simulator is the judge.** ~100 random walks per publish enforce reachability and the analytics bands. Every variable doubles the path space — small vocabularies simulate cleanly.
- **No parser.** The reader chooses from a menu; they never type a verb. (Atrament's `[input var=…]` markup allows constrained reader-entered values — a name, a number — but it is *not* a parser; there's no free-text understanding. All narrative leverage is in the world model and the authored option set.)

---

## How this feeds Phase 2

Phase 2's job is emotion → mechanic. With the full surface mapped, the lookup widens — and the strongest reinforcement *stacks layers*:

- *sustained* moods → **Layer 3** reactive text (the spine, reach-floor-proof) + **Layer 4** `# AUDIOLOOP` / `# PAGE_BACKGROUND` for sensory hold.
- *rising/falling/releasing* feelings → **Layer 1** accumulators/resources/gated payoffs, surfaced via **Layer 4** `[progress]` bars in a `# TOOLBAR` (with `# OBSERVE` on the var).
- *agency/irreversibility* feelings (regret, mastery, scarcity) → **Layer 2** once-only/sticky/gather mechanics.
- *rhythmic* feelings (suspense, dread build, panic) → **Layer 4** click-to-continue, `# continue_maximally: false`, and `# AUTO_CHOICE` timeouts — the registers no other layer reaches.

The canonical hook list Phase 2 emits remains the **eleven Tier 1 hooks** (Layer 1a) — these are what Phase 4 (Endings & State Realization) declares as `VAR`/`LIST` and what the constitution's mechanic taxonomy records. Layers 2–4 don't become variables — they become the constitution's **presentation cues** (prose guidance, structural notes, and the `# OBSERVE`/`# TOOLBAR`, pacing, and stdlib hints) that Phase 5 assembly realizes in the `.ink` body. `emotion-mechanic-map.md` is the focused lookup that stacks these layers per emotion; this file is the full surface it draws from.
