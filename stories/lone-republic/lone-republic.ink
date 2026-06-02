// =====================================================
// LONE REPUBLIC  —  A Wondo Gamebook. Ink format. (FULL PROSE — gated by lone-republic-outline.ink)
// Adapted from "Lone Star Planet" by H. Beam Piper & John J. McGuire (1958)
// =====================================================

// Phase 0 — Provenance (locked): PUBLIC-DOMAIN ADAPTATION
//   Source: Lone Star Planet (a.k.a. A Planet for Texans) by H. Beam Piper
//           & John J. McGuire, 1958
//   Edition: Project Gutenberg #20121 (US-PD; 1958 copyright not renewed; author confirms)
//   Cultural context: relocated — off-world New Texas → a climate-collapse Earth
//                     frontier, the Lone Republic; lawful lethal "Recall" of failed
//                     officials is civic duty
//   Attribution: "Adapted from Lone Star Planet by H. Beam Piper & John J. McGuire"
//                — surfaced in the Wondo story description

// Phase 0 — Length budget (locked):
//   Source: ~32,000 words (public-domain) — compressed/subset, not preserved whole
//   Total gameplay target: 30 minutes (single playthrough; platform ceiling)
//   Average path words (single playthrough): ~6,000
//   Total prose budget (gameplay words, multi-path ~4×): ~24,000–28,000
//   Approximate knot count: ~50

// Phase 1 — Premise (locked):
//   Logline: A Compact envoy must broker a defense pact with the Lone Republic —
//            where failing your office is a capital offense — before the Combine
//            buys its aquifer or the Recall takes him like the last envoy.
//   Engine (unity of opposites): the Envoy's craft is to commit to nothing and
//            survive; the Republic allies only with a man who will die for his word.
//            He cannot stay a leashed Compact diplomat AND earn the Republic's trust.
//            Neutrality is the Combine's side.
//   Theme: Freedom that won't risk death is just comfortable ownership.
//   Want → need: close the pact and walk away alive → find something worth dying for.
//   (Full beat sheet: lone-republic-constitution.md § Beat sheet)

// Phase 3 — POV (locked): first-person, past tense, limited, sardonic-satirical
// Prose profile: dialogue-heavy | Vocabulary: colloquial | Audience: adult | Reading level: grade 9
// Content warnings: violence:moderate, political-assassination, gun-violence

// Phase 3 — Cast (locked):
//   Protagonist: unnamed "I" (the Envoy) — close the pact and walk away alive; 100%
//   Hoddy "Switch" Vane — keep the greenhorn breathing; ~70% of runs
//   A.J. Cordray        — broker the pact on the Republic's terms; ~55% of runs
//   Gale Cordray        — prove the Republic can defend itself; ~45% of runs
//   Senator Roy Pace    — sell the aquifer to the Combine, dodge the Recall; ~40% of runs
//   Envoy Sarn          — annex the aquifer for the Combine; ~30% of runs
//   (full voice signatures: lone-republic-constitution.md § Cast voice signatures)

// Endings (locked at Phase 4):
//   END_sovereign    — target 24% — pact on the Republic's terms; independence intact, the Recall vindicated
//   END_gone_native  — target 20% — renounces the Compact, becomes a citizen with Gale, accepts the blade
//   END_sold         — target 20% — never commits; the Combine wins; he goes home empty
//   END_recalled     — target 18% — staked his life on the wrong thing; the custom claims him
//   END_pyrrhic      — target 18% — pact signed at brutal cost (Cordray dead / Republic militarized)

// CONSTITUTION: lone-republic-constitution.md

// =====================================================
// Phase 2/4 — visible state + declarations
// (no stdlib INCLUDE — commitment is mutated directly; clamping is cosmetic)
// =====================================================
# OBSERVE: commitment
# OBSERVE: evidence
# TOOLBAR: hud

VAR commitment = -1              // signed opposition axis: Compact (−) ↔ Republic (+); shown
VAR jeopardy = 0                 // his own exposure to the lethal custom; hidden
VAR cordray_alive = true         // crisis outcome; hidden; forks sovereign vs pyrrhic
LIST evidence = murder_proof, combine_ledger, staging_witness   // clue set; shown as a tally

-> start

// =====================================================
// ACT 1 — Arrival, the leash, the Recall (beats 1–3)
// =====================================================

=== start ===
The Lone Republic announced itself, as so many failing things do, with dust. It came up off the salt-pan in a brown haze that swallowed the horizon whole, and the Compact's flyer dropped through it the way you'd lower a man into water you didn't trust, onto a strip of cracked hardpan that some optimist with a paint can had labeled, in letters the wind had already started eating, PORT.

I had read the file on my way in. The Lone Republic: a breakaway colony in the dead heart of the continent, water-poor and law-rich, founded by people who had watched the coasts drown and the old governments dissolve into committees and decided, with the peculiar logic of the desperate, that the cure for politics was to make it lethal. I had a folio of credentials, a collar pressed flat enough to cut bread with, and the unhurried confidence of a man whose government had survived the end of the world by the simple expedient of never, under any circumstances, committing to anything it might later be held to.

My orders ran to a single tidy sentence: secure a mutual-defense pact and come home. I had read the brief on the local custom — the so-called Recall — twice. I had found it quaint. I had filed it, in the orderly cabinet of my professional mind, under *local color*, somewhere between regional cuisine and folk dance, and given it exactly that much further thought.
-> arrival_briefing

=== arrival_briefing ===
A lean man was waiting in the blue shade of the flyer's wing, chewing something with the patience of a man who had outlasted worse than me, watching my descent the way a rancher watches weather he can't do anything about. He did not straighten up.

"You'd be the new Compact man," he said. It was not a question, and he did not leave room for it to become one. "Hoddy Vane. They sent me to keep you breathing, which around here is a job carries overtime." He let his gaze travel up the length of my coat and stop at the collar, where it found something that privately entertained him. He did not offer to carry the folio. He jerked his chin at a dust-caked runabout that had been a respectable machine sometime before the floods. "Easy now, Compact. Town's a short ride and a long education."

