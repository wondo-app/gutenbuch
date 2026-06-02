// =====================================================
// LONE REPUBLIC  —  A Wondo Gamebook. Ink format. (OUTLINE PASS)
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
The Lone Republic announced itself, as so many failing things do, with dust. It came up off the salt-pan in a brown haze that the Compact's flyer dropped through onto a strip of cracked hardpan some optimist had painted with the word PORT. I had a folio of credentials, a pressed collar, and the unhurried confidence of a man whose government had survived the drowning of three coastlines by never, under any circumstances, committing to anything. My orders were a single tidy sentence: secure a mutual-defense pact and come home. I had read the brief on the local custom — the so-called Recall — twice, found it quaint, and filed it under local color.
-> arrival_briefing

=== arrival_briefing ===
A lean man was waiting in the shade of the flyer's wing, chewing something, watching me the way you watch weather. "You'd be the new Compact man," he said. It was not a question. "Hoddy Vane. They sent me to keep you breathing, which around here is a job with overtime." He did not offer to carry the folio. He looked at my collar like it personally amused him, then jerked his chin at a dust-caked runabout. "Easy now, Compact. Town's a short ride and a long education." The Recall I'd filed under local color was, I would learn, the thing this whole place was built around — but Hoddy let me find that out at my own speed.
+ [Ask him straight about the Recall.] -> probe_recall
+ [Ask about my predecessor — the last envoy.] -> probe_predecessor
+ [Keep it to the mission. Pact first.] -> probe_mission

=== probe_recall ===
"The Recall," I said, in the tone I used for tariff schedules. "Walk me through it." Hoddy spat. "Officeholder fails the people bad enough, any citizen with standing can call him to account. In person. With a sidearm. Legal as sunrise, witnessed and filed." He watched my face for the flinch and seemed disappointed I gave him a polite nod instead. "You think it's barbarous," he said. "Compact thinks a lot of things. Compact's also three feet underwater." # spoiler: He is telling you the rules of the only game in town, and you are filing them under local color.
+ [File it under local color anyway.] -> probe_hub
+ [Ask who decides "failed."] -> probe_hub

=== probe_predecessor ===
"Your predecessor." Hoddy chewed a while before answering. "Silas Cumshaw. Smooth like you. Talked a lot of split-the-difference." He let the runabout bounce through a rut. "He's in the dry ground out past the assay office now, and the paper says Recalled, lawful and filed." Something in how he said the paper says sat in my chest wrong, the way a coin rings wrong. I told myself a dead diplomat was a hazard of posting, not a message. I was, it turned out, completely incorrect about that.
+ [Press on the "paper says."] -> probe_hub
+ [Let it lie. Move on.] -> probe_hub

=== probe_mission ===
"Let's keep this to the mission," I said. "Mutual defense. The Compact has fleets; you have a frontier the Combine wants. We protect your independence, you grant us basing rights and water transit. Reasonable men, reasonable terms." Hoddy laughed without much in it. "Reasonable men," he repeated, like it was a species he'd heard of. "Round here a man's word's got his life behind it or it's just noise. You'll see what that costs." I assumed he was being colorful. I assumed a great many things that morning.
+ [Ask what it costs.] -> probe_hub
+ [Note it and move on.] -> probe_hub

=== probe_hub ===
The runabout topped a rise and the Republic's only real town laid itself out below — adobe and salvaged steel, a water tower the color of rust, a square with a stone platform at its center that I took, wrongly, for a bandstand. People moved with the economy of those who do not waste motion in heat. Hoddy killed the engine outside a low building flying a hand-stitched flag. "Briefing's inside," he said. "Then you'll want to be in the square by noon. There's a thing happening you should see before you start making promises." He would not say what.
+ [Take the briefing, then the square.] -> the_leash

// ---- beat 2: the inciting leash ----

