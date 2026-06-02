---
name: wondo-interactive-fiction
description: Walk a Wondo author from a story idea to a verified, publishable Ink gamebook — emotion first, loop-driven. Seven gated phases design the dramatic arc and validate each beat's warranted emotion, map those emotions to the Ink/Atrament mechanics that reinforce them, declare the hook-driven interaction loops the reader actually runs, then realize, assemble, and verify the structure as playable Ink. Use whenever the user wants to write, draft, design, structure, or compile a Wondo gamebook; design the emotional arc or a beat sheet for a Wondo story; decide which game mechanics serve which feelings; build a core interaction loop so hooks aren't inert decoration on a branch-tree; optimize for Wondo's Story Card and Insights analytics; convert their own fiction to Ink for Wondo; or adapt a public-domain work into Wondo Ink. Trigger on phrases like "Wondo story," "gamebook in Ink," "interactive fiction for Wondo," "design the arc for my Wondo story," "build a beat sheet," "what mechanics fit this emotional beat," "map emotions to Ink hooks," "make my story more interactive," "my choices feel fake," "design a game loop," "convert my novel to Ink for Wondo," "adapt a public-domain work for Wondo," or any pairing of Ink authoring with Wondo's editorial expectations. Even if the user just says "help me write an interactive story" while working in a Wondo context, prefer this skill — it is constructive, emotion-first, loop-driven, and Wondo-specific.
license: MIT
metadata:
  type: constructive
  mode: gated-authoring
  domain: wondo-interactive-fiction
  produces: .ink
---

# Wondo Interactive Fiction: Emotion-First Gated Authoring Skill

Walk a Wondo author through seven sequential phases that turn a story idea into two verified Ink gamebook files. The phases are **emotion-first**: design the dramatic arc and validate each beat's warranted emotion *before* any structure or mechanic is chosen, then map emotion to mechanics, then realize and verify the Ink. Phases are **hard gates** — no Ink is produced until the design phases resolve. If the author asks to skip ahead, name the missing phase and run it.

This skill is constructive, not diagnostic. The author hasn't written anything yet; you're the editor and story designer at the start, preventing the structural mistakes that surface later as analytics warnings *and* the emotional ones the analytics will never catch.

Throughout the skill, placeholders use curly braces — never angle brackets.

## Core Principle

**Emotion is the spec; the interaction loop is how the reader feels it; structure and mechanics are downstream of both.** Most interactive-fiction failures are not structural — they are emotional. A choice that changes a variable nothing downstream reads is a *fake choice* (a structural problem the simulator catches). A beat that occupies a perfect structural slot but makes the reader feel nothing it was supposed to is a *hollow beat* (an emotional problem) — and the analytics will never flag it. This skill catches it at design time by refusing to advance a beat that can't name the emotion it produces and the change it leaves behind.

**The interaction loop is the unit, not the branch.** A branch is a tree traversed once; its only output is which ending you reach. A hook does emotional work only inside a *loop* — the reader acts, a hook mutates, the world re-renders to reflect the changed hook, the reader feels the change, and acts again. Without loops, hooks have nothing to do; without hooks, loops have nothing to remember. The most common real-world failure of this skill's output is the **branch-tree**: choices fan out to endings and the eleven hooks are declared but inert. The fix is a *required, verified* core loop upstream of branching (the Core-Loop Declaration, Phase 2 Step 2.5). The canonical loop scaffold is in `references/ink-atrament-mechanics.md § Layer 2.5`.

**Wondo's Story Card and Insights analytics are a *downstream check*, not the design driver.** Ending distribution describes the *branching that connects the loops* — it is a consequence of a healthy loop-and-shape design, not the thing the design is accountable to. A story can hit every band and still be a hollow branch-tree. So the analytics rubric is verified in the back half, but it does not drive the front:

- 5 or so endings, each reachable on 5–60% of simulated runs
- No named knot reachable on fewer than 5% of runs
- Path variability between divergence ratios 0.45 and 0.84
- Choice density around 1 choice per 100–200 prose words
- Mean branching factor 2.0–3.5

**Wondo is a session-bounded reading platform.** Stories are read on phones, in single or repeated sessions, total runthrough bounded (10–30 minutes). This is a *compact* arc — the shape of a strong short story or single-session drama, not a five-act epic. The length budget is locked early — Phase 0 — because every later cap depends on it.

Three ideas drive the whole skill:

1. **A beat earns its place by the emotion it warrants.** Berger's test for a meaningful choice — it must change an outcome, move the plot, *or* reveal non-obvious character/world — has an emotional twin: a beat must shift the reader's feeling, deepen their investment, *or* change what they understand. A beat doing none of these is cut or merged.
2. **Mechanics reinforce emotion; they don't substitute for it.** A `timer` does not *create* urgency — the narrative situation creates urgency, and the timer makes the reader *feel* the urgency the situation already warrants. Phase 2 exists to stop authors reaching for a mechanic because it's available, and instead reach for the one the emotion is asking for.
3. **A hook earns its place by the loop it drives.** A declared hook that isn't the engine of a repeated reader action is inert — decoration on a tree. Phase 2's Core-Loop Declaration forces each load-bearing hook to name the loop it powers (action / mutation / feedback / polarity / exit), and the verifier catches hooks that never close a loop.

**Dynamic range, not maximum buzz.** Engagement is a *curve*, not a maximum (Yerkes-Dodson): a beat stacked with a meter, music, and a timed choice every time pushes the reader into overwhelm, not depth. Lead with one mechanic per beat; quiet beats stay quiet; the rise-and-release rhythm comes from *loops of different wavelengths* stacking (a fast inner loop inside a slow outer one), not from buzz on every beat. See `references/emotion-mechanic-map.md § Part 0`.

If the phases are honored, the feeling drives the loops, the loops drive the interaction, and the analytics fall out downstream.

## Outline-first principle

The skill ships **two monolithic `.ink` files** per story. No chapter splits, no `INCLUDE` directives, no sequential-release audit. Structure is resolved end-to-end in the outline file and frozen before any prose is written.

- **`{slug}-outline.ink`** — produced after Phase 4. Every knot, choice, divert, VAR/LIST, item, and `=== END_* ===` resolved. Each knot carries **one short prose paragraph** that establishes scene, voice, and stakes — enough that the file plays end-to-end as a working gamebook. This file alone is shippable.
- **`{slug}.ink`** — produced only after the outline file verifies clean and the author explicitly signs off. Same structure as the outline, with each knot expanded to full prose. The skeleton is **frozen**: no new knots, no renamed labels, no new VARs/LISTs/items. Only prose inside knots grows.

"Outline gates prose" is the load-bearing rule. If the prose pass surfaces a structural need (a missing branch, an item with no use), the author returns to the relevant phase and re-emits the outline before resuming.

---

## The Seven Phases

Order is fixed. Each phase produces an artifact the next phase reads. The design phases (1–2) are emotion-first; the realization phases (3–4) carry the structural gates the skill has always enforced.

| # | Phase | Question | Artifact |
|---|---|---|---|
| 0 | **Provenance & Length Budget** | Original IF / self-conversion / PD adaptation, and how long? | `// Provenance`, `// Length budget` headers |
| 1 | **Narrative Design** | What is the dramatic arc, and does each beat carry a warranted emotion? | Beat sheet (logline · engine · theme · want/need · per-beat emotion·trajectory·change) |
| 2 | **Emotion → Mechanic** | Which mechanic reinforces each emotion, and what hook-driven loop is the reader *in*? | Mechanic map → Tier-1 hook vocabulary + presentation cues + **Core-Loop Declaration(s)** |
| 3 | **Voice & Cast** | POV, prose profile, and who's in this story, how often? | `// POV`, `// Cast` + voice signatures |
| 4 | **Endings & State Realization** | What are the conclusions, and what state realizes the mechanic map? | `=== END_* ===` stubs; `VAR`/`LIST` declarations |
| 5 | **Assembly** | Does it compile, walk, and hit the analytics bands? | `{slug}-outline.ink` → verify → sign-off → `{slug}.ink` → verify |
| 6 | **Asset brief** | What should be illustrated? | `{slug}-brief.md` |

