# Branching shapes (assembly)

The macro-shape is the skeleton of branches *between* the loops the reader runs. Phase 2 declared the loops (Step 2.5); this reference is read at assembly, when you wire the knots that connect them. Naming the shape up front turns the analytics rubric into a *consequence of a structural choice* rather than a target you hit by trial and error.

The vocabulary is Sam Kabo Ashwell's "Standard Patterns in Choice-Based Games" (via *Story Mode*, Ch 4). The one craft note that matters most for Wondo: **force choices back through major turning points** so the story keeps a spine and doesn't expand exponentially. A session-bounded story (10–30 min) cannot afford an exponential tree — every branch you don't gather back is prose almost no run will read, which is the reach-floor failure.

---

## The rubric is a description of a shape

The skill's analytics bands aren't arbitrary; they *describe a healthy Branch-and-Bottleneck or Spoke-and-Hub*:

- **Reach floor ≥5%** — every named knot reached on ≥5% of runs.
- **Ending distribution 5–60%** — no ending starves or dominates.
- **Divergence 0.45–0.84** — runs differ from each other, but not totally.
- **Branching factor 2.0–3.5** — choices fan, but not into a bush.

Pick the shape whose natural signature *is* these numbers, and the rubric falls out. Pick a shape that fights them (Open Map) and you spend the back half of assembly fighting reach warnings.

---

## The shapes

| Shape | Description | Analytics signature | Reach-floor risk | Use for |
|---|---|---|---|---|
| **Branch-and-Bottleneck** *(default)* | Branches fan, then funnel back through shared turning points, then fan again. The *True Colors* model. | Reach floor naturally high (bottlenecks are shared by ~all runs); divergence mid-band; ending distribution even. | **Low** — bottlenecks guarantee shared knots clear 5%. | Almost any session-bounded Wondo story. The house structure. |
| **Spoke-and-Hub** | A central node the reader returns to between explorations; spokes are optional excursions. | Hub reach ≈100%; spoke reach depends on choice routing; divergence mid-to-high. | **Low–medium** — the hub is safe; rarely-chosen spokes can dip below 5%. | The loop-rail-native shape. Pairs with the interrogation-hub / insight-set recipes. |
| **Loop-and-Grow** | The reader re-encounters the same options; each pass unlocks new possibilities as state grows. | Like Spoke-and-Hub but the spokes *change* across passes; high replay-feel; divergence high. | **Low–medium** — same as Spoke-and-Hub; the growing state must actually gate new content. | The other loop-rail-native shape. **Requires hooks** — without a counter/clue/trust changing across passes there's nothing to grow, and it degenerates into a plain Spoke-and-Hub. |
| **Gauntlet** | Mostly linear; choices are short side-loops or failure-and-backtrack. | High reach (one spine); low divergence; ending distribution skews to one dominant end. | **Low** reach, but **low divergence** risks the 0.45 floor and a dominant-ending warning. | Tightly-authored, suspense-forward pieces where the spine is the point. Record a divergence override if needed. |
| **Quest** | Travel between locations, local branching at each, converging toward a goal. | Mid reach; divergence depends on how many locations every run visits. | **Medium** — locations off the common path dip below 5%. | Journey/exploration premises. Gather locations into bottlenecks to protect reach. |
| **Time Cave** | A pure exponential tree — every choice forks permanently, no funnelling back. | Reach collapses fast; most leaves below 5%; divergence maxed. | **High** — most knots starve. | A short *Time Cave* is really a Branch-and-Bottleneck with very early gathering. Treat the unbounded form as the failure to avoid. |
| **Open Map** | Sandbox; the reader roams freely with no imposed spine. | Reach scattered; divergence maxed; no stable ending distribution. | **Severe** — antithetical to a reach-floor-bounded session story. | **Excluded.** Named only so you can recognize and refuse it. |

---

## Choosing

1. **Default to Branch-and-Bottleneck.** Use the five load-bearing inflection points (hook, inciting, midpoint, crisis, climax — Phase 1 Step 1.2) *as* the bottlenecks. Branches live between them and gather at each. This is the only shape that reliably keeps every knot above the reach floor in a session-bounded story while still honoring meaningful choice. Choose it unless you have a reason not to.

2. **Choose Spoke-and-Hub or Loop-and-Grow when the core loop *is* the structure.** If Step 2.5 declared a hub loop — an interrogation, a route of doors, a ward you return to — the hub is the structure and the bottlenecks are degenerate (one hub). The cleanest Ink expression uses **stitches** as the spokes (`= ask_about_X`, `= ask_about_Y`) with a gather returning to the stitch selector; the threshold exit hands off to the next bottleneck. Loop-and-Grow is the variant where the spokes *change* as state grows — pick it when re-perception or unlocking is the point, and make sure a hook actually gates the new content.

3. **Gauntlet, Quest, Time Cave are available with their tradeoffs.** Use them when the premise genuinely calls for a spine, a journey, or a tightly-gathered fork — and record the divergence/reach override the signature implies.

4. **Refuse Open Map.** Its reach profile blows the 5% floor across a session-bounded story. If the author wants sandbox freedom, the honest compression is a Spoke-and-Hub with a bounded spoke set.

Record the chosen shape in the constitution (Mechanic-map section, alongside the Core-Loop Declaration). The ending distribution the verifier checks is the **downstream check** on this shape, not its driver — a healthy shape produces a healthy distribution; chasing the distribution without a shape produces a branch-tree that happens to hit the bands and still feels like nothing.

---

## Relationship to the loop rail

Shapes and loops are different axes. The **loop** (Step 2.5) is what the reader *does repeatedly* and how each pass feels different; the **shape** is how the branches *between* and *around* those loops are wired. Spoke-and-Hub and Loop-and-Grow are the shapes whose structure *is* a loop, so they pair most directly with the rail. Branch-and-Bottleneck *contains* loops: the loop runs in a fanned section, and the next bottleneck reads its accumulated hook. Either way, the hook the reader moved inside the loop is what a later bottleneck or ending selector reads — that read is what makes the loop matter, and what the verifier's loop-rail checks (`references/verify-ink.md § Loop-rail checks`) confirm is present.
