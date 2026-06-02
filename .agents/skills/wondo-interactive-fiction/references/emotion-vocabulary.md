# Emotion Vocabulary (Phase 1)

A controlled vocabulary for naming what a beat should make the reader *feel* and how that feeling *moves*. Phase 1 uses it to validate beats; Phase 2 maps these same terms to Ink mechanics. Using a shared vocabulary across both phases is what lets emotion drive mechanic choice rather than the author reaching for whatever hook is handy.

This is deliberately small. A controlled vocabulary forces precision — "the reader feels *bad*" is not a design decision; "the reader feels *complicity*, rising" is. If a beat's feeling genuinely isn't in this list, name the closest term and note the nuance; don't invent a parallel taxonomy.

---

## Part A — Emotions

Sixteen emotions in four families. Each entry gives the feeling, the narrative situation that warrants it, and the kind of beat it typically attaches to. "Warranted" always means the situation earns the feeling — naming an emotion the situation hasn't earned is the hollow-beat failure Phase 1 exists to catch.

### Family 1 — Anticipatory (forward-leaning, about what's coming)

| Emotion | Warranted when… | Typical beat |
|---|---|---|
| **curiosity** | something is withheld and the reader wants to know | hook, a discovered clue |
| **unease** | something is subtly wrong but unnamed | hook→inciting transition, foreshadow |
| **dread** | a bad outcome is visible and approaching | rising middle, pre-crisis |
| **hope** | a good outcome becomes newly possible | post-midpoint lift, an ally arrives |

### Family 2 — Pressure (the feeling of the walls moving)

| Emotion | Warranted when… | Typical beat |
|---|---|---|
| **urgency** | time or options are visibly running out | ticking-clock sequences, escape |
| **tension** | two forces are balanced and could tip either way | confrontation, negotiation, standoff |
| **suspense** | an outcome is pending and the reader can't resolve it | cliffhanger, a choice with hidden consequence |
| **panic** | control is lost; the situation outruns the protagonist | the floor dropping out, a plan failing |

### Family 3 — Moral / relational (about the protagonist's standing and bonds)

| Emotion | Warranted when… | Typical beat |
|---|---|---|
| **complicity** | the reader's own choice implicates them | a morally costly choice, crossing a line |
| **trust / betrayal** | a bond strengthens or breaks | ally beats, reveals of loyalty or treachery |
| **guilt** | a past choice's cost comes due | consequence beats, the bill arriving |
| **attachment** | the reader has come to care for someone | shared quiet beats with a companion |

### Family 4 — Resolution (the discharge of accumulated feeling)

| Emotion | Warranted when… | Typical beat |
|---|---|---|
| **grief** | something cared-for is lost | a death, a sacrifice, a door closing forever |
| **triumph** | a hard-won goal is achieved | climax (success ending) |
| **relief** | sustained tension finally discharges | escape completed, threat passes |
| **reckoning** | the reader understands the whole, at last | climax revelation, the riddle resolving |

**Note on "complicity" and "reckoning."** These two are the emotions interactive fiction can produce that linear fiction struggles to. *Complicity* requires the reader to have *chosen* — it's the emotional payoff of meaningful choice. *Reckoning* is the riddle-resolved click of understanding the whole. Both are high-value Wondo targets; when a beat warrants either, flag it — Phase 2 has specific mechanics for them.

**Note on preferred polarity.** When an emotion is carried by a *loop* (Phase 2), its **polarity** — reinforcing (accelerating) vs. balancing (resisting) — is part of the feeling, not just the mechanic. Some emotions lean one way:

- **dread** and **complicity** lean **reinforcing** when you want *the slide* — each pass makes the next easier, the snowball; flip to **balancing** for *the climb*, when complicity should be fought against.
- **urgency**, **tension**, and **panic** lean **balancing** — the loop resists, each step costs more, the walls tighten.
- **hope** and **triumph** lean **reinforcing** — momentum that feeds itself.

Polarity is defined once in `references/emotion-mechanic-map.md § Part 0`; this is just the Phase-1 hint that the *same* emotion can point either way, and naming which is part of warranting it.

---

## Part B — Trajectories

How the emotion *moves* across and within beats. Trajectory matters more than the raw emotion for mechanic selection, because trajectory describes *shape over time*, and Ink mechanics are fundamentally about state over time. Phase 2 maps trajectory to mechanic shape almost directly.

| Trajectory | Shape | What it feels like | Implied mechanic shape (Phase 2 preview) |
|---|---|---|---|
| **rising** | ▁▂▃▅ | a feeling that builds beat over beat | an **accumulator** — a counter/meter that climbs (`counter`, `trust`, `bond`) |
| **falling** | ▅▃▂▁ | a feeling that drains away | a depleting resource (`currency`, `timer`, a counter ticking down) |
| **spiking** | ▁▁█▁ | a sudden sharp jolt, then return | a **one-shot reveal** — a `flag` flip or once-only conditional text |
| **sustained** | ▃▃▃▃ | a held mood that colors a stretch | **reactive text** — `{state: …}` coloring prose across knots |
| **inverting** | ▅▁ → flips meaning | a feeling reframed into its opposite | a **re-perception** mechanic — same scene re-read after a `clue`/comprehension flag |
| **releasing** | █▁ | accumulated tension discharging at once | a **gated payoff** — an `ending_condition` or threshold read that fires after a long build |

**Reading the trajectory column for validation.** A healthy compact arc shows trajectory *variety*: rising builds, punctuated by spikes, with sustained stretches as breathing room, an inversion at the midpoint or climax, and a release at the end. The validation failures Phase 1 watches for are mostly trajectory failures:

- **Flat middle** = too many consecutive *sustained* beats.
- **Early peak** = a *spike* to maximum dread before the crisis, leaving the crisis nowhere to go.
- **No release** = a story that builds and builds and ends without discharge reads as exhausting, not satisfying. (Unless the held tension is the deliberate point — a recorded override.)

---

## How Phase 1 uses this file

For each beat, Step 1.3 names one **emotion** (Part A) and one **trajectory** (Part B). The combination is the beat's emotional fingerprint. Two beats can share an emotion but differ in trajectory — *dread, rising* (the walls closing in) is a different design problem than *dread, spiking* (a jump scare) — and Phase 2 will give them different mechanics. That's the whole point of separating the two axes.
