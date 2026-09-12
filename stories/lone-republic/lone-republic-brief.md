# Lone Republic — Asset Brief

Story slug: `lone-republic`
Source: `stories/lone-republic/lone-republic.ink`
Generated: 2026-06-02

Adapted from *Lone Star Planet* (a.k.a. *A Planet for Texans*) by H. Beam Piper & John J. McGuire — relocated to a climate-collapse Earth frontier.

> **This is a draft.** Phase 0 walks the story and proposes assets; the user is the final editor before the pixellab pipeline runs. References columns obey the hard 4-entry API cap; sizes are locked per phase.

## Style bible

### Prompt suffix (append to every description)
> sun-blasted climate-collapse frontier, dust-belt western, adobe and salvaged steel, harsh noon glare and hard blue shade, salt-pan haze, weathered and sun-bleached, pixel art, hard pixels, dithered shading

### Color palette (informational)
- Primary: `#C9A26B` (dust ochre / salt-pan glare)
- Accent 1: `#A6402D` (oxidized rust red — water tower, dried blood, hardpan)
- Accent 2: `#3E4A63` (faded indigo — the hand-stitched Republic flag, deep shade)
- Background: `#E8D6B8` (bleached salt-white sky at noon)

## Cast (Phase 1)

| # | Character | Endpoint | Size | Appears in scenes | Prompt |
|---|---|---|---|---|---|
| 02 | The Envoy (unnamed "I" / Stephen Silk) | /create-image-pixen (no_background=true) | 512×512 | 31, 32, 33, 34, 35, 36, 37 | A lean, fastidious diplomat conspicuously overdressed for the frontier — a buttoned coastal Compact coat with a high collar, soft hands, no sidearm, posture composed and faintly out of place against dust. Wary, observing, never quite belonging. Style suffix. |
| 03 | Hoddy "Switch" Vane | /create-image-pixen (no_background=true) | 512×512 | 31, 34 | A weathered, sun-creased frontier minder, lean and unhurried, dust-colored work clothes, wide-brimmed hat shading squinting eyes, a sidearm worn like an old habit, jaw working on something he's chewing. Economy of motion. Style suffix. |
| 04 | A.J. Cordray | /create-image-pixen (no_background=true) | 512×512 | 34, 36, 37 | An old patrician-frontier statesman, tall and courtly, silver-haired, a long dust-pale coat, broad-brimmed hat held or set aside, a glass of amber in one hand; bearing of an orator who has buried men and means it. Style suffix. |
| 05 | Gale Cordray | /create-image-pixen (no_background=true) | 512×512 | 34, 36, 37 | A sharp, practical young frontier woman, hard-set jaw, plain work clothes built for heat and labor, a sidearm worn for use not show, hands that know weapons and water-rigs; cool, level, unimpressed gaze. Style suffix. |
| 06 | Senator Roy Pace | /create-image-pixen (no_background=true) | 512×512 | 34, 35 | A glad-handing frontier politician, soft and well-fed against the lean townsfolk, a too-clean pale suit, a folksy practiced smile that never reaches the eyes, one hand always reaching to clasp a shoulder. Oily warmth. Style suffix. |
| 07 | Envoy Sarn (the Combine) | /create-image-pixen (no_background=true) | 512×512 | 34, 36 | A cold corporate emissary, immaculate dark Combine attire wholly untouched by dust, smooth unreadable composure, a thin courteous smile, a slim contract case at hand; the only clean figure in a dirty country. Style suffix. |

## Places (Phase 2)