=== the_leash ===
~ jeopardy = jeopardy + 1
Inside, a clerk with a ledger and no small talk made me sign the accreditation. Then she turned the ledger and showed me the clause my own government's brief had rendered, in its genius, as a footnote. An accredited envoy of a foreign power, formally received, held the standing of a Republic officeholder for the duration of his mission — and stood, therefore, under the same lawful accountability. The same Recall. # banner allcaps=true: YOUR IMMUNITY DOES NOT EXIST HERE.
+ [>>>] -> the_leash_land

=== the_leash_land ===
I read it twice, the way I'd read the local-color brief twice, and this time the words did not stay quaint. Diplomatic immunity — the membrane I had lived my whole career safely behind — was, in the Lone Republic, a piece of paper from a government three feet underwater. Cumshaw had not been an unlucky posting. He had been an officeholder the people judged to have failed, and a citizen had filed the paperwork and done the deed, lawful as sunrise. The job could kill me. It was, technically, designed to. {jeopardy >= 1: From that signature forward I stood on the board myself — a name a citizen of standing could lawfully call to account — and the custom would not tell me how far I'd drifted toward the square until I was already standing in it.}
+ [Demand the legal text in full.] -> recall_law
+ [Ask Hoddy how a man survives this.] -> recall_law

=== recall_law ===
Hoddy laid it out flat, leaning in the doorway. To Recall an officeholder you filed a Bill of Account, named the failure, posted it three days for the town to read. If it stood unanswered — if no one of standing argued the office had been discharged honestly — you met him in the square and it was done, witnessed, no appeal. "It ain't murder," he said, when he saw my face. "Murder's what they did to Cumshaw, you ask me, but that's a different word and I didn't say it." He pushed off the doorframe. "Come on. Noon's a teacher."
+ [Go to the square.] -> first_recall

// ---- beat 3: the witnessed Recall (re-perception seed; revisitable) ----

=== first_recall ===
The stone platform was not a bandstand. A man in a good coat stood on it beside a clerk reading from a posted Bill, and across the square a rancher woman with a steady hand and a filed grievance waited for the reading to end. The charge was a diverted water allotment that had cost a season's herd. The officeholder was offered his say and gave it — thin, lawyerly, the exact register I used for tariff schedules. The crowd listened. They were not a mob; that was the part that undid me. They were a jury, calm and terrible, and when the woman raised her arm they did not cheer. They bore witness. It was over very fast and filed before the dust resettled, and everyone called it justice. # continue_maximally: false
+ [Watch it all. Make yourself look.] -> square_aftermath
+ [Look away. Find Hoddy.] -> square_aftermath

=== square_aftermath ===
I found I had a procedural objection ready and no one to file it with. Hoddy appeared at my elbow with two cups of something warm. "First one's the worst," he said, not unkindly. "Or it ought to be. Man stops being bothered, that's when you worry about him." I drank. The woman who had done it was already gone back to her ruined ranch, and the good coat was already in the ground, and the square was already a square again, with a water tower and a stone platform and the ordinary business of a place that had decided accountability was worth a life. I was here to make promises in this town. I had three days before I knew it had been built on a corpse.
+ [Get to work. Meet the powers that be.] -> the_board

// =====================================================
// ACT 2 — The board, the murder, the overstep (beats 4–6)
// =====================================================