I climbed in. The Recall I had filed under local color was, I would come to understand over the next three days, the load-bearing beam of the entire structure — the thing every other thing in this place was nailed to. But Hoddy was a man who let a greenhorn find the stove by touching it, and he let me find that out at my own unhurried speed.
+ [Ask him straight about the Recall.] -> probe_recall
+ [Ask about my predecessor — the last envoy.] -> probe_predecessor
+ [Keep it to the mission. Pact first.] -> probe_mission

=== probe_recall ===
"The Recall," I said, in the tone I reserved for tariff schedules and other people's grief. "Walk me through it. For the record."

Hoddy spat over the side of the runabout, unhurried, and watched the road. "Officeholder fails the people bad enough — diverts the water, sells what ain't his, lets folks die he was sworn to keep — any citizen with standing can call him to account. In person." He let that sit a beat. "With a sidearm. Legal as sunrise, witnessed and filed, three days' notice so nobody can claim surprise." He glanced sideways to catch the flinch.

I gave him a polite nod instead, the diplomatic equivalent of a closed door, and noted with some satisfaction that it disappointed him. "I see," I said. "A robust accountability mechanism."

"A *robust*—" He laughed, one short scrape of sound. "You think it's barbarous. Course you do. Compact thinks a lot of things." He nodded out at the drowned-flat country going by. "Compact's also three feet underwater, last I heard, on account of it kept thinking instead of doing. Out here a man's word's got his life behind it or it ain't a word, it's just weather." # spoiler: He is telling you the rules of the only game in town, and you are filing them under local color.
+ [File it under local color anyway.] -> probe_hub
+ [Ask who decides "failed."] -> probe_hub

=== probe_predecessor ===
"Your predecessor," I said. "The last Compact envoy. I was told only that the posting had — opened up."

Hoddy chewed a while before he spent any words on it, which I would learn was how he spent everything. "Silas Cumshaw. Smooth fella. Smooth like you, matter of fact — talked a real fine line of split-the-difference, everybody-wins, let's-all-be-reasonable." The runabout dropped through a rut hard enough to rattle my teeth, and he did not slow for it. "He's in the dry ground out past the assay office now. And the paper says Recalled. Lawful and filed and witnessed, all the boxes checked."

Something in the way he laid down *the paper says* sat wrong in my chest, the way a coin rings wrong when it's base metal under the silver. I told myself a dead diplomat was a hazard of the posting, an actuarial line item, not a message addressed to me personally. I was, it would turn out, completely and expensively incorrect about that.
+ [Press on the "paper says."] -> probe_hub
+ [Let it lie. Move on.] -> probe_hub

=== probe_mission ===
"Let's keep this to the mission," I said, because the mission was a thing I understood and this place, increasingly, was not. "Mutual defense. The Compact has fleets and manufacturing and three surviving coastlines. You have a frontier the Combine wants and no way on your own to hold it. We guarantee your independence; you grant us basing rights and water transit. Reasonable men, reasonable terms, signatures all around, everybody goes home."

Hoddy laughed again, and there was even less in it this time. "*Reasonable men.*" He repeated it the way you'd repeat the name of a species you'd heard described but never seen. "Round here, Compact, a man's word's got his life behind it or it's just noise blowing across the pan. You come in offering reasonable, these folks are gonna want to know what it costs *you*. And when they find out the answer's nothing — that you can't be held to a blessed thing — you'll see what that's worth to them." I assumed he was being colorful. I assumed, that whole bright lethal morning, a truly remarkable number of things.
+ [Ask what it costs.] -> probe_hub
+ [Note it and move on.] -> probe_hub

=== probe_hub ===
The runabout topped a rise, and the Republic's one real town laid itself out below in the glare: adobe and salvaged steel, a water tower the precise color of old rust, a grid of streets that knew exactly how much shade each could afford. At the center sat a square, and at the center of the square stood a low stone platform that I took, on no evidence and with great confidence, for a bandstand. The people in the streets moved with the economy of those who have learned not to waste a single motion in that kind of heat — no hurry, no idleness, every step paying its own way.

Hoddy killed the engine outside a low building flying a hand-stitched flag, the stitches uneven, the cloth sun-faded to the ghost of whatever color had been chosen for it in some hopeful founding year. "Briefing's inside," he said. "Sign what they put in front of you; it's just procedure." He was already looking past me, toward the square. "Then you'll want to be there by noon. There's a thing happening you ought to see before you go making anybody promises." I asked what thing. He would not say. He just looked at the platform, and chewed, and waited for noon to do the teaching he'd plainly decided wasn't his to do.
+ [Take the briefing, then the square.] -> the_leash

// ---- beat 2: the inciting leash ----

=== the_leash ===
~ jeopardy = jeopardy + 1
Inside, out of the glare, a clerk with a ledger and no apparent capacity for small talk slid a document across a plank desk and watched me sign the accreditation in three places. I signed with the small flourish I'd been signing things with for twenty years, the practiced autograph of a man whose signature had never once endangered him.

Then she turned the ledger around, set one blunt finger on a clause, and showed me the sentence my own government's brief had rendered — in what I could only assume was a spasm of bureaucratic genius — as a footnote in the smallest type the document possessed.

An accredited envoy of a foreign power, the clause read, formally received and entered into the rolls, held for the duration of his mission the standing of a Republic officeholder. And stood, therefore, the clerk's finger unmoving, under precisely the same lawful accountability as any other officeholder. The same Bill of Account. The same three days' notice. The same square. The same Recall. # banner allcaps=true: YOUR IMMUNITY DOES NOT EXIST HERE.
+ [>>>] -> the_leash_land

=== the_leash_land ===
I read it twice, the way I had read the local-color brief twice, and this time the words declined to stay quaint. They sat up off the page and looked back at me.

Diplomatic immunity — the invisible membrane I had lived my entire adult life safely behind, the thing that made it possible to walk unarmed into other people's catastrophes and walk back out again — was, in the Lone Republic, a piece of paper issued by a government currently three feet underwater and sinking. It conferred nothing here. Less than nothing: it was the very credential that placed me on the rolls, and the rolls were the thing that put me in reach.