| # | Place | Endpoint | Size | Appears in scenes | Prompt |
|---|---|---|---|---|---|
| 11 | The town square + Recall platform | /create-image-pixen (no_background=true) | 512×512 | 33, 36, 37 | An isolated transparent reference of a low stone platform at the center of a dusty frontier square — bleached steps, worn flat stone, surrounding adobe facades implied at the edges; a place mistaken for a bandstand that is in fact a place of lawful execution. Style suffix. |
| 12 | The board reception hall (interior) | /create-image-pixen (no_background=true) | 512×512 | 34 | An isolated transparent reference of a frontier reception interior at night — plank floors, salvaged-steel beams, lamplight pools, corner tables with glasses of amber, a room built for low deals and quiet reckonings. Style suffix. |
| 13 | The Republic main street (exterior) | /create-image-pixen (no_background=true) | 512×512 | 31, 32 | An isolated transparent reference of a dust-belt frontier street — adobe and salvaged-steel buildings, a rust-colored water tower, a hand-stitched sun-faded indigo flag on a low building with an uneven stitched emblem (no legible text), shade rationed against hard noon light. Style suffix. |
| 14 | The salt-pan frontier (dust-port) | /create-image-pixen (no_background=true) | 512×512 | 31, 35 | An isolated transparent reference of a drowned-flat climate-collapse landscape — cracked salt-pan stretching to a bleached horizon, the wing of a parked flyer, a dust-caked runabout, ruined waterlines where floods rose and fell. Desolate, lethal, wide. Style suffix. |

**Cap: 4 places.** Pace's side room (scene 35) and the assay-office roofline (scene 36) composite from these references plus prose, rather than getting their own asset.

## Items (Phase 3)

| # | Item | Endpoint | Size | Appears in scenes | Prompt |
|---|---|---|---|---|---|
| 21 | The Bill of Account / accreditation ledger | /create-image-pixen (no_background=true) | 512×512 | 32, 33 | A heavy frontier ledger open on a plank desk, a blunt finger's worth of clause underlined, an official accreditation seal half-visible; the document that turns immunity into a death warrant (no legible text — convey through seal, ruled columns, weight). Style suffix. |
| 22 | The Recall sidearm | /create-image-pixen (no_background=true) | 512×512 | 33, 36 | A worn, well-kept frontier revolver resting on weathered stone, plain and purposeful, the instrument of lawful Recall — no ornament, only use. Style suffix. |
| 23 | The Combine ledger (incriminating) | /create-image-pixen (no_background=true) | 512×512 | 35 | A ledger with stark corporate Combine letterhead-styling (ornament and rule only, no legible text), a column of figures, a date inked beside a name, half-slid under a rolled survey map — the proof the predecessor was murdered, not Recalled. Style suffix. |

## Cover (Phase 4)

| # | Asset | Endpoint | Size | references (≤4, each with usage_description) | Prompt |
|---|---|---|---|---|---|
| 31 | Cover | /generate-image-v2 | 512×512 | #02 (use this person — the Envoy), #11 (use this place as the setting — the square + Recall platform) | The overdressed Compact envoy stands small before the low stone Recall platform in a dust-belt square at harsh noon, the town implied watching at the edges. A diplomat who does not yet understand he is on the board. 3 seed variants → user approves one. |

## Scenes (Phase 5)