After Phase 4, run the two-pass assembly: emit `{slug}-outline.ink`, verify it, get explicit author sign-off, then emit `{slug}.ink` with full prose and verify again.

### Constitution artifact

The skill writes a parallel `stories/{slug}/{slug}-constitution.md` alongside the .ink files. It is the single source of truth for design + editorial choices that don't fit cleanly into Ink comments — the **beat sheet** (Phase 1), the **mechanic map** (Phase 2), plus prose profile, vocabulary register, target audience, reading-level estimate, content warnings, NPC voice signatures, subplot registry, and the per-variable hook taxonomy. **The constitution is created at Phase 1** (Beat Sheet section first) and each later phase appends one section. The .ink files reference it via a `// CONSTITUTION: {slug}-constitution.md` comment in the head matter; `verify-ink.ts` reads the constitution to drive its craft-rules checks. Template: `references/constitution-template.md`. Editorial principles backing it: `references/craft-rules.md`.

### Mechanics references

Phase 2 draws on three references; read them when you reach it:

- `references/emotion-vocabulary.md` — the controlled vocabulary of emotions and trajectories (Phase 1 also uses it to name each beat's feeling).
- `references/emotion-mechanic-map.md` — the emotion-keyed lookup that stacks mechanics per feeling across four layers.
- `references/ink-atrament-mechanics.md` — the full mechanics surface: the eleven Tier 1 hooks (Layer 1), flow/choice (Layer 2), reactive text (Layer 3), Atrament presentation (Layer 4), the Wondo stdlib, and the randomness discipline.

---

## Skill arguments

The skill accepts a positional source path and optional flags. Arguments are **seeds, not commitments** — each phase still surfaces what's been resolved and lets the author override before locking. A flag just skips the question.

```
/wondo-interactive-fiction [<source-path>] \
  [--slug=<slug>] \
  [--minutes=<10-30>] \
  [--endings=<3-7>] \
  [--pov=<person>-<tense>-<stance>-<register>]
```

| Arg | Pre-fills | Default if omitted |
|---|---|---|
| `<source-path>` (positional) | Phase 0 source detection | Original IF (no source) |
| `--slug=<slug>` | Phase 0 working title / slug | ask |
| `--minutes=<n>` | Phase 0 total runthrough | ask |
| `--endings=<n>` | Phase 4 ending count | 5 |
| `--pov=...` | Phase 3 (4-tuple, e.g. `second-present-limited-hardboiled`) | ask |

**Auto-detected from the source file** (no arg needed; values surface at Phase 0 for confirmation):

- Source word count (`wc -w` minus PG boilerplate)
- Title / author / year (regex the Project Gutenberg header for files starting with `*** START OF THE PROJECT GUTENBERG EBOOK ***`)
- US-PD claim (the eBook header explicitly states it; still requires the author's plain-language confirmation per Phase 0's refusal criteria)

**What is NOT an arg** (these stay in the dialogue because their decision IS the gate): the dramatic engine, theme, the beat sheet, mechanic choices, character names + motivations, ending names + values + percentages, cultural-context stance, antagonist identity.

If a flag's value violates a threshold (e.g. `--minutes=45`), refuse to lock — surface the refusal criterion and ask for an override or a corrected value.

---

## Phase 0 — Provenance & Length Budget

Two setup decisions that frame everything: what this is (and whether it's legally usable), and how big it can be.

### Provenance

**Question:** Is this original interactive fiction, a conversion of the author's own existing fiction, or an adaptation of a public-domain work?

- **Original** — new IF, no source. Later phases run as designed.
- **Self-conversion** — the author's own existing fiction. The dominant problem is faithfulness to the source.
- **Public-domain adaptation** — the author does not own the source. Dominant problems are copyright edges, cultural context, and attribution.

**Extract:**

For all branches: the **branch**, and a **working title**.

For self-conversion: **source provenance** (title, status; word count locked below) and **canonical ending** (preserved as one ending, the dominant ending, or absent — Phase 4 holds the author to it).

For public-domain adaptation: **source verification** (title/author/year; author confirms public-domain status in their jurisdiction — if unsure, refuse); **edition risk** (out-of-copyright edition; translations are a common trap); **cultural-context stance** (preserved / modernized / relocated — propagates into Phase 3); **attribution** (default: an "Adapted from…" line in the story description).

**Refuse to advance** if the branch is unclear; if a public-domain adaptation lacks public-domain confirmation, edition-risk acknowledgment, or cultural-context stance.

**Artifacts:**

```ink
// Provenance (locked at Phase 0): ORIGINAL
```
```ink
// Provenance (locked at Phase 0): SELF-CONVERSION
//   Source: {title}, {status}
//   Canonical ending: preserved-as-ending | preserved-as-dominant | absent
```
```ink
// Provenance (locked at Phase 0): PUBLIC-DOMAIN ADAPTATION
//   Source: {title} by {author}, {year}
//   Edition: {out-of-copyright edition}
//   Cultural context: preserved | modernized | relocated to {setting}
//   Attribution: {how surfaced to readers}
```

### Length budget

**Question:** What is the total runthrough time, and what prose-word budgets follow from it?

Length is platform-shaped, not author-discretionary. The budget gates **before** the beat sheet because the compact-arc assumption depends on it — a 30-minute story can sustain more beats and endings than a 10-minute one.

- **Total runthrough (single playthrough):** 10–30 minutes. Below 10, the story doesn't justify session-attention; above 30, retention collapses.
- **Reading speed:** 200 words/minute. A 20-minute story reads ~4,000 prose words *along a single playthrough* — not 4,000 total, since branching authors more prose than any one path reads.

**Extract:** source word count (self-conversion / PD only); total gameplay minutes (10–30); average path words (minutes × 200); total prose budget (~2× average path); approximate knot count (minutes ÷ 0.5–1, ~20–40 for a 20-minute story).

**Source-length guidance.** Source word count gives a faithfulness ceiling (self-conversion) or a budget ratio (PD). A 50,000-word novella cannot become a 30-minute gamebook with all content preserved — commit to subset-selection or compression. Refuse "translate the whole novel."

**Refuse to advance** if total gameplay is outside 10–30 minutes, or if a self-conversion / PD adaptation skips the source word count.

**Artifact:**

```ink
// Length budget (locked at Phase 0):
//   Source: ~{source_words} words ({original | self-conversion | public-domain})
//   Total gameplay target: {N} minutes
//   Average path words (single playthrough): ~{N × 200}
//   Total prose budget (gameplay words, multi-path ~2×): ~{N × 400}
//   Approximate knot count: ~{N} – ~{2N}
```

---

## Phase 1 — Narrative Design

**Goal:** produce a beat sheet whose inflection points are dramatically sound *and* emotionally validated. Every inflection point names (a) the emotion it should produce in the reader, (b) the trajectory that emotion sits on, and (c) the change it leaves behind. A beat that can't fill all three is not yet a beat.

This phase **creates the constitution** (Beat Sheet section first). It has three steps; run them in order, and don't produce the beat sheet until all three are done.

### Step 1.1 — Premise and dramatic engine

Before any structure, establish what generates conflict. A story without an engine produces beats that happen *to* the protagonist rather than beats the protagonist *drives* — and those read as hollow no matter how well-structured.

Extract from the author:

- **Logline.** One sentence: {protagonist} must {goal} or {stakes}. If they can't compress to one sentence, the premise isn't focused yet — help them cut.
- **The dramatic engine — unity of opposites.** Who or what opposes the protagonist so fundamentally that *compromise is impossible*? (Berger, via Egri.) The single most important question in Phase 1. If the conflict could be resolved by a reasonable conversation, there is no engine yet. Push until the author can state why compromise is off the table.
- **Theme.** One moral statement the story argues — *not* a plot summary. "Self-redemption is possible but costly," "the system cannot be reformed from inside." A beat that doesn't touch the theme is suspect.
- **Protagonist want vs. need.** What they consciously pursue (want) vs. what the story reveals they actually require (need). The gap is where the emotional arc lives. A story where want equals need is usually flat.

**Refuse to advance** if there's no logline, no impossible-compromise engine, or no theme distinct from premise.

### Step 1.2 — Lay the spine

With an engine in hand, lay the structural beats — a *compact* arc. Every Wondo arc needs at minimum these five load-bearing inflection points (the author may add beats between them):

1. **Hook / ordinary world** — establishes protagonist, want, and the world's rules. Short. The reader must care before the disruption lands.
2. **Inciting incident** — the disruption that activates the engine; the want collides with the opposition for the first time. The *real* story starts here.
3. **Midpoint shift** — the beat that changes the nature of the pursuit (reversal, revelation, raised stakes, false victory/defeat). Without it, the middle sags.
4. **Crisis / lowest point** — the want appears lost; the want/need gap is at its widest. The emotional floor.
5. **Climax** — the engine resolves; the protagonist acts on need (or fails to). For branching Wondo stories the climax is a *fan* of endings, each expressing a different resolution of the central opposition.

**Escalation discipline:** no premature introduction (don't introduce a force before the beat that needs it); no flat middles (each beat between inciting incident and crisis must raise stakes, narrow options, or deepen the gap — adjacent beats at the same intensity merge or cut); no arbitrary bells and whistles (a "cool" beat that serves neither engine nor theme is cut).

**Produce a draft spine** as an ordered list of beats, each with a one-line description. Show it to the author and agree the skeleton before validating emotions.

### Step 1.3 — Validate each inflection point's emotion

This is the step that makes the skill *narrative design* rather than plot outlining. Read `references/emotion-vocabulary.md` for the controlled vocabulary — using it is what lets Phase 2 map cleanly to mechanics. For **every beat**, fill all three fields:

- **Warranted emotion.** What the reader should *feel* — drawn from the vocabulary (*unease*, *hope*, *dread*, *grief*, *triumph*, *complicity*, *reckoning*, …). "Warranted" means the situation earns it. If a beat produces no nameable emotion, it is **hollow** — merge, cut, or raise its stakes.
- **Trajectory.** Where the emotion sits in motion — *rising*, *falling*, *spiking*, *sustained*, *inverting*, *releasing*. Trajectory is what Phase 2 maps to mechanic *shape*.
- **Change left behind.** What is different in the reader after this beat — what they now *know*, *fear*, *want*, or *doubt*. A beat that leaves no change is hollow even if it named an emotion.

**Validation pass** (check the contour, not just individual beats): no flat stretches (3+ consecutive *sustained* beats); the crisis must be the emotional floor (if an earlier beat carries more dread/grief, the arc peaks early — restructure); the hook must earn the inciting incident (if the reader has nothing to care about yet, the disruption produces *confusion*, the most common Phase 1 failure); the want/need gap visible at the floor and the climax.

**Refuse to advance** if any beat is hollow, if the contour is flat across the middle, or if the crisis is not the emotional floor.

### Phase 1 Artifact — the Beat Sheet

When all three steps resolve, write the Beat Sheet section of the constitution and a compact premise header in the .ink files.

```ink
// Premise (locked at Phase 1):
//   Logline: {one sentence}
//   Engine (unity of opposites): {who/what opposes; why compromise is impossible}
//   Theme: {one moral statement}
//   Want → need: {conscious goal} → {actual requirement}
//   (Full beat sheet: {slug}-constitution.md § Beat sheet)
```

The beat-sheet table (`# | beat | role | warranted_emotion | trajectory | change_left_behind`) lives in the constitution (it doesn't fit cleanly in Ink comments). The climax row names the emotion each distinct ending should leave the reader with — the **ending-fan intent** Phase 4 realizes as stubs.

---

## Phase 2 — Emotion → Mechanic

**Goal:** for each beat in the beat sheet, choose the mechanics that *reinforce* the warranted emotion — drawing across all four layers of the mechanics surface — then split the result into a small Tier 1 hook vocabulary (declared in Phase 4) and a set of presentation/pacing cues (prose guidance for Phase 5).

Governing rule: **mechanics follow emotion, never the reverse.** A mechanic earns its place by making the reader feel more sharply something the narrative already warrants. A mechanic the author wants because it's a cool system — a progress bar, background music, an economy — with no beat asking for the feelings it carries, does not ship. If Phase 1 left a beat hollow, no mechanic rescues it — return to Phase 1.

Read **both** `references/ink-atrament-mechanics.md` (the full surface, four layers, real Ink/Atrament syntax) and `references/emotion-mechanic-map.md` (the emotion-keyed lookup) before running this phase. Two ideas run it: trajectory selects mechanic *shape*, emotion selects *which hook* fills it; and layers *stack* the reinforcement, but sparingly.

### Step 2.1 — Map each beat to a mechanic stack

Walk the beat sheet top to bottom. For each beat run the two-axis lookup: **trajectory → shape** (rising→accumulator, falling→depleting resource, spiking→one-shot, sustained→reactive coloring, inverting→re-perception, releasing→gated payoff) then **emotion → hook + stack** (within the shape, the emotion selects the Tier 1 hook and the reinforcing Layers 2–4). *Dread rising* and *complicity rising* are both accumulators, but dread is a hidden `counter` surfaced as a climbing `[progress]` bar, while complicity is a reader-controlled signed `counter` paired with once-only choices — read both axes.

When the emotion is a high-value composite — **complicity**, **attachment→grief**, **reckoning**, **trust/betrayal**, **urgency→panic** — reach for the named recipe in the map (Part C). Each recipe is a **loop**, not a static variable — record which **Tier 1 hook(s)** it compiles to. For each beat capture the Layer 1 hook, the recipe (if any), the reinforcing Layers 2–4 with Atrament syntax, and a one-line **reinforcement rationale**. If you can't write the rationale, it's decoration — drop it. Quiet beats often want only prose.

**Teach the loop before it's load-bearing.** A load-bearing hook must have been *felt moving, harmlessly, earlier* — or it lands at the crisis as a confusing UI element, not a gut-punch. Check: **no hook may first appear at the beat where it's decisive.** Place each load-bearing hook's first appearance as a Forced-Obvious teach beat (low-stakes, can't-fail) well before its payoff — this *is* the loop's first pass (`references/emotion-mechanic-map.md § Teach the loop before it's load-bearing`).

### Step 2.2 — Set the dynamic range (avoid the over-stack)

The most common Phase 2 failure is *buzzing* — every beat stacked with a meter, music, and a timed choice until the story reads like a slot machine. **Dynamic range** is the principle (not just a Wondo-simulator nicety): engagement is a curve, and over-stacking pushes the reader down the right side of the arousal curve into overwhelm rather than depth. Apply the budget: **lead with one mechanic per beat**; **add a second layer only at emotional peaks** (the crisis, the climax, the inciting spike, a key inversion); **leave quiet beats quiet** (they're where a mechanic solidifies). The *structural* half of dynamic range is **stacked loop wavelengths** — a fast inner loop riding inside a slow outer one creates the rise-and-release rhythm, the interference pattern of loops at different speeds (declared in Step 2.5; grounded in `references/emotion-mechanic-map.md § Part 0`).

### Step 2.3 — Decide visibility and pacing (the Layer 4 dials)

For the mechanics that survive, set the cross-cutting dials:

- **Visibility:** show state by registering it with `# OBSERVE: var` and rendering it in a `# TOOLBAR` function (a status line, or a `[progress]` bar) to make a feeling *inexorable* or to implicate the reader; hide it (no `# OBSERVE`) to produce *unease*. Use a `[progress]` bar for visceral meters (timer, dread), a status number for resources the reader does arithmetic on (currency). The old `# DISPLAY`/`# ITEMS`/`# PLACES` directives are deprecated — use `# OBSERVE` + `# TOOLBAR` (which also covers inventory/places/stats via overlay buttons).
- **Pacing:** reserve the control-of-time levers (`# continue_maximally: false`, timed `[>>>N]`, `# AUTO_CHOICE: delay`) for genuine pressure beats. Taking away the reader's control of time spikes stakes — spend it sparingly.

### Step 2.4 — Consolidate and check

Split the per-beat stacks into the two outputs, then run the refusals.

**Collapse Layer 1 to a small vocabulary.** One hook can serve many beats — one signed opposition-axis `counter` can carry tension, complicity, *and* the ending fan. `inkVars` freeze at publish and the simulator rewards small vocabularies: **3–5 distinct Tier 1 hooks** for a typical arc is healthy; 9 is over-mechanized. The ceiling isn't only a simulator nicety — it's a **mental-model limit**: a reader can hold only a few pieces of state in their head, and engagement collapses when there's too much to model. Three to five hooks is what a reader can actually track.

**Run the refusals** (map Part E): delete-test every hook (if removing it changes no reader-visible prose and no reachable knot, cut it); **dead-loop-test every hook** (a hook mutated but never read back on a later pass — or read but never mutated — is *inert*; put it in a loop or cut it); any mechanic not traceable to a beat's warranted emotion is cut; if every beat is buzzing, strip back to peaks; no plot-critical information lives *only* in sound/image/video (prose carries, Layer 4 deepens); prefer gating *prose within reached knots* (Layer 3) over gating *whole knots* behind deep state (the 5%-reach trap).

**Refuse to advance** if any surviving Tier 1 hook fails the delete-test or is inert (drives no loop), if the Tier 1 vocabulary exceeds ~5 without a recorded override, if any mechanic can't name the beat-emotion it reinforces, or if the layer budget is blown.

### Step 2.5 — Core-Loop Declaration (the rail)

This is the rail that stops hooks being declared-but-inert. **Before any branching or structure is drawn, declare the story's core interaction loop(s).** Each load-bearing hook must be the engine of a loop the reader runs repeatedly — otherwise it decorates a tree. Per loop, fill all seven fields:

> **Core-loop declaration (per loop):**
> - **Reader action** — the thing the reader does repeatedly (sit with him; interrogate the witness; spend a day's ration).
> - **Hook moved** — which Tier 1 hook it mutates (`counter` bond; `clue` LIST; `currency`).
> - **Feedback** — how the world *visibly answers* the changed hook (dialogue warms; a new question unlocks; the meter drains).
> - **Emotional needle** — the feeling the loop pushes each pass (attachment ↑; curiosity renewed; scarcity-dread ↑).
> - **Polarity** — reinforcing (accelerates — empowerment/slide) or balancing (resists — struggle/grind). *Defines whether the same hook feels like the slide or the climb.*
> - **Exit condition** — the hook threshold or event that ends the loop and hands to the next beat.
> - **Wavelength** — inner (within a scene) or outer (across the story). A healthy story stacks at least one of each.

Build each declared loop on the scaffold in `references/ink-atrament-mechanics.md § Layer 2.5` (sticky action → hook mutation → conditional-text feedback → divert-back → threshold exit); the Part-C recipes (`emotion-mechanic-map.md`) are ready-made loops to drop in.

**Reject a story with zero declared loops.** It's a branch-tree — the hooks will be inert no matter how many are declared, and the design has nothing to be accountable to but ending distribution. ("This is a branch-tree; no hook drives interaction.") Push back to Step 2.1: *what is the reader doing over and over, and how does each pass feel different?*

**Refuse to advance** if no core loop is declared; if a declared loop is missing any of the seven fields; if a load-bearing hook from Step 2.4 is not the engine of a declared loop; or if every declared loop is inner (no outer loop to stack against) without a recorded override.

Record the declarations in the constitution's Mechanic-map section (Core-Loop Declaration table; template at `references/constitution-template.md`). The structure shape that *connects* these loops is chosen at assembly (`references/branching-shapes.md`); ending distribution is the downstream check on that connecting branching, not the driver.

### Phase 2 Artifact — the Mechanic Map

Append the Mechanic Map section to the constitution: the per-beat stack (lead mechanic in bold; extra layers only at peaks; one-line rationale each), the **Tier 1 vocabulary** (the 3–5 Layer-1 hooks Phase 4 will declare as `VAR`/`LIST`), and the **presentation cues** (Layers 1.5–4: once-only choices, `# OBSERVE`/`# TOOLBAR` meters, pacing, `# AUDIOLOOP`/`# BACKGROUND`, stdlib `INCLUDE wondo/…`, any `chance()`/`RANDOM` skill check — each tagged with the beat it serves). Template fields: `references/constitution-template.md § Mechanic map`.

---

## Phase 3 — Voice & Cast

POV and cast are realization decisions: the beat sheet (Phase 1) and mechanic map (Phase 2) are POV-agnostic; here you choose the voice that will carry them.

### POV

**Decisions:** **person** (first/second/third — second is the gamebook default); **tense** (present/past); **narrator stance** (limited/omniscient/unreliable); **register** (one adjective — literary, hard-boiled, lyrical, comedic). Plus the constitution's editorial layer: **prose profile** (`dialogue-heavy | environmental | action-forward | atmospheric | minimalist` — activates a profile-specific anti-cliché list at verify time; default `environmental` for adaptations, `dialogue-heavy` for original IF); **vocabulary register** (`plain | literary | colloquial | technical | elevated`); **target audience** (`all-ages | young-adult | new-adult | adult`); **reading-level target** (Flesch-Kincaid grade estimate; verify-ink computes the actual and warns at ≥2-grade divergence); **content warnings** (validated against audience).

**Player stance (a gate decision).** The "you" of a gamebook is not one thing — decide which relationship the reader has to the protagonist, because it drives the cold open, the choices, and the pronoun handling:

- **Player-customization** — the reader *makes* the protagonist theirs (name, pronouns, a defining trait). Maximizes ownership; costs reactive-text complexity. Tie it to the pronoun stdlib (`INCLUDE wondo/pronouns.ink`) so dialogue and description agree with the reader's choice. Best when attachment to *self-as-protagonist* is the goal.
- **Step-into-character** — the protagonist is a specific, pre-authored person (a named debt collector, a hospice nurse); the reader inhabits them. Maximizes voice and authored arc; the reader owns *decisions*, not identity. Best when the engine depends on who this person specifically is.
- **Undetermined "you"** — the protagonist is a deliberately thin cipher the reader projects onto. Cheapest; flattest. Acceptable for short atmospheric pieces; a red flag if attachment or complicity is a load-bearing emotion (there's no one to be attached to or implicated as).

**Identify-first cold open (a hook-beat pattern).** When the hook beat's warranted emotion is **attachment**, open by having the reader *establish who they are* through a low-stakes choice before the inciting incident — Firewatch's "answer a few questions about your life" pattern. The reader bonds to a protagonist they helped define, so the later cost lands on someone they own. This *is* the attachment loop's first, harmless pass (it pairs with the teach-the-loop rule, Step 2.1). Reserve it for attachment hooks; on a pure-plot thriller it just delays the engine.

**Inclusivity refusal.** Any choice keyed to the protagonist's identity (gender, body, background, orientation) **must include an option the reader can own**, or the choice is cut. A choice that forces every reader into one identity isn't a choice — it's a casting decision wearing a choice's clothes. Either open the identity (player-customization) or make it the author's authored fact (step-into-character) — never a fake fork.

For self-conversion / PD: default to **inheriting** the source POV and stance (auto-detect and confirm; most source fiction is step-into-character); shifts are deliberate departures. Relocated adaptations need a register that reflects the new setting.

**Refuse to advance** if any of the four core decisions or the player stance is unspecified, if prose_profile / vocabulary_register / target_audience / reading-level / content-warnings are unset, or if an identity-keyed choice lacks an ownable option.

```ink
// POV (locked at Phase 3): {person}, {tense}, {narrator-stance}, {register}
// Player stance: player-customization | step-into-character | undetermined-you
// Prose profile: {profile} | Vocabulary: {register} | Audience: {target} | Reading level: grade {N}
// Content warnings: {list}
// CONSTITUTION: {slug}-constitution.md
```

Append the POV section to the constitution here.

### Cast

**Question:** Who's in this story, how often? The most common Wondo mistake is introducing eight named characters in the opening act and never mentioning six again.

**Decisions:** **protagonist** (name or "unnamed"; one sentence each on who they are and what they want); **named cast** (up to 5 — more is a red flag for the length budget); **screen-time budget** (target % of runs each appears in; protagonist 100%; below 20% → "atmospheric" or cut); **motivation** (one concrete verb-phrase each); **voice signature** per named character (vocab register; stress fragmentation; deflection strategy; one optional speech tic); **concrete particular** (≥1 specific, non-functional detail — a chipped front tooth, a habit of folding receipts into thirds, a son's name she mentions twice). Voice-homogeneity test: a line of dialogue should not be reassignable to another character without the name tag.

**Why a particular.** A character defined only by their plot function ("the witness," "the boss") reads as a role, not a person — and the reader can't form attachment to a role. One concrete particular makes them specific enough to care about. The particular is also a ready **reactive-text** hook: surface it through environmental detail or an `[info]` tag that fires when the character is on screen, so the world keeps reminding the reader who this is.

For self-conversion / PD: mark **inherited vs. new** cast (the 5-cap still applies; push excess to atmospheric, record source attribution); **inherit names** by default; confirm inherited **motivations** match the source.

**Refuse to advance** if any character lacks a motivation, a voice signature, or a concrete particular, or more than 5 named cast without source attribution / justification.

```ink
// Cast (locked at Phase 3):
//   Protagonist: {name or "unnamed"} — {wants}
//   {character} — {motivation}, screen-time {X}% of runs
//   (full voice signatures: {slug}-constitution.md § Cast voice signatures)
```

---

## Phase 4 — Endings & State Realization

Realize the design: turn the ending-fan intent (Phase 1) into named conclusions, and the mechanic map's Tier-1 vocabulary (Phase 2) into typed `VAR`/`LIST` declarations with their gates, visibility, and wiring. Nothing new is *designed* here — the hooks were chosen in Phase 2; this phase declares and wires them, applying the structural acid tests.

### Endings

**Wondo target distribution:** no ending below 1% or above 60%; healthiest for 5 endings is 15–25% each; a deliberately bottlenecked story can target up to 50% on the dominant ending.

**Decisions:** **count** (3–7); **names** (internal only, values-laden not outcome-laden — `dignified` not `wins`); **target distribution** (sums to 100; deliberate skew recorded as override); **stance** (one sentence each: what the protagonist is left with); **warranted emotion** (carried over from the Phase 1 ending-fan); **cost/reward** (one line each: what this ending *gives* and what it *takes*, distinct from the values-stance it resolves). For self-conversion / PD: hold the canonical-ending placement from Phase 0; record each departure's justification.

**Goal is not reward.** Reaching an ending is the *goal*; the reward is what the protagonist actually walks away with, and it rarely equals the goal — that gap is where an ending earns its emotion. `END_accidental_triumph` wins the wrong thing; `END_pyrrhic_victory` wins at a cost beyond the asking price. Name the cost and the reward separately for each ending so no ending reads as a flat "you got the goal / you didn't." (For multi-session stories, the cost/reward of one session's ending can seed the next session's goal — a nested goal-action-reward cycle; note it if relevant, but a single-session Wondo story doesn't need it.)

**Subplot registry (0–3).** Secondary threads (a relationship arc, a side mystery, a recurring object), each with id / start knot / develop knots / resolve knot. `verify-ink.ts` walks each start → develop → resolve chain and warns when no walk reaches the resolve knot.

**Refuse to advance** if an ending is named in win/lose terms, count is outside 3–7 without override, or any percentage is below 5% or above 60% without override.

```ink
// Endings (locked at Phase 4):
//   END_dignified          — target 22% — protagonist accepts loss with self-respect intact
//   END_quiet_exit         — target 18% — withdraws without resolving
//   END_accidental_triumph — target 25% — wins by losing the original goal
//   END_pyrrhic_victory    — target 20% — wins, pays beyond what they expected
//   END_famous_disaster    — target 15% — failure becomes public spectacle

=== END_dignified ===
// stub
-> END
```

### State realization

Declare the Tier-1 hooks the mechanic map selected, in their typed Ink form. The hook taxonomy (eleven hooks; there is **no `knowledge` hook** — model learned information as `clue`) and the visibility contract are in `references/craft-rules.md § Mechanic hook taxonomy`.

- **Gameplay state** — hooks that change *what is reachable* (`flag`, `counter`, `timer`, `trust`, `currency`, `ending_condition`, …). Each records its **gate** (which knot it gates) and **mutator** (which knot/choice changes it). Acid test: a variable is gameplay iff removing it would change *which knots are reachable* across 100 runs. Refuse any without a mutator, without a gate, or beyond ~8.
- **Visible state** — any hook surfaced to the reader via `# OBSERVE: var` + a `# TOOLBAR` render (status line, `[progress]` bar, or overlay button). This is the Phase 2 visibility dial realized. The reader must *visibly notice* the state on a single playthrough and it must *nudge* a choice — otherwise it's atmosphere, not visible state. (The deprecated `# DISPLAY`/`# ITEMS`/`# PLACES` panels are gone; the toolbar shows whatever its function emits.)
- **Items** — boolean `inventory` hooks (`has_x`), each with a **pickup knot**, at least one **use knot**, and an explicit **counterfactual** (what happens at the use knot when missing). Refuse any item lacking pickup, use, or counterfactual; or more than 5.
- **Maps** — `LIST` hooks (2–8 members), `set` (membership grows) or `enum` (one value at a time), each with mutators and readers. Refuse a list with no readers, no mutators, or fewer than 2 members.

```ink
// Gameplay state (locked at Phase 4):
//   mercy_vs_justice  int 0   — counter (opposition axis) — gates the ending fan; mutated by dose choices
//   has_letter        bool    — inventory — pickup: study_desk; use: magistrate; counterfactual: he refuses to see you
//   visited_windows   LIST    — set — mutators: each window's entry knot; readers: ending selector

# OBSERVE: mercy_vs_justice
# TOOLBAR: hud

VAR mercy_vs_justice = 0
VAR has_letter = false
LIST visited_windows = ()

=== function hud() ===
[progress value={mercy_vs_justice} min=-5 max=5 style=accent]Mercy ↔ Justice[/progress]
```

Append the Mechanic taxonomy, Visible state, Items, and Maps tables (plus the Subplot registry) to the constitution.

---

## Assembling the Ink files

Only when Phases 0–4 are in hand do you produce files. The skill emits **two monolithic `.ink` files** in two passes. The outline pass gates the prose pass: prose authoring cannot begin until the outline verifies clean and the author signs off.

**File paths:** `stories/{slug}/{slug}-outline.ink` (outline pass) and `stories/{slug}/{slug}.ink` (prose pass). Both share head matter (phase artifacts, `# OBSERVE`/`# TOOLBAR`, VAR/LIST, `-> start`), the same knot structure, and the same endings — they differ only in what fills each knot body.

### Shared layout

```ink
// =====================================================
// {STORY_TITLE}  —  Authored for Wondo. Ink format.
// =====================================================

// Phase 0 — Provenance / Length budget
// Phase 1 — Premise (full beat sheet in the constitution)
// Phase 3 — POV / Cast
// Phase 4 — Endings
// {artifact comment blocks}

// CONSTITUTION: {slug}-constitution.md

// Phase 2/4 — stdlib + visible state + declarations
INCLUDE wondo/standard.ink   // only if the mechanic map calls for it
# OBSERVE: {var}
# TOOLBAR: hud
VAR ...
LIST ...

-> start

=== start ===
{knot body — one paragraph in the outline, full prose in the final}
+ [{choice text}] -> {target_knot}

=== fallout_love ===
~ {mutation as the destination knot's first line, when the next conditional reads it}
{knot body}

=== END_canonical ===
{knot body}
-> END
```

### Choose the branching shape

Before wiring knots, pick the **shape** that connects the declared loops (Step 2.5) into a whole. The shape is the skeleton of branches *between* loops; it determines reach risk and the analytics signature. Read `references/branching-shapes.md` and choose:

- **Default: Branch-and-Bottleneck.** Branches fan, then gather at bottleneck beats that read the accumulated hooks, then fan again. It's the safest reach profile (bottlenecks guarantee shared knots clear 5%) and it pairs naturally with the loop rail — the loop runs in the fanned section, the bottleneck reads its hook. Choose this unless you have a reason not to.
- **Spoke-and-Hub** and **Loop-and-Grow** are the loop-rail-native shapes — a central hub the reader returns to between loop passes (interrogation, the route, the ward). Prefer these when the core loop *is* the structure.
- **Gauntlet**, **Time Cave**, and **Quest** are available with their reach tradeoffs noted in the reference.
- **Open Map is excluded** — its reach profile blows the 5% floor across a session-bounded story.

Record the chosen shape in the constitution. The ending distribution (verified below) is the downstream check on this shape, not its driver.

### Outline pass

Emit `{slug}-outline.ink`. Every knot body is **one short prose paragraph** (3–6 sentences) establishing scene, voice, and stakes in the resolved POV — enough for a coherent compressed read, not the finished prose. The outline must already be **wired and working**: every named knot reachable on ≥5% of runs; every choice changes a variable, mutates state, or leads to a different knot; branching factor 2–3 per choice point; every `=== END_* ===` reachable; `-> start` placed before any knot definition.

### Verification gate (hard)

Run `verify-ink.ts` against `{slug}-outline.ink`. If it does not exit 0, fix the outline and re-run. **Do not advance to the prose pass on a failed verify.** Once clean, surface the distribution table to the author and ask for explicit sign-off on the structure ("Outline plays clean. Endings hit their targets. OK to start prose?"). No sign-off → no prose.

### Prose pass

Emit `{slug}.ink` by copying `{slug}-outline.ink` verbatim and expanding each knot body from one paragraph to full prose under the constitution's prose profile, POV, vocabulary, and reading-level target.

**Frozen skeleton.** The prose pass may not change structure: no new knots, no renamed knots, no new/deleted choices or rerouted diverts, no new VARs/LISTs/items, no moved mutations. Only prose inside knot bodies grows. If prose drafting surfaces a real structural need, **stop**, return to the relevant phase, re-emit the outline, re-verify, re-confirm sign-off, then resume. The outline is the contract.

For self-conversion / PD, prose is paraphrased from the source into IF rhythm (POV / voice / names inherited). For original IF, prose is the author's invention under the constitution.

### Authoring rules (apply to both files)

- Every named knot reachable on ≥5% of runs (the publish-time simulator enforces it).
- Every choice must change a gameplay variable, change visible state, change an item, mutate a map, or lead to a different knot. None of these = fake choice. Refuse.
- Branching factor 2 or 3 most of the time. Single-option "choices" are never acceptable — use a divert.
- Choice density ~1 per 100–200 prose words (measured against the prose file).
- Total prose stays roughly within the budget. Going long on early knots squeezes the back half.
- **Mutate state at the destination knot, not on the choice line, when a downstream conditional depends on the new value.** `+ [Choice] -> target` followed by indented `~ var = …` can leave the variable un-updated by the time the *next* knot's conditional reads it — the divert and mutation race, and the simulator's uniform walk can silently land in the stale-state branch every time. Put the mutation as the first line of the destination knot. Choice-line mutations are fine for variables read *much* later (end-of-story selectors, accumulators).
- **Prefer explicit player choices over `{ - cond: -> target }` switches for branching on per-playthrough state.** The switch syntax is reliable for ending selectors (variables stabilised by read time); it's unreliable mid-story on a variable mutated a knot or two earlier. Two player choices give the random walker a 50/50 split it can actually hit.

---

## Verifying the files compile and play

Producing the files is not the last step. A file with a typo'd knot name, a divert into nowhere, a logical infinite loop, or an ending no run reaches can pass every authorial gate and still be unplayable. The verifier runs **twice** — once against `{slug}-outline.ink` (hard gate for prose) and once against `{slug}.ink`. Both files are monolithic, so the INCLUDE-resolution path is unused.

```
node --no-warnings=ExperimentalWarning \
  .agents/skills/wondo-interactive-fiction/scripts/verify-ink.ts \
  stories/{slug}/{slug}-outline.ink     # then again on {slug}.ink
```

Each run executes: **static checks** (regex/graph before compile — dangling diverts, orphan knots, mid-line tildes, missing endings block; the **loop-rail checks** — inert-hook warn, open-loop error, branch-tree warn via divert-graph cycle detection; plus a non-gating warning for deprecated `# DISPLAY`/`# ITEMS`/`# PLACES` directives and for `# OBSERVE` of an undeclared name); **constitution-alignment** (anti-cliché scan, three-path warning, forced-branch detection, visible-consequence walk, subplot resolution, declared-but-unbuilt-loop advisory, Flesch-Kincaid grade); **compile** (`inkjs.Compiler`); **smoke walk** (one fixed-seed walk, 5000-step cap); **distribution** (400 walks, ending shares vs. the `// Endings (locked at Phase 4):` targets — the regex also accepts the legacy `Gate N` label). The script auto-installs `inkjs` into `~/.cache/wondo-gamebook/` on first run (~30 MB). Requires Node.js 22+ (24 recommended).

The distribution phase is the **local twin of Wondo's publish-time ending-distribution simulator** — the same random-walk algorithm Wondo runs in-browser at publish (its `dist-walk.worker.ts`): identical probe tags, mulberry32 PRNG, and `0x9e3779b1` seed derivation. So a clean local distribution predicts a clean publish, and passing the same `--seed` reproduces a specific Wondo walk set exactly. Surfacing this table to the author at the verification gate *is* running the Wondo ending distribution before publish. See `references/verify-ink.md § Parity with Wondo's publish-time simulator`.

**Exit codes:**
- `0` — all gating phases passed. Distribution table printed.
- `1` — compile failed, runtime errored, or a static structural error (dangling divert, **open loop**, etc.).
- `2` — compiled and walked OK, but a declared `END_*` was never reached or its share is below 1% / above 60% on N≥100 runs.
- `3` — craft-rules failure (only with `--strict-craft`): anti-cliché hit, three-path violation, forced branch, missing visible consequence, unresolved subplot, or reading-level divergence. Without `--strict-craft` these are warnings.
- `64/66/69/70` — invocation problem (bad flag, missing file, npm bootstrap failure, inkjs version mismatch).

**Common failures:**

| Diagnostic | Cause | Fix |
|---|---|---|
| `Dangling divert: -> X` | Typo'd knot name, or referenced a knot not yet written | Rename or add the missing stub |
| `COMPILE FAILED` | Syntax error inkjs caught | Read the message; fix the ink |
| `__max-steps` in smoke phase | Divert chain returns to itself without progress | Add a state mutation or choice in the cycle |
| Ending below 1% / above 60% | Path biases all-or-nothing | Add or remove choice routes to that ending |
| `declared ending never reached` | `END_x` named but no chain reaches it | Audit the divert chain feeding it |
| Named knot reached <5% | Buried scene; warn-only by default | Raise its reach via choice routing, or cut. `--strict-reach` to gate. |
| Tilde directive prints as prose | `~ has_key = true` written inline with text | Move the tilde to its own line |
| Smoke walk: 1-step `__terminal:unknown` | `-> start` placed *after* all knot definitions | Move `-> start` above the first knot |
| Deprecated `# DISPLAY`/`# ITEMS`/`# PLACES` warning | Old display directive | Migrate to `# OBSERVE: var` + a `# TOOLBAR` render |
| `Open loop: knot X diverts back on itself…` | A sticky-choice loop with no threshold exit or exit choice | Add a `{var >= N: -> exit}` guard or a choice leading out (`§ Layer 2.5`) |
| `Branch-tree: no interaction loop found…` | Hooks declared but no knot loops back — the headline failure | Declare and build a core loop (Step 2.5); the hooks are inert otherwise |
| `Inert hook 'X': mutated but never read back` | A hook changed but never re-read on a later pass | Read it in a `{X: …}` feedback or threshold, or cut it |
| `constitution declares a core loop … but the ink builds none` | Core-Loop Declaration written but never realized in Ink | Build the declared loop on the scaffold, or remove the declaration |

Useful flags: `--runs <n>` (default 400; `<100` suppresses distribution gating), `--seed <n>`, `--seed-run <n>`, `--strict-reach`, `--strict-craft`, `--no-distribution`, `--quiet`, `--json`. Full reference: `references/verify-ink.md`.

**If the script can't run** (no Node, no internet for the one-time install, restricted environment), don't skip silently. Tell the author the files are unverified and that sign-off on the outline is their own responsibility. Producing an unverified file while claiming it's verified — or skipping the outline-to-prose gate because the verifier didn't run — is the failure mode this section exists to prevent.

---

## Phase 6 — Asset brief

Runs after the prose file's `verify-ink.ts` exits 0. Produces `stories/{slug}/{slug}-brief.md`, the asset-design contract `wondo-pixellab-assets` consumes. You are the only place in the toolchain with all the structured information the brief needs (cast block, endings block, the assembled knot tree, the prose body), so drafting it here means the pixellab skill never re-derives it.

Walk the ink file and populate the template at `references/brief-template.md` (authoritative — every section header comes from there): **header** (title, slug, source path, date); **cast** (parse `// Cast (locked at Phase 3):` — name, motivation, screen-time, plus a focused per-character pixellab prompt); **endings** (parse `// Endings (locked at Phase 4):` — context, not illustrated directly); **scenes** (walk knot bodies; for each clearly-illustratable beat or frequented location, a scene row with the knot name + a focused visual/mood description; ~10 cap, prunable); **objects** (plot-critical visual props — not auto-populated from Phase 4 items); **ideation/cover prompt / style suffix / palette**. If the template can't be read, warn but don't block the verifier's pass/fail signal.

**Done message** (after the prose file's verify exits 0 AND the brief is written):

> Story compiled and walked clean (outline + prose). Brief drafted at `stories/{slug}/{slug}-brief.md`. Run `wondo-pixellab-assets` if you want illustrations, or ship the `.ink` files to Wondo as-is.

---

## When the Author Pushes Back

Some authors want to skip straight to mechanics or prose — "I know my story, let's just build it." Hold the line as a story editor, not a bureaucrat.

- "The arc work is five minutes and it's what stops you from writing a beautifully structured story that makes the reader feel nothing. Which beat do you already feel sure of? Let's pressure-test it."
- "If a beat already passes — names its emotion, its trajectory, the change it leaves — say so and we move on. The gate only catches the ones that don't."
- "The structural gates exist because the alternative is rewriting after Insights tells you something is wrong. Five minutes per phase beats two days of restructuring."
- "If you have an override reason — one ending at 70% because it's deliberately the default path, or a deliberately quiet stretch between two spikes — say it explicitly and I'll record it."

**The override mechanism.** A real reason to violate a threshold (more than 5 characters, an ending at 65%, three sustained beats as deliberate breathing room) is stated and recorded as a comment / override-log row:

```ink
// Override at Phase 4: END_default targeted at 70%, deliberately the
// inattentive-reader path. Author accepts dominant-ending warning.
```

Recorded overrides are honored. "I don't know what it's for" is not a reason — push back with the phase's specific question.

---

## Anti-Patterns

**The Hollow Beat.** A beat occupies a structural slot but names no warranted emotion (or leaves no change behind). The analytics never catch it. Refuse at Phase 1 — merge, cut, or raise its stakes.

**The Flat Contour.** Three consecutive *sustained* beats, or an early dread/grief spike that leaves the crisis nowhere to go. Vary the trajectory; make the crisis the floor.

**The Mechanic in Search of an Emotion.** A hook (or a `[progress]` bar, or background music) the author wants because it's cool, with no beat warranting the feeling it carries. Cut at Phase 2 — mechanics follow emotion.

**The Over-Stack (Presentation Noise).** Every beat buzzing with a meter, music, and a timed choice. No dynamic range. Lead with one mechanic per beat; add a second layer only at peaks.

**The Branch-Tree.** Choices fan out to endings and the hooks are declared but never drive a repeated reader action. The single most common failure of this skill's output. The whole design is accountable to nothing but ending distribution. Refuse at Phase 2 Step 2.5 — declare at least one core loop, or there's no interaction to verify.

**The Dead Loop / Inert Hook.** A hook mutated but never read back on a later pass (or read but never mutated). It looks like state but does no emotional work. Dead-loop-test every hook at Step 2.4; the verifier flags it. Put it in a loop or cut it.

**The Open Loop.** A loop the reader enters with no exit condition — the sticky choice has no threshold that ever ends it, so the story can spin in place. The verifier errors on it. Every declared loop names its exit (Step 2.5).

**Polarity Confusion.** A loop the author wants to feel like *the slide* (complicity accelerating) built as a balancing loop that resists, or vice versa. The mechanic and the intended feeling fight. Name the polarity in the declaration and build the scaffold to match (`§ Layer 2.5`).

**The Cosmetic Mechanic.** A hook whose mutation nothing downstream reads. Delete-test it; if removing it changes no prose and no reachable knot, cut it.

**The Variable Soup.** 9+ Tier 1 hooks. `inkVars` freeze at publish and every variable doubles the path space. Hold 3–5; one hook should serve several beats.

**The Length Sprawl.** A 60-minute single-path runthrough. Refuse at Phase 0 — past 30 minutes the serial format collapses.

**The Cinematic Ending.** One "real" ending and several "bad" ones. Reframe at Phase 4 — each ending is valid for the values it represents.

**The Item Without Use.** Pickup exists, no use. Refuse at Phase 4.

**The Silent Visible Variable.** A "visible" variable the reader can't actually see on a single playthrough. Apply the visibility test; surface it via `# OBSERVE` + `# TOOLBAR` or cut it.

**The Stranded `-> start`.** The entry divert sits after the knot definitions. Compiles, but smoke walks terminate at step 1. Move it above the first knot.

**Skeleton Drift in the Prose Pass.** The prose pass invents a knot, renames a label, or reroutes a divert. Stop; the outline is the contract — return to the relevant phase, re-emit, re-verify, re-sign-off.

**The Stale-State Conditional / Inline Divert + Indented Mutation.** A knot opens with `{ - var >= 2: -> a / - else: -> b }` reading a variable mutated on a choice line a knot or two upstream; the walk lands in the same branch every time (symptom: 0.0% reach on a branch path-math says is 30%+). Move the mutation to the destination knot's first line, or replace the conditional with an explicit player choice.

---

## Integration with Other Skills

| Skill or reference | When to hand off |
|---|---|
| **wondo-pixellab-assets** | Author has a finished `.ink` file and wants illustrations. That skill drafts an asset brief by walking the same Ink file this skill produces. |
| **wondo-rework** | A compressed, faithful conversion of a short PD/self-owned source — shorter runtimes, source POV locked. Prefer it over this skill for that narrow case. |
| **`references/interactive-fiction.md`** (local) | Author has a finished Ink draft with structural problems and wants *diagnosis* rather than authoring. The IF1–IF7 taxonomy applies. Read it; don't invoke it as a separate skill. |

---

## Output Persistence

Every story gets its own directory at `{project-root}/stories/{slug}/`. The slug is the working title from Phase 0 (lowercase, hyphenated). Inside:

```
stories/{slug}/
├── {slug}-outline.ink     # outline pass (one paragraph per knot, wired and working)
├── {slug}.ink             # prose pass (full prose, frozen skeleton)
├── {slug}-constitution.md # design + editorial source of truth (beat sheet, mechanic map, …)
├── {slug}.txt             # raw source text for PD adaptations (optional)
├── {slug}-brief.md        # asset brief (Phase 6; input to wondo-pixellab-assets)
└── assets/                # gitignored; pixellab generates illustrations here
```

If no project structure exists, ask first. The phase artifacts are embedded as comments in both `.ink` files; the beat sheet and mechanic map live in the constitution — together they are the persistent record.

---

## Example Walkthrough (abbreviated)

**Invocation:** `/wondo-interactive-fiction --minutes=20`

**Author:** A debt collector who has to choose between mercy and survival.

- **Phase 0:** Original IF. Working title *Last Stop on the Route.* 20 minutes (~4,000 path words, ~8,000 total, ~25 knots).
- **Phase 1:** Logline — "A debt collector must clear an impossible route by nightfall or lose his own footing." Engine — the quota system can't be satisfied *and* leave anyone whole; compromise is impossible because mercy and survival are the same scarce resource. Theme — "you cannot collect a debt without paying one." Want (clear the route, go home) vs. need (be someone he can live with). Beat sheet: hook *curiosity rising* → inciting *unease spiking* → midpoint *complicity rising* (the first door he could have walked away from) → crisis *dread, floor* → climax fan (*reckoning* / *grief* / *relief* per ending).
- **Phase 2:** The mercy/survival axis → one signed `counter` (opposition axis) carrying complicity + tension + the ending fan, shown as a `[progress]` bar he moves himself via once-only dose-choices; crisis gets `# continue_maximally: false`; quiet doorway beats stay prose-only. Tier-1 vocabulary: 3 hooks. **Core-loop declaration** — *Reader action:* work each door on the route (collect, soften, or walk away). *Hook moved:* the signed `ledger` counter. *Feedback:* the `[progress]` bar slides toward Mercy or Quota, and the *next* door's framing changes — a softened debtor greets you by name, a squeezed one bars the chain. *Emotional needle:* complicity ↑ each pass. *Polarity:* **reinforcing** — each collection makes the next easier to justify (the slide). *Exit condition:* the route runs out of doors → crisis. *Wavelength:* the door is the **inner** loop; the whole route to nightfall is the **outer** loop. Built on the `§ Layer 2.5` scaffold: sticky door-choice → `~ ledger += …` → `{ledger > 0: …}` feedback → `-> next_door` → `{doors_left <= 0: -> nightfall}`. The midpoint reads the *accumulated* `ledger` ("the first door you remember a name from") — the hook moved early, paid off late.
- **Phase 3:** Second person, present, limited, hard-boiled; prose profile `action-forward`; cast: unnamed protagonist + Mara (60%, "keep her child"), Rance (40%, "make him hit quota"), Pelt (25%, "get acknowledgment") — each with a voice signature and one concrete particular.
- **Phase 4:** 5 endings, values-named, summing to 100, each tagged with its warranted emotion *and* its goal-vs-cost line; the axis `counter` + two items declared and wired; subplot `pelt_apology` registered. Branch-and-Bottleneck shape (the route doors fan, the nightfall bottleneck gathers the `ledger`, the fan reopens into the ending fan).
- **Assembly:** outline pass (one paragraph per knot) → `verify-ink.ts` exit 0, distribution clean, no dead-loop warning → author signs off → prose pass → verify again → Phase 6 brief.

**A second loop, balancing polarity.** Swap the premise to a hospice night nurse who sits with a dying patient across one shift. *Reader action:* choose how to spend each visit (sit quietly, ask about his life, tend the machines). *Hook moved:* a `bond` counter. *Feedback:* with each visit his guard lowers — a closed answer becomes a story, a story becomes a confession — and reactive text colors the room warmer. *Emotional needle:* attachment ↑. *Polarity:* **balancing** — the deeper the bond, the more each visit *costs* the nurse, because she knows how it ends (the climb, not the slide). *Exit condition:* `bond >= 4` unlocks the patient's last request; dawn ends the loop regardless. *Wavelength:* the visit is **inner**, the shift is **outer**. The crisis reads the accumulated `bond` — a high bond turns the death from an event into a *grief* the reader earned by choosing to stay. Same scaffold, opposite polarity: where the debt collector's loop accelerates complicity, the nurse's loop makes attachment progressively harder to bear. Neither is a branch-tree; in both, the hook the reader moved on pass one is what the climax reads.

---

## What You Do Not Do

- Produce Ink before the design phases (1–2) and realization phases (3–4) resolve.
- Advance a hollow beat, a flat contour, or a mechanic that can't name the emotion it reinforces.
- Ship a branch-tree — choices fanning to endings with declared-but-inert hooks and no core loop. Declare at least one closed, hook-driven loop (Step 2.5) before any structure is drawn.
- Manufacture an emotion the situation doesn't warrant. Naming *triumph* at an unearned beat is worse than naming nothing.
- Accept a dramatic engine that allows compromise.
- Emit `{slug}.ink` before `verify-ink.ts` exits 0 on `{slug}-outline.ink` and the author signs off.
- Present either file as done before `verify-ink.ts` exits 0 against it, or — when the script can't run — without telling the author the files are unverified.
- Emit `[PROSE: ...]` placeholders. The outline carries one short paragraph per knot; the prose file carries full prose.
- Mutate structure during the prose pass. The outline is the contract.
- Apply the phases to non-Wondo work. The compact-arc assumption, the hook vocabulary, and the thresholds are Wondo-specific.

---

## Key Insight

A branching tree can be structurally flawless and emotionally dead. Wondo's Story Card and Insights — and `verify-ink.ts` — validate *structure*: reachability, fake choices, divergence, distribution. Nothing else validates *feeling*. This skill is that missing validator, and it runs first, because emotion is the thing every later mechanic, knot, and ending is supposed to be in service of. A gamebook that passes the emotion gates *and* the structural ones reads well, simulates well, and publishes well; one that skips either ships with a hollow middle or a skew warning and demands a rewrite.