Cumshaw had not been an unlucky posting after all. He had been an officeholder whom the people, or someone wearing the people's authority, had judged to have failed — and a citizen with standing had filed the paperwork and posted the notice and walked into the square and done the deed, lawful as the sunrise coming up over the salt-pan. The job could kill me. That was the part my brief had buried in a footnote. The job was, in the most literal and technical sense, *designed* to be able to kill me. {jeopardy >= 1: From that signature forward I stood on the board myself — a name a citizen of standing could lawfully call to account — and the custom would not tell me how far I'd drifted toward the square until I was already standing in it.}
+ [Demand the legal text in full.] -> recall_law
+ [Ask Hoddy how a man survives this.] -> recall_law

=== recall_law ===
Hoddy laid it out flat, leaning in the doorway with his hat tipped against the light, the way a man explains a thing he's long since stopped finding remarkable. To Recall an officeholder you filed a Bill of Account. You named the failure — specifically, in writing, with the particulars — and you posted it in the square for three full days where the whole town could read it and argue it. If at the end of three days it stood unanswered, if no citizen of standing rose to say the office had in fact been discharged honestly, then you met the man in the square, and it was done, witnessed, entered, no appeal above it and none below.

"It ain't murder," he said, when he caught what was happening on my face. "I know it reads like murder to you. It ain't. Murder's what they did to Cumshaw, you ask me — but that's a different word, and I notice I didn't say it, and you'll notice you didn't hear it." He pushed off the doorframe and settled his hat. "Come on, Compact. It's near noon. And noon, round here, is a teacher that don't repeat the lesson."
+ [Go to the square.] -> first_recall

// ---- beat 3: the witnessed Recall (re-perception seed; revisitable) ----

=== first_recall ===
The stone platform was not a bandstand.

A man in a good coat — a coat that had cost more than most of the watching crowd would see in a season — stood upon it beside a clerk who read aloud from a posted Bill in a voice pitched to carry. Across the square, in the full sun, a rancher woman with a steady hand and a grievance she had filed in proper order waited for the reading to end. The charge was a diverted water allotment: a season's herd dead of thirst on ground the man on the platform had sworn to administer fairly, the water sold quietly elsewhere for money that had not, somehow, reached the people it was taken from.

The officeholder was offered his say, and he took it, and his say was thin and lawyerly and pitched in the exact register I used myself for tariff schedules — *procedural*, *contextual*, *a regrettable but defensible allocation under the circumstances*. The crowd listened. That was the thing that undid me, standing there with my folio under my arm. They were not a mob. There was no chant, no surge, no ugliness rising off them like heat. They were a jury, calm and terrible and entirely sober, and when the man finished and the woman raised her arm, they did not cheer. They bore witness. It was over very fast, faster than the man's defense had taken, and it was filed before the dust had finished resettling, and every single person in that square went home calling it justice. # continue_maximally: false
+ [Watch it all. Make yourself look.] -> square_aftermath
+ [Look away. Find Hoddy.] -> square_aftermath

=== square_aftermath ===
I discovered that I had a procedural objection fully formed and ready to lodge, and absolutely no one to lodge it with. The square had no complaints department. It had a stone platform and a posted notice and a town that had already moved on to the afternoon.

Hoddy appeared at my elbow with two tin cups of something warm and bitter and pressed one into my hand. "First one's the worst," he said, not unkindly, watching the square the way you'd watch a fire you respected. "Or it ought to be. Man stops being bothered by it — that's the one you watch. That's when the place has cost him something it shouldn't have." I drank, because my hands wanted something to do.

The woman who had done it was already gone, back out to her ruined ranch and her dead season and the well that would not refill itself for her trouble. The good coat was already being carried away. And the square was already a square again, ordinary as bread — a water tower, a stone platform, the unremarkable midday business of a place that had sat down together at some hard founding moment and decided, with its eyes open, that accountability was worth a human life and had priced it accordingly. I had come here to make promises in this town. I had, though I did not yet know the exact number, three days before I would learn it had been built on a corpse, and that the corpse was a lie.
+ [Get to work. Meet the powers that be.] -> the_board

// =====================================================
// ACT 2 — The board, the murder, the overstep (beats 4–6)
// =====================================================

=== the_board ===
A frontier that lawfully kills its failures does not, contrary to what a reasonable person might expect, suffer any shortage of ambitious men. If anything the supply runs high. By evening, at a reception held in a long adobe hall with the windows open to let the cooling dark come in, I had been introduced to the entire board.

A.J. Cordray, an old lion of a man who spoke of the Republic the way other men speak of a faith they have suffered for, and who watched me throughout with courteous attention to see whether I would flinch from his terms. His daughter Gale, who looked once at my pressed collar, my vanished immunity, and my evident and well-developed instinct for self-preservation, and visibly priced all three together at nothing and turned back to her drink. Senator Roy Pace, who called me *friend* before he had properly caught my name, and kept a warm hand a beat too long on my shoulder. And, smiling at the cool edge of all of it, Envoy Sarn of the Combine, who spoke in the unhurried vocabulary of *consolidation* and *value* and *managed transition*, and who referred to the Lone Republic, with what I can only describe as great warmth, as *the asset*.

Each of them wanted something from me. Each of them was watching, behind whatever face they'd brought to the reception, to see what I was prepared to put on the table — and whether, when it came to it, any of what I put there would be *me*.
-> board_hub