| # | Scene | Endpoint | Size | references (≤4, each with usage_description) | Prompt |
|---|---|---|---|---|---|
| 41 | `arrival_briefing` — the dust-port meeting | /generate-image-v2 | 512×512 | #02 (use this person — the Envoy), #03 (use this person — Hoddy), #14 (use this place as the setting — the salt-pan/dust-port) | Hoddy waits in the blue shade of a flyer's wing, chewing, unimpressed, as the fastidious envoy climbs down into the dust beside a battered runabout. The frontier sizes up the visitor. |
| 42 | `the_leash_land` — immunity voids (banner beat) | /generate-image-v2 | 512×512 | #02 (use this person — the Envoy), #21 (use this object — the Bill of Account ledger), #31 (use this color palette) | The envoy reads the clause that puts him on the rolls as an officeholder — and therefore under the Recall — his composure cracking over the open ledger. The runtime overlays the banner "YOUR IMMUNITY DOES NOT EXIST HERE." |
| 43 | `first_recall` / `square_aftermath` — the witnessed Recall | /generate-image-v2 | 512×512 | #11 (use this place as the setting — the square + platform), #22 (use this object — the Recall sidearm), #31 (use this color palette) | A citizen carries out a lawful execution of a failed official on the stone platform under noon glare while the crowd watches, calm; the envoy stands appalled at the edge. Horror against civic calm — no gore, weight through stillness. |
| 44 | `board_hub` — working the floor | /generate-image-v2 | 512×512 | #02 (use this person — the Envoy), #04 (use this person — Cordray), #05 (use this person — Gale), #12 (use this place as the setting — the reception hall) | The lamplit reception floor: the Cordrays hold a corner table, the envoy circling the room reading its regard. The board is set; neutrality is already being priced. |
| 45 | `pace_office` — the ledger glimpsed | /generate-image-v2 | 512×512 | #06 (use this person — Pace), #23 (use this object — the Combine ledger), #31 (use this color palette) | In a side room Pace works the envoy with a warm hand and an unasked-for drink while the corner of an incriminating Combine ledger shows from under a rolled survey map. Folksy warmth over a covered crime. |
| 46 | `the_reveal` — murder, not custom (nightfall) | /generate-image-v2 | 512×512 | #02 (use this person — the Envoy), #23 (use this object — the Combine ledger), #13 (use this place as the setting — the main street) | By nightfall the envoy reassembles the proof: the predecessor was murdered and dressed as a lawful Recall. Neutrality has become complicity. Runtime shifts background to nightfall. |
| 47 | `the_crisis` — the deadline lands | /generate-image-v2 | 512×512 | #04 (use this person — Cordray), #07 (use this person — Sarn), #11 (use this place as the setting — the square + platform) | The Combine's deadline detonates: Cordray reads the Bill aloud in the open square as a shooter tracks from a roofline opposite, Sarn unmoved at the edge. Nightfall, the banner "THE DEADLINE LANDS," no clean exit. |
| 48 | `climax_committed` / `climax_leashed` — on the stone | /generate-image-v2 | 512×512 | #02 (use this person — the Envoy), #11 (use this place as the setting — the square + platform), #31 (use this color palette) | The envoy stands at last where the officeholder stood, on the stone he once mistook for a bandstand, the whole Republic assembling to witness which man he turns out to be. The fan discharges from here. |