=== the_board ===
A frontier that kills its failures does not, it turns out, lack for ambitious men. By evening I had been introduced to the whole board. A.J. Cordray, who spoke of the Republic the way other men speak of a faith and watched me to see if I'd flinch from his terms. His daughter Gale, who looked at my pressed collar and my immunity and my survival instinct and plainly priced all three at nothing. Senator Roy Pace, who called me friend before he knew my name. And, smiling at the edge of it all, Envoy Sarn of the Combine, who spoke of consolidation and value and called the Republic, with great warmth, the asset. Each of them wanted something. Each of them was watching to see what I was willing to put on the table — and whether any of it was me.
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
"A pact's just words, son, till there's a life behind it," Cordray said, swirling something amber. "Cumshaw had a fine vocabulary and we buried it." Gale set down her glass. "The Compact sends us men who can't be held to anything," she said, flat as a level. "Why would we bleed for a partner who won't bleed for us? Sloppy." It was the rudest accurate thing anyone had said to me in years. They were both waiting to see whether I'd hide behind the brief or stake something of my own.
+ [Give them my word — personally, with my own neck behind it.] -> cordray_counsel_stake
+ [Offer the Compact's standard terms. Stay professional.] -> cordray_counsel_leash

=== cordray_counsel_stake ===
~ commitment = commitment + 2
I said it before I'd cleared it with myself, which is not how a Compact envoy is trained to operate: that I'd hold myself accountable on Republic terms for any word I gave them. Cordray's eyebrows went up. Gale's didn't, but she looked at me a half-second longer than before. "Workable," she said, which from her was a parade. I felt the bar tip under me and did not entirely hate it.
+ [Back to the floor.] -> board_hub

=== cordray_counsel_leash ===
~ commitment = commitment - 1
I gave them the Compact's standard language — protections, transit rights, mutual obligation, all of it carefully hedged so that nothing bound me personally to anything. Cordray nodded the way you nod at a man you've stopped listening to. Gale said one word — "Noise." — and turned to talk to someone whose word had weight. The leash held. It usually did.
+ [Back to the floor.] -> board_hub

=== pace_office ===
~ evidence += combine_ledger
Pace got me into a side room with a hand on my shoulder and a drink I didn't ask for. "Now, friend, between us — this Recall business spooks outsiders, and it should. Smart man doesn't make enemies of folks who file Bills for sport." On his desk, under a survey map, the corner of a ledger showed: Combine letterhead, a column of payments, and a date beside Cumshaw's name that was three days before he died. Pace saw me see it and smoothly moved the map. "Aquifer's a burden, friend. Combine'll take it off our hands and we all sleep safe."
+ [Nod along. Keep him talking.] -> pace_office_along
+ [Needle him about that date.] -> pace_office_push

=== pace_office_along ===
~ commitment = commitment - 1
I gave him the receptive face, the one that costs nothing and gathers everything, and let him talk himself fond of me. He told me more than he meant to about how reasonable the Combine had been, how much smoother things got once a man stopped pretending the Republic could stand alone. Every soft word tugged me a notch toward the comfortable middle, where nobody dies and nothing's worth anything.
+ [Back to the floor.] -> board_hub

=== pace_office_push ===
~ commitment = commitment + 1
"That date," I said, pleasantly. "Three days before. That's a coincidence with good timing." Pace's smile didn't move but his eyes did the arithmetic of a man recalculating a threat. "Careful, friend," he said, still folksy, all of it with teeth now. "Outsiders who go looking for grievances tend to find their own." I had needled him, and learned something, and made an enemy with a Senator's resources. The bar tipped a notch toward the side that gets you killed.
+ [Back to the floor.] -> board_hub

=== combine_overture ===
~ evidence += staging_witness
Sarn found me by the water, because of course the Combine's man stands near the water. "We are not villains, Envoy," he said, with a smile like a contract. "We offer the asset stability. A managed transition. No more of this — " he gestured at the square, at the platform — "lethal amateur theater." Then he said the thing that cost him: that the late Cumshaw had "understood the value of a well-staged accountability," and caught himself a half-beat too late. He had told me, almost, that the Recall in the square could be staged — that one had been.
+ [Entertain the offer. Keep the channel open.] -> combine_overture_entertain
+ [Tell him the Republic isn't for sale.] -> combine_overture_refuse

=== combine_overture_entertain ===
~ commitment = commitment - 2
I did what envoys do: I kept the channel open. I let Sarn believe I could be the reasonable party, the one who'd help the asset transition smoothly, and in exchange I got the run of the Combine's intentions. It was good tradecraft. It also meant that for an hour I was, functionally, the Combine's man in the room, and the bar slid hard toward the comfortable, owned, surviving middle.
+ [Back to the floor.] -> board_hub

=== combine_overture_refuse ===
~ commitment = commitment + 1
"The Republic isn't an asset," I said, "and it isn't for sale, and I think you know exactly how Cumshaw understood his accountability." Sarn's smile did not waver — they never do — but he filed me, I could see it, under managed transition, future. I'd closed a channel and made the second powerful enemy of the evening. Hoddy, materializing with a refill, murmured, "Easy now, Compact. You're collecting people who'd file on you."
+ [Back to the floor.] -> board_hub

// ---- beat 5: midpoint reveal (re-perception of the square; predecessor_killing resolve) ----

=== inquest ===
~ evidence += murder_proof
I went out past the assay office to the dry ground, with Hoddy carrying a lantern and his opinion that I was an idiot. Cumshaw's Bill of Account was posted still, lawful and filed. But the grave told a different story than the paper. The angle was wrong. The filed account said a citizen named Dray had Recalled him in the square at noon, witnessed — but Dray had been three counties off buying cattle that week, as half the territory could swear, and the wound and the dust and the quiet all said this man had been killed somewhere else and laid here to fit a story. The paper said Recalled. The ground said murdered.
+ [Put it together.] -> the_reveal

=== the_reveal ===
{ evidence ? murder_proof:
    And then the square came back to me, and re-read itself. The calm jury. The lawful platform. The clerk's steady voice. I had watched a sacred, terrible thing and called it barbarous — and the truly barbarous thing was that men like Pace and Sarn had learned to *wear* it. They had murdered Cumshaw and dressed the corpse in the Republic's most solemn custom, to blame the Compact, to frighten the next envoy onto the Combine's leash, and to make the killing of accountability itself look like accountability. The Recall wasn't the horror. The horror was that the Recall could be faked — and that my neutrality, my professional refusal to take a side, was now exactly the side doing the faking.
- else:
    Something was wrong with Cumshaw's death, but I didn't yet have the piece that made the picture snap together.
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
I wired the Compact that I was suspending the standard playbook and pursuing evidence of a Combine murder, and I did it without authorization, which in Compact terms is roughly the act of resigning by telegram. The leash, for the first time in my career, was off — because I'd cut it. It felt less like freedom than like stepping off a ledge and being surprised the fall went on.
+ [Back to it.] -> overstep_hub

=== overstep_press ===
~ commitment = commitment + 2
~ jeopardy = jeopardy + 1
I took what I had to Cordray and Gale and laid it on the table: the ledger, the staging, the grave that didn't match the Bill. Cordray went very still and very old. Gale read it twice, the way I read things twice, and said, "If you're right, they've turned the one thing that keeps us honest into a weapon." Then she looked at me. "And you've just made yourself the man who said so. Out loud. Here." I had, and there was no unsaying it.
+ [Back to it.] -> overstep_hub

=== overstep_sarn ===
~ commitment = commitment + 1
~ jeopardy = jeopardy + 2
I let Sarn keep believing I was buyable, and used the open channel to feed him a little rope — a hint that I could deliver the Cordrays, that he should put his terms and his timeline in writing where I could get at them. It was the best tradecraft I'd done in years and the most dangerous, because a man playing both tables in a town that kills for failure has doubled the number of people entitled to file on him.
+ [Back to it.] -> overstep_hub

=== act3_bridge ===
Hoddy drove me back through a town gone quiet and dark. "You've had a day," he observed. "You walked in filing the Recall under local color. You're walking out having insulted a Senator, closed the Combine, half-quit your own government, and dug up a grave." He almost smiled. "Republic might make a person of you yet. Be a shame if it killed you first." I didn't have an answer. I was too busy noticing that I cared, now, how this came out — which was the precise professional failure I had spent a career avoiding.
+ [Get some rest.] -> gale_quiet

// =====================================================
// ACT 3 — Quiet, false dawn, crisis (beats 7–9)
// =====================================================

// ---- beat 7: the quiet attachment (no mechanic — breather) ----

=== gale_quiet ===
That night I couldn't sleep, and neither, it turned out, could Gale. I found her on the assay-office roof with a rifle she wasn't cleaning and a bottle she wasn't really drinking, and Hoddy a polite distance off, pretending to watch the road. For a while we didn't talk about the pact or the murder or the bar that measured how far I'd gone. She told me about the aquifer the way other people talk about a parent — how her grandmother had witched the first well, how the Republic had chosen, knowingly, the hard covenant of holding its own leaders to the edge of a knife rather than the soft one of letting someone far away own the water and the law both. "We're not brave," she said. "We're just not for sale. There's a difference, and most people never learn it because learning it costs too much." I realized, somewhere in there, that I had stopped calculating, and that I would mind very much if anything happened to her. It was the least professional thought of my career, and the truest.
-> false_dawn

// ---- beat 8: false dawn (hope; bar near threshold; no rhythm dial) ----

=== false_dawn ===
By morning it looked, impossibly, winnable. Cordray had the elders ready to ratify on Republic terms. The evidence against Pace was enough to call a lawful Bill of Account against him — to turn the custom back on the man who'd weaponized it. Sarn had gone quiet, which I read, in my optimism, as retreat. I stood in the square where I'd watched a man die on my first day and let myself believe the bar had climbed for a reason, that a person really could come to a place like this and stake something and have it hold. The Compact had trained me out of hope as an unprofessional indulgence. I indulged. The fall, when it came, was correspondingly long.
-> the_crisis

// ---- beat 9: crisis (panic; sets cordray_alive + jeopardy; loss of control) ----

=== the_crisis ===
It came apart in the span of a held breath. Sarn hadn't retreated; he'd been waiting on the Combine's deadline, and when it landed it landed as a clause and a gun both — a "security contingency" that voided the pact draft, and, in the same hour, a man with a rifle on the assay-office roof where Cordray was reading the Bill aloud and Gale stood beside him in the open. There was no time to be a diplomat. There was barely time to move. # banner: THE DEADLINE LANDS.
+ [Throw yourself at the shooter — shield Cordray with your own body.] -> crisis_shield
+ [There's no reaching both of them. Choose.] -> crisis_choose

=== crisis_shield ===
~ jeopardy = jeopardy + 2
I did the single least diplomatic thing available and put myself between A.J. Cordray and the muzzle, which is not in any Compact manual and felt, absurdly, like the first wholly honest act of my posting. The shot went wide of him because it went into the meat of my shoulder instead. Cordray lived. Gale got him down. And I had, by stepping into a line of fire in this particular town, very publicly staked my own life in a way the Republic understood and the Recall could read either as courage or as an outsider's overreach — depending entirely on how the next hour went.
-> climax_select

=== crisis_choose ===
There was no reaching both. The rifle was already tracking and I had one motion in me and two people in the open, and the arithmetic of it was the cruelest thing the Republic ever taught me.
+ [Get Cordray down — he's the pact; the Republic needs him.] -> crisis_cordray_saved
+ [Get Gale clear — to hell with the arithmetic.] -> crisis_gale

=== crisis_cordray_saved ===
~ jeopardy = jeopardy + 1
I drove Cordray off the platform and the shot went where his chest had been. He lived. The Republic still had its broker. Gale came through it too, by her own speed, and gave me a look afterward that I couldn't read and didn't have time to. The pact still had a man to carry it. Whether it had a future was now down to what I was willing to do in the square with what I'd dug up.
-> climax_select

=== crisis_gale ===
~ cordray_alive = false
~ jeopardy = jeopardy + 1
I got Gale clear. I will not apologize for the choice and I will also never be entirely free of it, because the same motion that saved her left A.J. Cordray in the open, and the Republic lost the man who'd given his whole long life to the idea that a people could hold their own leaders accountable without selling the privilege to anyone. Gale lived. The pact's great advocate did not. Whatever I won now, I'd win over his body, and the winning would have that taste in it forever.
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
The square filled the way it had on my first day, calm and terrible, a jury assembling. I stood where the officeholder had stood. And I understood, with the bar still down where the Compact had set it, that I had not become a man this place could ally with — I'd stayed the functionary who survives everything by committing to nothing. Now the surviving had a bill, and it was due.
+ [Sign the Combine's compromise. Take the deal. Go home alive.] -> END_sold
+ [Posture a last stand anyway — bluff a conviction you never earned.] -> END_recalled

// The committed envoy — staked himself; now the form of the win is decided.
=== climax_committed ===
The square filled, calm and terrible, and this time I did not feel like a tourist in it. The bar had climbed because I'd climbed it, choice by locking choice, until I stood in the Republic's hard covenant as a man with his own life behind his own word. There were two ways to spend that, and both of them were real.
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
I filed a Bill of Account against Senator Roy Pace in front of the whole Republic, and I made it stand — the ledger, the staging, the grave that didn't match the paper, all of it read aloud in the calm terrible voice the custom uses. Pace met the square he'd tried to weaponize, lawful and filed, and the Combine's "managed transition" died with its inside man. The pact was ratified on the Republic's terms: independence intact, the aquifer theirs, the Compact a partner and not a patron. Cordray signed it with a steadiness I'll envy till I die. I came here a man who committed to nothing and survives everything; I leave one the Republic will name in its records, having learned the one thing the Compact never taught — that a word's only worth what you'll put behind it.
-> END

=== END_gone_native ===
I resigned by the same telegram I'd half-quit with, and this time I meant the whole of it. I filed for citizenship in the Lone Republic, which meant accepting the blade over my own neck the way every citizen here accepts it — that if I ever failed them, lawfully, in person, they could call me to account. It should have terrified me. It steadied me instead. Gale said "Workable," which from her was a vow, and Hoddy said "You're on the overtime now, Compact," and meant it. The Compact will record that it lost an envoy to the frontier. I'd put it differently. I found, late and at full price, a thing I would die for — and chose, eyes open, to live among the people who'd taught me what that was worth.
-> END

=== END_sold ===
I signed the Combine's compromise. It was, I told myself on the flyer home, the reasonable outcome — the aquifer changed hands, the guns went quiet, nobody else died in the square, and the Lone Republic became, by clean contract, an asset under managed transition. Sarn shook my hand and called it a partnership. The Compact called it a success and gave me a better posting. I have it still. And every so often I think of a woman on a ruined ranch who raised her arm because accountability was worth a life, and of a place that chose the hard covenant over comfortable ownership, and I understand at last that I sold exactly that, for exactly the price of never having to risk anything — which is to say, for nothing, which is to say, for my career.
-> END

=== END_recalled ===
I staked my life on a stand I hadn't earned — too little proof, too much exposure, a conviction I performed instead of held — and the Republic, which can tell the difference better than any place I've known, called me to account for it. A citizen of standing filed a Bill, named the failure, posted it three days. No one of standing argued my office had been discharged honestly, because it hadn't. So I met the square I'd watched on my first morning, lawful and witnessed and filed before the dust resettled. It is, they tell me, the most honest death a public man can have. I'd have preferred the dishonest kind a while longer. But I'll allow that I finally committed to something, even if the something was a mistake, and even if it killed me.
-> END

=== END_pyrrhic ===
I won the pact. I want that on the record first, because of everything that came after it's the part nobody says. {!cordray_alive: I forced it through over Cordray's body and at the price of arming|I forced it through at the price of arming} the Republic to a degree its founders would have mourned — defense batteries, a standing militia, the soft slow hardening of a free people into a garrison. The aquifer stayed theirs. The Combine withdrew. {!cordray_alive: Gale signed where her father would have, and did not cry, and did not look at me.|Cordray signed it, older by a decade in a week, and would not meet my eye, because he knew what we'd traded.} We saved the Lone Republic. We did it by making it a little more like the things it was trying not to become, and a little less like the place that, once, on a stone platform in the sun, taught me what accountability cost. A win. I'll call it a win. I just won't call it clean.
-> END

// =====================================================
// Toolbar — renders the visible state (commitment bar + evidence tally).
// =====================================================
=== function hud() ===
[progress value={commitment} min=-6 max=6 style=accent]Compact ↔ Republic[/progress] · Proof: {LIST_COUNT(evidence)}/3