=== board_hub ===
The reception gave me room to work the floor, and the floor, I was learning, read me back.
{
    - commitment >= 1:
        I'd put something of my own on the table tonight, and I could feel it in the way the room angled toward me — men who'd booked me as the Compact's errand boy now watching me like a thing that might, against expectation, have weight.
    - commitment <= -2:
        I'd spent the evening being agreeable, and they'd filed me accordingly: a smooth Compact functionary worth a drink and a handshake and nothing you'd bleed for.
    - else:
        Nobody had decided what I was yet, which was exactly the seat the Compact had trained me to keep — comfortable, noncommittal, owned, and worth precisely nothing to anyone in this room.
}
{
    - LIST_COUNT(evidence) >= 2:
        And I was carrying more than I'd walked in with: scraps that were starting to add up to a shape I didn't like and couldn't set back down now that I'd picked them up.
    - LIST_COUNT(evidence) == 1:
        And one loose thread had snagged on me on the way in, the kind that doesn't let go once it has a corner of you.
}
I could spend the night on any of them — or break off and chase the thing about Cumshaw's grave that wouldn't stop ringing wrong.
+ [Sit with the Cordrays.] -> cordray_counsel
+ [Let Senator Pace work you.] -> pace_office
+ [Hear the Combine's man, Sarn, out.] -> combine_overture
+ [Stop circling. Chase what's wrong about Cumshaw's death.] -> inquest

=== cordray_counsel ===
The Cordrays had taken a corner table, the old man and the young woman, two generations of the same uncompromising bone. I sat.

"A pact's just words, son," Cordray said, swirling something amber and old in a glass that caught the lamplight, "till there's a life standing behind it. That's the whole of our political philosophy, and we paid for every word of it." He turned the glass. "Cumshaw, now. Cumshaw had a fine vocabulary. Genuinely fine. Splendid command of the conditional tense." He drank. "We buried it with him."

Gale set down her own glass with the soft, final click of a woman closing a ledger. "The Compact keeps sending us men who can't be held to anything," she said, flat and level as a poured floor. "No stake, no skin, nothing we can call to account if the words turn out to be weather. So why would we bleed for a partner who won't bleed for us?" She looked at me without heat, which was worse than heat. "Sloppy."

It was the rudest accurate thing anyone had said to me in upward of a decade, and they both let it sit there on the table between us, waiting with what I recognized as genuine professional curiosity to see whether I would hide behind the brief like a sensible man, or stake something of my own.
+ [Give them my word — personally, with my own neck behind it.] -> cordray_counsel_stake
+ [Offer the Compact's standard terms. Stay professional.] -> cordray_counsel_leash

=== cordray_counsel_stake ===
~ commitment = commitment + 2
I said it before I had properly cleared it with myself, which is precisely not how a Compact envoy is trained to operate. I told them that I would hold myself personally accountable, on Republic terms, in the Republic's square if it came to that, for any word I gave them in the Republic's name.

Cordray's eyebrows went up a careful, considering inch. "Did you, now," he said, soft. Gale's eyebrows did not move at all — but she looked at me for a half-second longer than she had looked at me before, the way you look at a tool you'd written off when it turns out to hold an edge. "Workable," she said. From her, I would later understand, that single word was a brass band and a banner across the street. I felt the bar tip under me, somewhere down in the place where I kept my self-preservation, and discovered that I did not entirely hate the feeling.
+ [Back to the floor.] -> board_hub

=== cordray_counsel_leash ===
~ commitment = commitment - 1
I gave them the Compact's standard language instead, because it was there and it was safe and I had recited it a hundred times without consequence: protections, transit rights, mutual obligation, the comfortable architecture of a deal — all of it hedged and conditioned and lawyered so that, when you followed the clauses down to the bottom, nothing in any of it bound *me*, personally, to anything at all.

Cordray nodded the slow courteous nod of a man who has stopped listening but is too well-raised to say so. Gale gave it one word. "Noise." She said it without rancor, the way she'd say a weld wouldn't hold, and then she turned to talk to someone across the room whose word had a life behind it. The leash held. It generally did. That was the entire point of a leash.
+ [Back to the floor.] -> board_hub

=== pace_office ===
~ evidence += combine_ledger
Pace got me into a side room with a hand warm on my shoulder and a drink I had not asked for already pressed into my fingers. "Now, friend, between us," he said, lowering his voice into the register men use for confidences and con jobs, which are frequently the same register, "this Recall business — it spooks outsiders, and I'll be honest, it *should*. A smart man, a man with a future, doesn't go making enemies of folks who'll file a Bill on you for sport and sleep fine after."

On the desk behind him, half-slid under a rolled survey map, the corner of a ledger showed itself. Combine letterhead, unmistakable. A column of figures. And a date inked beside Cumshaw's name — a date that was, I saw before Pace saw me see it, three days before the man went into the dry ground.

Pace followed my eyes, and his folksy smile never so much as flickered as his hand drifted out and moved the map a casual two inches to cover it. "The aquifer's a burden, friend," he went on, smooth as poured oil. "Truth is bigger than this little Republic can carry. Combine'll take it off our hands, fair price, and we all of us get to sleep safe and quit pretending we can stand alone out here." He squeezed my shoulder. "You look like a man who appreciates *safe.*"
+ [Nod along. Keep him talking.] -> pace_office_along
+ [Needle him about that date.] -> pace_office_push

=== pace_office_along ===
~ commitment = commitment - 1
I gave him the receptive face — the open, agreeable, faintly admiring face that costs the wearer nothing and gathers everything the other man's vanity will spill. I let Senator Roy Pace talk himself fond of me.

And talk he did. He told me more than he meant to about how *reasonable* the Combine had been through the whole negotiation, how much smoother every conversation got once a man stopped indulging the romantic fiction that the Republic could feed and defend itself, how a fellow really could do very well for himself by being the one who helped everybody be sensible. Every soft, warm, reasonable word of it tugged me one more notch back toward the comfortable middle of the road — the well-paved center where nobody bleeds, nobody's called to account, and nothing whatsoever is worth a life because nothing is worth anything at all.
+ [Back to the floor.] -> board_hub

=== pace_office_push ===
~ commitment = commitment + 1
"That date," I said, pleasantly, in the tone of a man admiring the weather. "The one beside Cumshaw's name. Three days before he died." I let it hang. "That's a coincidence with awfully good timing, Senator."

Pace's smile did not move a muscle. His eyes did — they performed, very quickly and very privately, the arithmetic of a man recalculating exactly how much of a threat the new arrival represented and what it would cost to neutralize him. "Careful now, friend," he said, and the folksy was all still there, every drop of it, but there were teeth set down underneath it now, plain as the ledger he'd hidden. "Outsiders who go around looking for grievances in this town — they got a way of turning up grievances of their own. Filed grievances. You understand me." I had needled him. I had learned something real. And I had, in the same thirty seconds, made an enemy of a man with a Senator's reach and a murderer's nerve. The bar tipped one notch toward the side of the board that gets a man killed.
+ [Back to the floor.] -> board_hub

=== combine_overture ===
~ evidence += staging_witness
Sarn found me out by the water — out by the long stone trough at the hall's edge, because of course the Combine's man arranges to be standing nearest the water. He had a smile like a fully executed contract. "We are not villains, Envoy," he said, by way of hello, as though I'd accused him and he was being gracious about it. "I want you to hear that from me directly. We offer the asset stability. Continuity. A managed transition out of all this—" and here he turned one pale hand toward the square beyond the windows, toward the platform that even at this distance and this hour held the eye "—lethal amateur theater."

I said something neutral. He warmed to it, the way they do, and that was when he spent the coin he should have kept. The late Cumshaw, Sarn observed with a connoisseur's regret, had at least *understood the value of a well-staged accountability* — and caught himself, a clean half-beat too late, the smooth voice closing over the slip like water over a dropped stone. But I had heard it. He had told me, very nearly in plain speech, that the Recall in the square could be *staged*. That accountability itself could be dressed and posed and lit. That one had been.
+ [Entertain the offer. Keep the channel open.] -> combine_overture_entertain
+ [Tell him the Republic isn't for sale.] -> combine_overture_refuse

=== combine_overture_entertain ===
~ commitment = commitment - 2
I did the thing envoys do, the thing we are praised for doing, the thing that has kept me alive in a dozen worse rooms than this one: I kept the channel open. I let Sarn go on believing I might be the reasonable party — the helpful man, the one who would smooth the asset's transition and take his quiet finder's fee in goodwill and a better posting — and in exchange for that performance I got the run of the Combine's intentions laid out for me, freely, by a man who thought he was buying me.

It was good tradecraft. I want that on the record, because of what it also was. For the better part of an hour, in that room, in front of anyone watching closely enough to read it, I was — functionally, operationally, in every way that the Republic would have cared about — the Combine's man. And the bar slid, hard and smooth, all the way back down toward the comfortable, owned, surviving middle, where I had spent my whole career and where I was apparently still most at home.
+ [Back to the floor.] -> board_hub

=== combine_overture_refuse ===
~ commitment = commitment + 1
"The Republic isn't an asset," I said. "It isn't for sale. And I think you and I both know exactly how Cumshaw came to *understand his accountability.*"

Sarn's smile did not waver — they never do, that's how you know them — but I watched him file me, in real time, behind the smooth eyes, under *managed transition, future, pending*. I had closed a channel I was professionally obligated to keep open, and made the second powerful enemy of a single evening, and I felt, absurdly, better than I had since I'd landed.

Hoddy materialized at my shoulder with a refill I hadn't requested and a low murmur meant for me alone. "Easy now, Compact." He didn't look at me; he looked at Sarn's retreating back. "You keep this up, you're gonna run out of evening before you run out of people who'd file on you."
+ [Back to the floor.] -> board_hub

// ---- beat 5: midpoint reveal (re-perception of the square; predecessor_killing resolve) ----

=== inquest ===
~ evidence += murder_proof
I went out past the assay office to the dry ground where they'd buried Cumshaw, with Hoddy carrying a lantern in one hand and his frank opinion of the expedition in the other. "Diggin' at a filed grave at night," he muttered. "There's about four ways this ends and three of 'em are a Bill with your name on it." He came anyway. He held the light.

Cumshaw's Bill of Account was posted still, weathered but legible, lawful and filed and entirely in order on its face. But the ground underneath the paper told a different story than the paper did, and once you saw the one you couldn't unsee it. The grave was wrong. The angle of it, the depth, the way the dust had and hadn't settled. The filed account swore that a citizen named Dray had Recalled Cumshaw in the square at noon, witnessed by the customary crowd — but Dray, as Hoddy confirmed with a face that had gone very still, had been three counties off buying cattle that entire week, a fact half the territory could swear to under oath. The wound was wrong for the story. The dust was wrong for the story. The quiet out here was wrong for the story. This man had been killed somewhere else, by someone else, and carried out here and laid in the ground to fit a posted lie. The paper said Recalled. The ground said murdered.
+ [Put it together.] -> the_reveal

=== the_reveal ===
{ evidence ? murder_proof:
    And then the square came back to me, whole, and re-read itself in front of my eyes. The calm jury that had so undone me. The lawful platform. The clerk's steady carrying voice, the three days' notice, the man given his say. I had stood in that square and watched a sacred and terrible thing and called it, in the privacy of my Compact-trained heart, *barbarous* — and I had been looking at exactly the wrong horror. The barbarous thing was not the custom. The barbarous thing was that men like Pace and Sarn had learned to *wear* it. They had murdered Silas Cumshaw somewhere out of sight and dressed his corpse in the Republic's most solemn rite, posted a lie in the square, and let the custom's own gravity do the rest — to blame the Compact for sending unequal men, to frighten the next envoy onto the Combine's leash, and above all to make the killing of accountability itself wear the face of accountability. The Recall was not the rot. The Recall was the one honest thing in the territory. The rot was that it could be *faked* — and that my professional neutrality, my trained and well-paid refusal to take any side, was now, precisely and exactly, the side doing the faking.
- else:
    Something was badly wrong with the way Cumshaw had died — wrong enough that it had followed me around the reception all evening like a draft from a door I couldn't find. But I didn't yet hold the one piece that made the rest of the picture snap together and stay together. I had a bad feeling and a smooth man's slip and a Senator's hidden ledger, and not, quite, the proof.
}
# background: nightfall
# spoiler: Neutrality is no longer a safe seat. It is the murderer's seat.
+ [So what are you going to do about it?] -> overstep_hub

// ---- beat 6: rising complicity (irreversible oversteps) ----

=== overstep_hub ===
A reasonable envoy files a report and waits for instructions from a government three feet underwater. I found, to my considerable professional alarm, that I did not want to be a reasonable envoy. Each thing I could do here was a door that locked behind me.
{
    - commitment >= 4:
        The bar the Compact had set me at was a rumor now. I'd climbed so far past the leash I could barely picture the man who'd stepped off that flyer and filed the Recall under local color.
    - commitment >= 1:
        The bar that measured how far I'd committed had drifted up off the floor where the Compact pinned it, and every door I went through nudged it higher whether I meant it to or not.
    - else:
        I kept assuring myself I could still walk all of this back to the comfortable middle. The assurance was getting thinner each time I reached for it.
}
{
    - jeopardy >= 5:
        And under everything ran a colder sum I worked hard not to finish: how many people in this town now held standing to file a Bill of Account with my name on the failure line. The square felt very close tonight, and very patient.
    - jeopardy >= 3:
        Somewhere behind the professional calm a tally had started keeping itself — the people I'd handed a reason to file on me — and I kept losing my place in it, on purpose.
}
+ [Defy the Compact leash — wire home that you're going off-script.] -> overstep_defy
+ [Press the evidence — take what you have to the Cordrays.] -> overstep_press
+ [Keep stringing Sarn along — and start turning his own deal against him.] -> overstep_sarn
+ [You've done enough damage for one night. Move on.] -> act3_bridge

=== overstep_defy ===
~ commitment = commitment + 2
~ jeopardy = jeopardy + 1
I wired the Compact, on the open diplomatic channel, that I was suspending the standard playbook and pursuing evidence of a Combine-orchestrated murder dressed up as a lawful Recall. I did it without authorization, without clearance, without the careful prior cover that a sane man builds before he commits anything to a channel his own government reads — which in Compact terms is roughly the diplomatic equivalent of resigning by telegram and mailing them the leash.

The leash, for the first time in a twenty-year career, was off. Not loosened. Off. Because I had taken it in both hands and cut it. And I will tell you honestly that it felt less like freedom than like stepping off a ledge in the dark and being mildly surprised, on the way down, at how long the fall went on.
+ [Back to it.] -> overstep_hub

=== overstep_press ===
~ commitment = commitment + 2
~ jeopardy = jeopardy + 1
I took what I had to Cordray and Gale and laid every piece of it out on the table between us: the Combine ledger and its impossible date, the staging, the slip Sarn had made by the water, the grave out past the assay office that did not match the Bill posted over it.

Cordray went very still and, in the space of a breath, very old, the lamplight finding every year in his face. Gale read it through twice — the way I read things twice, slow and total, trusting nothing on the first pass — and set it down. "If you're right," she said quietly, "then they've taken the one thing that keeps this whole Republic honest, and turned it into a weapon they can point at anybody." Then she lifted her eyes to mine and held them. "And you've just made yourself the man who said so. Out loud. In this room. In this town." I had. There was, I understood, looking back at her, no unsaying it now. There rarely is, with the true things. That's how you tell them from the words.
+ [Back to it.] -> overstep_hub

=== overstep_sarn ===
~ commitment = commitment + 1
~ jeopardy = jeopardy + 2
I let Sarn go on believing I was a thing he could buy, and I used the channel his confidence had opened to feed him a careful length of rope. A hint that I might be able to deliver the Cordrays. A suggestion that, if he wanted me moving in the right direction, he ought to put his terms and his timeline in writing somewhere a cooperative man could later get at them.

It was the best tradecraft I had done in years and very possibly the most dangerous thing I had ever done in my life, because a man playing both tables at once, in a town that lawfully kills people for failing the office they hold, has not been clever. He has merely doubled the number of citizens who would be entirely within their rights to walk into the square and file on him. I knew that, doing it. I did it anyway. That was the part that should have frightened me, and the part that, increasingly, didn't.
+ [Back to it.] -> overstep_hub

=== act3_bridge ===
Hoddy drove me back through a town gone quiet and dark, the adobe holding the day's heat and giving it slowly up to the stars. For a long while he didn't say anything, which from Hoddy was a kind of comment in itself.

"You've had a day," he observed at last, to the road. "Walked in this morning filing the Recall under *local color*, like it was a quaint regional dance." He let the runabout find its own way around a rut, gentle now. "Walking out, by my count, you've insulted a Senator, closed the Combine to its face, half-quit your own government by telegram, and dug up a grave at night. That's a full day's work even for a local." He almost — almost — smiled, the corner of his mouth conceding it. "Republic might just make a person of you yet, Compact. Be a real shame if it killed you first, right when you were getting interesting."

I didn't have anything to give him back. I was too busy noticing, with the appalled clarity of a man identifying his own symptoms in a medical text, that I *cared* now — cared how this came out, cared who got hurt, cared in the specific personal way I had spent an entire disciplined career training myself out of. Which was the precise professional failure the whole apparatus of the Compact existed to prevent. I had it. I had it bad.
+ [Get some rest.] -> gale_quiet

// =====================================================
// ACT 3 — Quiet, false dawn, crisis (beats 7–9)
// =====================================================

// ---- beat 7: the quiet attachment (no mechanic — breather) ----

=== gale_quiet ===
That night I couldn't sleep, and neither, it turned out, could Gale Cordray. I found her up on the flat roof of the assay office with a rifle she wasn't cleaning laid across her knees and a bottle she wasn't really drinking standing at her side, and Hoddy a polite distance off down the parapet, ostensibly watching the road and giving us, in his blunt frontier way, the only privacy the situation allowed.

For a long while we didn't talk about the pact, or the murder, or the bar that measured how far I'd come from the man on the flyer. We talked about water. She told me about the aquifer the way other people talk about a parent — how her grandmother had walked this ground with a forked stick and witched the first well that made the town possible, how the founders had stood right down there in that square and chosen, knowing exactly what they were choosing, the hard covenant of holding their own leaders to the edge of a knife rather than the soft and reasonable one of letting someone far away and safe own the water and the law both and rent it back to them forever.

"We're not brave," she said, to the dark, to the rifle, not quite to me. "People love to say that about us, like it's a compliment or an insult, and it's neither. We're just not for sale. There's a difference, and it's the whole difference, and most folks go their whole lives without learning it — because learning it costs more than most people will ever agree to pay." Somewhere in there I realized I had stopped calculating. I wasn't running the odds, wasn't pricing the room, wasn't doing the one thing I had always done in every room of my life. I was just listening to her, and I knew with a flat terrible certainty that I would mind very much — more than I had minded anything in twenty years — if something in this town happened to her. It was the least professional thought of my career. It was also, beyond any argument I could raise against it, the truest.
-> false_dawn

// ---- beat 8: false dawn (hope; bar near threshold; no rhythm dial) ----

=== false_dawn ===
By morning it looked, against all my training and all my better instincts, *winnable*.

Cordray had spent the early hours on the wire and in doorways, and he had the elders ready — genuinely ready, not frontier-polite ready — to ratify on the Republic's own terms. The evidence I'd dragged out of the ledger and the grave and Sarn's own smooth mouth was enough, more than enough, to call a lawful Bill of Account against Roy Pace himself: to turn the custom around and point it, for once, at the man who had been weaponizing it. And Sarn had gone quiet. I read the quiet, in my unaccustomed optimism, as retreat — as a corporate calculation that the asset had gotten too expensive and the Combine was folding its hand.

I stood in the square, in the early cool, on the very ground where I had watched a man die on my first morning, and I let myself believe. I let myself believe that the bar had climbed for a reason. That a person really could come to a place like this from a soft safe drowning world, and stake something of himself, and have it hold. The Compact had trained hope out of me decades ago as an unprofessional indulgence that clouded judgment and cost lives. I indulged it anyway, that bright morning, with both hands. The fall, when it came, was exactly as long as the height I'd let myself climb to.
-> the_crisis

// ---- beat 9: crisis (panic; sets cordray_alive + jeopardy; loss of control) ----

=== the_crisis ===
It came apart in the span of a single held breath.

Sarn had not retreated. Sarn had been *waiting* — waiting on the Combine's own deadline, the one clause I had never been shown, and when it landed it landed as a clause and a gun in the same hour, the way the Combine did all its business. The clause was a "security contingency" buried in the pact draft that, triggered, voided the whole instrument and reverted the aquifer rights to a Combine receivership. And the gun was a man with a rifle on the roofline opposite the assay office, where, at that exact hour, A.J. Cordray stood in the open reading the Bill of Account against Pace aloud to the gathering square, and Gale stood beside her father in the full clear morning light.

There was no time to be a diplomat. There was no clause to cite, no channel to open, no reasonable party to find. There was barely time to move at all. # banner: THE DEADLINE LANDS.
+ [Throw yourself at the shooter — shield Cordray with your own body.] -> crisis_shield
+ [There's no reaching both of them. Choose.] -> crisis_choose

=== crisis_shield ===
~ jeopardy = jeopardy + 2
I did the single least diplomatic thing on offer and put my own body between A.J. Cordray and the muzzle. It is in no Compact manual. It violates every principle of envoy conduct I was ever made to memorize. And it felt, in the doing of it, absurdly and completely like the first wholly honest act of my entire posting.

The shot meant for the old man went wide of him because it went into the meat of my shoulder instead, and the world turned white and then red and then very loud. Cordray lived. Gale had him down behind the parapet before the echo finished. And I had, by stepping deliberately into a line of fire in this particular town in front of this particular crowd, very publicly staked my own life in the one language the Republic truly understood — a gesture the Recall itself could read, depending entirely on how the next hour broke, as either the courage of a man who'd finally found his stake, or the fatal overreach of an outsider who'd forgotten he was only ever a guest.
-> climax_select

=== crisis_choose ===
There was no reaching both of them. I knew it the way you know a drop is too far before your legs have finished telling you. The rifle was already tracking, smooth and unhurried, and I had exactly one motion left in my body and two people standing in the open at opposite ends of it, and the arithmetic of that — the cold, clean, unsurvivable arithmetic — was the cruelest single thing the Lone Republic ever taught me, and it taught me a great many cruel things in a very short time.
+ [Get Cordray down — he's the pact; the Republic needs him.] -> crisis_cordray_saved
+ [Get Gale clear — to hell with the arithmetic.] -> crisis_gale

=== crisis_cordray_saved ===
~ jeopardy = jeopardy + 1
I drove Cordray bodily off the platform, and the shot went cleanly through the space where the center of his chest had just been. He lived. The Republic still had its broker, its old lion, the one man with the standing and the voice to carry a pact through the elders.

Gale came through it too, by her own speed and her own hard reflexes, with no help from me, and afterward she gave me a look across the settling chaos that I could not read and did not have the time to try. The pact still had a man to carry it. Whether it had a future was now down entirely to what I was willing to walk into the square and do, with what I'd dug up, in front of the whole watching town.
-> climax_select

=== crisis_gale ===
~ cordray_alive = false
~ jeopardy = jeopardy + 1
I got Gale clear.

I will not apologize for the choice, then or now or ever, and I will also never be entirely free of it, because the same motion of my body that pulled her out of the line left A.J. Cordray standing alone in it. The Republic lost, in the space of that breath, the man who had given his whole long stubborn life to a single idea — that a people could hold their own leaders to lethal account without selling the privilege of it to anyone, near or far, cheap or dear. Gale lived. Her father did not. Whatever I won in the square now, from here forward, I would be winning over his body, and the winning would carry that taste in it for as long as I had a mouth to taste with.
-> climax_select

// =====================================================
// CLIMAX (beat 10) — the fan. Reads commitment (stable), then evidence + cordray_alive.
// commitment gates leashed vs committed; stake_resolve forks the committed win.
// =====================================================

=== climax_select ===
{
    - commitment >= 0:
        -> climax_committed
    - else:
        -> climax_leashed
}

// The leashed envoy — never staked enough to be trusted with a real stand.
=== climax_leashed ===
The square filled the way it had filled on my first day — calm, unhurried, terrible, a jury assembling itself out of ordinary people who had decided long ago what they were willing to witness. I stood, at last, where the officeholder had stood, on the stone I had once mistaken for a bandstand.

And I understood, with the bar still down where the Compact had pinned it on the morning I landed, that I had not become a man this place could ally itself with. I had stayed exactly what I'd arrived as — the smooth functionary who survives every room by committing to nothing in any of them, who keeps the channel open and the leash on and the self safely out of reach. I had survived. I had survived all of it. And now the surviving had a bill attached, and the bill, like every bill in this town, had at last come due.
+ [Sign the Combine's compromise. Take the deal. Go home alive.] -> END_sold
+ [Posture a last stand anyway — bluff a conviction you never earned.] -> END_recalled

// The committed envoy — staked himself; now the form of the win is decided.
=== climax_committed ===
The square filled, calm and unhurried and terrible, and this time, standing on the stone, I did not feel like a tourist in it. The bar had climbed because I had climbed it — choice by locking choice, door by door that shut behind me, until I stood here in the Republic's hard covenant not as a guest of it but as a man with his own life set down plainly behind his own given word.

There were two ways to spend what I had become, standing up there in the morning with the whole Republic watching to see which man I'd turn out to be. And the terrible, clarifying thing was that both of them were real, and both of them were mine to choose, and neither of them was safe.
+ [Renounce the Compact entirely. Become a citizen. Stand with Gale, and the blade.] -> END_gone_native
+ [Stake your life on the pact — take everything you dug up into the square and call Pace to account.] -> stake_resolve

=== stake_resolve ===
{
    - jeopardy >= 7:
        -> END_recalled
    - LIST_COUNT(evidence) >= 2 && cordray_alive:
        -> END_sovereign
    - !cordray_alive:
        -> END_pyrrhic
    - else:
        -> END_recalled
}

// =====================================================
// ENDINGS — prose in each END_* knot, terminating in -> END.
// =====================================================

=== END_sovereign ===
I filed a Bill of Account against Senator Roy Pace in front of the whole Republic, and — this is the part that still steadies me on bad nights — I made it stand. The ledger. The impossible date. The staging out past the assay office. The grave that did not match the paper posted over it. Sarn's own slip by the water. All of it read aloud, in proper order, in the calm and terrible voice the custom uses, and posted its three lawful days, and answered by no citizen of standing because no citizen of standing could honestly rise to say the office had been discharged in good faith.

So Roy Pace met, at last, the square he had spent so long trying to weaponize — lawful, witnessed, filed before the dust resettled — and the Combine's "managed transition" died in the same hour as its inside man. The pact was ratified on the Republic's own terms: independence intact, the aquifer theirs and staying theirs, the Compact written in as a partner and not a patron. A.J. Cordray signed it with a steadiness of hand I will envy until the day I die. I came to this place a man who committed to nothing and survived everything. I leave it one the Republic will keep in its own records, having finally learned the single thing the Compact never taught me and never could — that a word is worth exactly, and only, what the man who gives it will put behind it.
-> END

=== END_gone_native ===
I resigned by the same open telegram I had half-quit with days before, and this time I meant the whole of it, every word, with nothing hedged. Then I filed for citizenship in the Lone Republic — which meant, in plain terms, accepting the blade over my own neck the way every citizen here accepts it from the day they're old enough to stand in the square: that if I ever failed the people I'd thrown in with, lawfully, in person, with proper notice, they could call me to account and I would answer.

It should have terrified me. I had spent a career arranging my entire life so that exactly this could never happen to me. Instead it steadied me, the way the rifle steadied across Gale's knees on the roof that night. Gale said "Workable," which from her was a vow recorded in the only ledger she kept. Hoddy said "You're on the overtime now, Compact," and meant it as the welcome it was. The Compact's records will note that it lost an envoy to the frontier, gone native, a cautionary line in a file. I would put it differently. I found, late and at the full asking price, a thing I would die for — and I chose, with my eyes wide open and the dust on my boots, to live among the people who had taught me what that was worth.
-> END

=== END_sold ===
I signed the Combine's compromise.

It was, I told myself on the flyer home with my shoulder aching and the salt-pan shrinking below me, the reasonable outcome. The only adult outcome, really. The aquifer changed hands by clean and lawful contract; the guns went quiet; nobody else died in the square; and the Lone Republic became, on paper, with all the boxes checked, an asset under managed transition. Sarn shook my hand at the signing and called it a partnership, and his smile never moved. The Compact called it a success and gave me a better posting with a window. I have it still. I sit in it.

And every so often — more often than I would have predicted, those first easy months — I think of a woman on a ruined ranch who raised her steady arm in the noon sun because she had decided that accountability was worth a human life, and of a whole stubborn town that chose the hard covenant over the comfortable ownership, and I understand, at last and far too late to spend the knowledge, that what I sold out there was exactly that. I sold it for the price of never again having to risk anything. Which is to say, I sold it for nothing. Which is to say, I sold it for my career.
-> END

=== END_recalled ===
I staked my life on a stand I had not earned. Too little proof to make the Bill stand, or too much of my own neck already on the board, or a conviction I performed up there on the stone instead of one I had actually paid for and held — and the Lone Republic, which can tell the difference better than any place or any people I have ever known, called me to account for the difference.

A citizen of standing filed a Bill, named the failure in plain particular writing, and posted it its three lawful days. No one of standing rose to argue that my office had been discharged honestly, because it had not been, and these were not people who lied to spare a guest's feelings. So I met the square I had watched in horror on my first bright morning — lawful, witnessed, entered, and filed before the dust resettled, exactly as it was done for everyone. It is, they tell me, the most honest death a public man can be granted. I will allow that it is. I would also, given the choice I no longer have, have greatly preferred the dishonest kind a while longer. But I'll grant the Republic this much, standing where I'm standing: I finally committed to something. Even if the something was a mistake. Even if the mistake was the end of me.
-> END

=== END_pyrrhic ===
I won the pact. I want that on the record first, before anything else, because in everything that came after it's the part that nobody ever says out loud. {!cordray_alive: I forced it through over Cordray's body and at the price of arming|I forced it through at the price of arming} the Republic to a degree its founders, standing in that square at the beginning, would have mourned — defense batteries on the ridgelines, a standing militia drilling in the dawn, the slow soft hardening of a free people into a garrison that would never quite stand down again. The aquifer stayed theirs. The Combine withdrew its hand and its money and its smooth pale men. By every measure I was sent to satisfy, I succeeded.

{!cordray_alive: Gale signed where her father would have signed, in her father's place, and did not cry, and did not once look at me.|A.J. Cordray signed it, older by a hard decade in the span of a single week, and would not quite meet my eye over the table, because he knew precisely what we had traded and what we had bought it with.} We saved the Lone Republic. We did it by making it a little more like the things it had been built, at lethal cost, to keep from becoming — and a little less like the place that once, on a stone platform in the noon sun, taught an unteachable man what accountability actually costs. A win. I will call it a win, because it was one. I just will not, even now, even to myself, call it clean.
-> END

// =====================================================
// Toolbar — renders the visible state (commitment bar + evidence tally).
// =====================================================
=== function hud() ===
[progress value={commitment} min=-6 max=6 style=accent]Compact ↔ Republic[/progress] · Proof: {LIST_COUNT(evidence)}/3