**Authoring rules honored:** ≤4 references per scene; every reference carries its `(use this …)` clause; the cover (#31) is reused as a `(use this color palette)` anchor on text-light scenes (42, 43, 45, 48) to hold the aesthetic; prompts ≤3 sentences; characters/places named by role, not re-described; no legible text — signage, seals, and letterhead conveyed by shape/ornament only.

## Generation order

### Phase 1 — Cast (no dependencies)
- 02–07 /create-image-pixen at 512×512 with `no_background=true`. 2 seed variants per character → user approves one. Pixen ships transparent natively.

### Phase 2 — Places (no dependencies)
- 11–14 /create-image-pixen at 512×512 with `no_background=true`. Cap 4. 2 seed variants each → user approves one.

### Phase 3 — Items (no dependencies)
- 21–23 /create-image-pixen at 512×512 with `no_background=true`. 2 seed variants each → user approves one.

### Phase 4 — Cover
- 31 /generate-image-v2 at 512×512 with refs #02 + #11, each with `usage_description`. 3 seed variants → user approves one.

### Phase 5 — Scenes
- 41–48 /generate-image-v2 at 512×512 with ≤4 refs (including the approved cover #31 where palette consistency matters), each with `usage_description`.

### Phase 6 — 3× scale (deterministic, local)
- pl-scale produces 1536×1536 deliverables for every phase (3× of the 512×512 source) under `06-3x/`.

## Ink knot mapping

| Knot | Asset(s) | Notes |
|---|---|---|
| `arrival_briefing` | 41 | Scene banner — the dust-port meeting |
| `the_leash_land` | 42 | Pairs with runtime `# banner allcaps=true: YOUR IMMUNITY DOES NOT EXIST HERE` |
| `first_recall` / `square_aftermath` | 43 | The witnessed lawful Recall (b3) |
| `board_hub` | 44 | Hub banner — re-renders each return (b4/b6) |
| `pace_office` | 45 | The Combine ledger glimpsed (b5 setup) |
| `the_reveal` | 46 | Pairs with runtime `# background: nightfall` (b5 inversion) |
| `the_crisis` | 47 | Pairs with runtime `# banner: THE DEADLINE LANDS` (b9 crisis) |
| `climax_committed` / `climax_leashed` | 48 | The square at the climax fan (b10) |

### Presentation cues recorded in the source (for the pipeline / runtime, not image assets)
- `# OBSERVE: commitment` + `# OBSERVE: evidence` + `# TOOLBAR: hud` — the `[progress]` Compact↔Republic bar and the Proof `n/3` tally (UI, not an image asset).
- `# banner allcaps=true: YOUR IMMUNITY DOES NOT EXIST HERE` (`the_leash`, b2).
- `# background: nightfall` (`the_reveal`, b5).
- `# banner: THE DEADLINE LANDS` (`the_crisis`, b9).
- Constitution (Phase 2) also plans per-ending `# BACKGROUND` shifts + `# AUDIOLOOP: false` (silence) or swell, and a low `# AUDIOLOOP` under the b3 witnessed Recall — audio cues, no image asset.

## Audio-loop cues (informational — no image asset)

| Beat / knot | Cue | Feel |
|---|---|---|
| b3 `first_recall` | low `# AUDIOLOOP` under the witnessed Recall | sustained civic gravity; dread held flat, not stung |
| b9 `the_crisis` | `# AUDIOLOOP` shift as the deadline lands | loss of control; the floor giving way |
| b10 endings | per-ending `# AUDIOLOOP: false` (silence) or a swell | silence for the cold endings (`END_sold`, `END_recalled`); swell for the won ones (`END_sovereign`, `END_gone_native`) |

## Story-card copy

**Description (with attribution surfaced, not buried):**
> You are an envoy of the Compact, sent to the Lone Republic — a dust-belt breakaway on a drowned Earth, where failing your office is a capital offense and any citizen may lawfully Recall a leader who fails the people. Your predecessor came to make a deal. They buried him under a death notice that says he was Recalled, lawful and filed. You have three days, a defense pact to broker, a water cartel buying the country out from under it — and, you'll discover, your own name now on the same lethal rolls. Freedom that won't risk death is just comfortable ownership. *Adapted from* Lone Star Planet *by H. Beam Piper & John J. McGuire.*

**Content warnings (from the constitution):** violence:moderate, political-assassination, gun-violence. Audience: adult.

## Seed log (filled in during generation)

| Asset # | Seed | File | Notes |
|---|---|---|---|
| 02 | 200 | 01-cast/02-envoy.png | Brown-skinned protagonist; regen'd from 200 same seed with sharper prompt |
| 03 | 210 | 01-cast/03-hoddy.png | Weathered frontier minder |
| 04 | 220 | 01-cast/04-cordray.png | Dark-skinned, silver-white hair + grey goatee |
| 05 | 230 | 01-cast/05-gale.png | Dark-skinned; regen'd from 230 same seed to match Cordray |
| 06 | 240 | 01-cast/06-pace.png | Heavy-set, ruddy, thinning reddish hair |
| 07 | 250 | 01-cast/07-sarn.png | East Asian, black hair greying at temples |
| 11 | 700 | 02-places/11-square.png | Recall platform |
| 12 | 710 | 02-places/12-hall.png | Reception hall interior |
| 13 | 720 | 02-places/13-street.png | Main street with indigo flag |
| 14 | 730 | 02-places/14-saltpan.png | Salt-pan dust-port |
| 21 | 1100 | 03-items/21-ledger.png | Bill of Account ledger |
| 22 | 1110 | 03-items/22-revolver.png | Recall sidearm |
| 23 | 1120 | 03-items/23-combine-ledger.png | Incriminating Combine ledger |
| 31 | 100 | 04-cover/31-cover.png | Cover — Envoy before Recall platform |
| 41 | 4100 | 05-scenes/41-arrival.png | Arrival at dust-port |
| 42 | 4200 | 05-scenes/42-leash.png | Leash land — regen'd same seed, sharper no-text prompt |
| 43 | 4300 | 05-scenes/43-recall.png | Witnessed Recall |
| 44 | 4400 | 05-scenes/44-board.png | Board hub |
| 45 | 4500 | 05-scenes/45-pace.png | Pace office |
| 46 | 4600 | 05-scenes/46-reveal.png | The reveal (nightfall) |
| 47 | 4700 | 05-scenes/47-crisis.png | The crisis |
| 48 | 4800 | 05-scenes/48-climax.png | Climax on the stone |
