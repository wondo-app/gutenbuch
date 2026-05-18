// =====================================================
// THE MAN WHO SAVED NEW YORK — A Wondo Gamebook
// Adapted (rework) from "The Man Who Saved New York" by Ray Cummings
// (Science Fiction Stories, July 1943; Project Gutenberg #76899)
// =====================================================

// Provenance (locked at Gate 0): PUBLIC-DOMAIN ADAPTATION
//   Source: The Man Who Saved New York by Ray Cummings, 1943
//   Edition: Project Gutenberg #76899 (US-PD; author confirms)
//   Mode: rework
//   Cultural context: preserved (1943 frame intact)
//   Attribution: "Adapted from The Man Who Saved New York by Ray Cummings (1943),
//                 via Project Gutenberg" — surfaced in story description

// Length budget (locked at Gate 1):
//   Source: ~7,200 words (public-domain pulp)
//   Total gameplay target: 10 minutes (single-chapter rework)
//   Average path words (single playthrough): ~2,000
//   Total prose budget (gameplay words, multi-path ~2×): ~4,000

// POV (locked at Gate 2): first-person, past tense, unreliable, sardonic-pulpy
//   Inheritance: preserves Cummings's narrator-as-Ray frame; tense and voice match the source.

// Cast (locked at Gate 3):
//   Ray (protagonist, narrator) — wants to win the war from his armchair / mine the
//                                  affair for material; 100% of runs
//   Porky Jenks                 — wants to be rid of the gift / be normal /
//                                  not get committed; 95% of runs
//   Lisbeth (Ray's daughter)    — wants to protect Porky from her father's scheme,
//                                  falls in love along the way; 70% of runs
//   Baldy Green (cartoonist)    — wants to monetize Porky for vaudeville/movies; 55% of runs

// Endings (locked at Gate 4):
//   END_quiet_love  (canonical, preserved-as-dominant) — target 50%
//                   Lisbeth and Porky pair off; the gift evaporates; the war goes
//                   unwon; Ray shrugs.
//   END_war_won                                        — target 20%
//                   Porky's possession of U-boat commanders works; the Battle of
//                   the Atlantic turns; Ray invisible to history.
//   END_porky_lost                                     — target 15%
//                   Withdrawal fails inside an exploding sub; Porky's body never
//                   wakes; Lisbeth doesn't speak to Ray again.
//   END_exposed                                        — target 15%
//                   Secrecy breaks somewhere along the way; Bellevue intake;
//                   Ray's plan reduced to a footnote in someone else's scoop.

// =====================================================
// Gate 5 — Gameplay variables
// =====================================================
VAR went_to_beach   = false
VAR porky_returned  = true
VAR sub_possessed   = false
VAR secrecy_intact  = true

// =====================================================
// Gate 6 — Display variables (reader-visible meters; Wondo surfaces natively)
// =====================================================
VAR porky_anxiety    = 2
VAR lisbeth_alarm    = 1
VAR baldy_excitement = 1

// =====================================================
// Gate 7 — Items: NONE
// =====================================================

// =====================================================
// Gate 8 — Maps
// =====================================================
LIST act = (visit), demonstration, beach, morning_after
LIST porky_hosts = first_man, henpecked_couple, old_woman, sub_commander, green_giant

// =====================================================
// Story entry
// =====================================================
-> start

// =====================================================
// Act 1 — The Visit
// =====================================================

=== start ===
It was a warmish afternoon last spring and I was sitting in my study trying to figure out a plot. That's the kind of trouble a writer gets into when nothing in the world wants to be written about and that's when Porky Jenks came in to see me.

I used to know Porky quite well though hadn't seen him in two years. Likeable young fellow, always with a ready laugh, which is why his nickname stuck, I suppose. But this was a different Porky. He wedged himself down, collapsing in my only armchair. His clothes were rumpled as though he'd slept in them; his collar was wilted, hanging soggily on his bulging throat. His thin sandy hair was plastered on his sweating forehead; he pulled out a big blue handkerchief and mopped his face and just stared at me with pale blue eyes that looked haunted.

"Well, well, Porky, glad to see you," I said. "How are you?"

"I'm awful," he declared. He tried to laugh but it was only a wan, sickly grin. "There's something the matter with me, Ray. Something terrible. That's why I've come to you, see? You're up on all that nutty stuff. The bizarre, the queer, the unbelievable…"

"Oh," I said.

He told me the rest in fits and starts. His ego, id, personality or something didn't seem to want to stay put in his body anymore. A week ago he'd been sitting by his window when suddenly he wasn't himself at all — he was a man walking down the street past his window, a perfectly strange man, henpecked and late getting home. He'd ducked into a Bar and Grill, absorbed whiskeys, and withdrawn before things got out of hand.

I sat with this for a moment. I've juggled with weird things like that for years — strictly on paper, you understand. Facing the paranormal in real life gave me the creeps. Because Porky was telling me the truth. I wouldn't doubt it. He was visibly frightened out of his wits.

+ [Show me. Right now. I want to see it work.] -> push_for_demo
    ~ porky_anxiety = porky_anxiety + 1
+ [Slow down. Tell me everything that's happened first.] -> hear_full_story
+ [Have you been to a doctor?] -> doctor_question

=== push_for_demo ===
"Show me," I said. "Right now. Easy enough — let's look out my window. You just pick out anybody."

Porky gulped, but he nodded. "Sure. All right." He shoved the armchair up to the open window and sat himself down. The street below was a slow Tuesday afternoon: a hat-shop sign, a streetcar grinding around the corner, a kid in short pants chasing a dog.

"Just so you won't think I'm crazy," Porky said. He gripped the arms of the chair. "Pick anybody, Ray. Anybody at all."

I was about to pick someone when a knock at the door froze the question.
~ porky_hosts += first_man
-> end_of_visit

=== hear_full_story ===
He told me more. The henpecked husband at the bar. Porky spilling all the man's secret thoughts about his wife to the bartender, and then withdrawing before things got into a real jam. The little woman upstairs in his boarding house who'd suddenly socked her bruiser of a husband and fled the room. That was Porky too, just last night, taking sides in a marital argument he'd happened to inhabit. He didn't even have to see the host body, he told me. The woman upstairs had been a voice through a ceiling. He'd just slid in.

"Ray, a fellow shouldn't be able to do a thing like this. It's not normal, is it?"

"No. Not exactly normal. But you're not sick? Nothing else seems to be the matter?"

"No. If I wouldn't be so scared I guess I'd feel all right." He said as he shuddered. He wanted me to tell him what to do. I didn't know what to tell him. I was still working out, in the way a writer does, whether what he was describing was a tragedy or an opportunity.
~ lisbeth_alarm = lisbeth_alarm + 1
~ porky_hosts += henpecked_couple
-> end_of_visit

=== doctor_question ===
"Have you been to a doctor?"

He recoiled from the chair as though I'd slapped him. "A doctor? Ray, are you nuts? They'd put me away. They'd put me in Bellevue and they'd never let me out. That's why I came to you. You write the stuff. You're supposed to know what to do about it."

"I write the stuff strictly on paper. It's not the same."

"No," he agreed, dejected. "I guess not. But Ray, please, I can show you. It's easy enough. I just need somebody to tell me what to do."

He looked exactly like a man who has been through a week of trying to hold himself together and was now trying to give the secret away with both hands. I was about to answer when a knock at the door froze the question.
~ porky_anxiety = porky_anxiety + 1
-> end_of_visit

=== end_of_visit ===
The knock at the door was Lisbeth and Baldy Green walking in on us.

Lisbeth is my daughter. A nice girl, good looking with a mop of unruly wavy brown hair. She wants to be a career girl. A newspaper reporter of the sob-sister variety, big by-line, holding down the City Desk and carrying the paper. Baldy is a cartoonist on one of the big dailies; middle-aged, with a wife and six kids, a good friend of mine. He'd just gotten Lisbeth a job on his paper. Neither of them had ever met Porky Jenks and now was not exactly Porky's finest.

I made the introductions. And because somebody had to explain Porky's frightened aspect, and maybe I didn't look too normal myself, I thought I'd better explain the problem in hand.

~ act = demonstration
-> demonstration_arrival

// =====================================================
// Act 2 — The Demonstration
// =====================================================

=== demonstration_arrival ===
After describing Porky's plight, Lisbeth and Baldy were nonplussed. Even skeptical. But Porky, more gloomy than ever at all this discussion, waved away their doubts.

"Then let me show you," he declared. "Pick anybody out there on the street. Anybody at all." He shoved his armchair back up to the open window, with the three of us standing around behind him.

"Will it hurt him?" Lisbeth asked.

"It won't hurt Porky," I said. "But it might very easily hurt the other fellow." I gripped Porky by the shoulder. "Listen, you've evidently had a lot of luck so far. You haven't killed anybody, have you?"

He looked horrified. "Killed anybody? Oh my heavens no! How could I…"

"Suppose while you have possession of some stranger, you got killed? Or committed suicide, for instance? It only takes you a second to withdraw, as you put it. So you'd be sitting here in your chair, but the other fellow would be dead or framed for murder."

"Don't quibble," Baldy said. "Let's see him do it. That's the important part." Baldy has a good imagination, which is why his cartoons are so successful. "If he can do a thing like that, it's a gift," Baldy added with mounting enthusiasm. "Why, we can capitalize on it in a thousand ways — maybe make a fortune."

"I just want to be rid of it," Porky said. "But here goes."
~ baldy_excitement = baldy_excitement + 1
-> old_woman_demo

=== old_woman_demo ===
He showed us all right.

A meek-looking old woman with a shawl over her head and an umbrella under her arm happened to come along, and at the busy intersection just under my window she stood looking confused, as though afraid of the traffic.

"Try her," Baldy suggested. "She looks like a weak character."

"Doesn't seem to make any difference. But she'll do."

We were tense, all of us. I was trying to watch the old woman and Porky simultaneously. She stood on the corner, nervously waiting for the light to change, then seemed afraid to start across because cars were turning from the side street. Here in the chair, Porky just took a good long intense look at his victim. I saw a sort of predatory look jump into his pale blue eyes. And then he sat back in his chair with a hand up to his forehead.

Then it happened. Down on the corner the old woman seemed to start; for a second she looked dazed; she gave a twitch. Here in the chair was a thud. Porky's head falling back inert against the upholstery, and there he lay, motionless, in a trance it seemed. Lisbeth gave a frightened little gasp.

"I'm sure he's all right," I murmured.

"Shut up," Baldy admonished. "Look there. Oh migosh, look at the old woman!"

She was something to look at. The light had changed back, but that didn't stop her. With imperious, if shaking, steps, she strode out from the curb, holding up a hand to stop the traffic. By some miracle nothing hit her. And at the exact center of the intersection she stopped.

"Oh-h," I heard Baldy murmur. "She's gonna direct the traffic!"

That was undoubtedly her general idea. She had the closed umbrella gripped in her hand, holding it over her head as she gestured for cars to stop or come forward. Quite a sight. In a minute or two there were a lot of sounds — cars honking, drivers yelling, the grinding-bumping crash of a couple of minor collisions.

Then the policemen reached her, gripped her. The old woman stiffened and went limp in their arms; and here in the chair Porky gave a twitch, his head coming up, his eyes open staring at me with a nervous smile.

"Well, there you have it," he said.
~ porky_hosts += old_woman
~ baldy_excitement = baldy_excitement + 1
-> after_demo

=== after_demo ===
Beyond any doubt the old woman was in trouble. Four policemen were telling her off; then a radio car came and they bundled her into it.

"That's tough," Baldy murmured. "How's she gonna explain it? She'll wind up in Bellevue."

"Well, he didn't intend it," Lisbeth said, then turned on me. "Why don't you go down there and do something about it? Get her off. You can just tell them…"

"Not me," I said. "You go. And I'll come to the asylum and try to get you out. This whole thing is crazy, and anybody connected with it…"

"It may be crazy, but it works," Baldy declared, mounting his soapbox. "Listen, you lugs. Don't you realize what we've got? A gold mine. Fame. Fortune. We'll put Porky in the movies."

"I don't want to be in movies," Porky said.

"Vaudeville, then. The scientific wonder of the age. He takes possession of various people in the audience and spills their secrets."

"Wouldn't that make him popular," I retorted.

It was then, I confess, that the big idea came to me. Money is wonderful, but what with all the publicity the war was getting, naturally it was on your mind even more than money. How could we use Porky's gift to help with the war?

I had a vivid imagination, and the thought gave it an immense stimulus. I was about to lay it out when I noticed Lisbeth watching me with the same expression she used to have when I tried to explain what was funny about a bad joke.

+ [Speak up. The war's bigger than any of us.] -> support_war
    ~ baldy_excitement = baldy_excitement + 1
+ [Tread carefully. Lisbeth's right that Porky's not a tool.] -> dial_back
    ~ porky_anxiety = porky_anxiety - 1
    ~ lisbeth_alarm = lisbeth_alarm - 1
+ [Let Lisbeth pull Porky aside before this goes anywhere.] -> lisbeth_intervenes

=== support_war ===
I told them. Nazi submarines, lurking off our coast, we knew that. We go down near Sandy Hook. Porky doesn't actually have to see his victim, that's been demonstrated. He just mentally selects one of the lurking submarines and takes possession of its Commander. Has the Commander run the sub up on shore and smash it. Or open a valve and sink it. Or blow it up with one of its own torpedoes. In one split second he jumps out to the safety of his own body, which is with us on shore. Then he jumps into another sub. Then another. The Battle of the Atlantic is the big hitch in our war effort. Why, this would change everything.

"And kill himself, too," Lisbeth murmured. "Dad, I thought you had better sense than this."

"Not at all," I said. But Baldy was already on it, getting bigger by the second. When Hitler finds his subs aren't coming back and so on, and from there to the Emperor's battleships, Japan's generals ordering their men in the wrong direction, what chaos, what a cinch.

Porky, very quietly: "Well, I won't do it."

"Listen, you big hunk of junk," Baldy said, "are you going to put your own personal safety ahead of a chance to win the war for Uncle Sam?"

"More than just a chance," I added, "practically a sure thing."

"All right, I'll try it. I'm no coward, if you go and put it that way. Only I sure hope it works."
-> planning_evening

=== dial_back ===
I started to say it, and then I caught Lisbeth's expression and let it taper into something more measured. The submarines, yes, but only if Porky was sure. Only as a test. One sub just see how the withdrawal worked from a body in real danger.

Porky listened, his hands shaking a little. "I sure hope it works," he said.

Baldy was disappointed in me — I could see him deflating from a vaudeville impresario back into a cartoonist. But he conceded that one sub was better than none.

"All right," Porky said. "I'll try it. Just the one. Just to see."
~ porky_anxiety = porky_anxiety + 1
-> planning_evening

=== lisbeth_intervenes ===
"Wait," Lisbeth said. She hadn't said much for a while, but the way she said wait was the way her mother used to. Baldy and I both shut up.

She turned to Porky. "I want to talk to you. Outside. Now."

Porky followed her like a man who has been thrown a rope in a flood. They went out into the hall. Through the door I could hear, faintly, Lisbeth's voice — low, urgent, kind. After a few minutes they came back in, and Porky looked entirely different. Not cured, exactly, but seen.

"I've decided," he said. "I'm going to keep working on it. But not like that. Not for the war."

Baldy started to object. Lisbeth gave him a look that shut him up.

I said, "Lisbeth!"

"Dad. He came here for help. So we're going to help him. Actually help him."

And that, more or less, was that.
~ lisbeth_alarm = lisbeth_alarm - 1
-> early_quiet_love

=== planning_evening ===
We planned it for about an hour. About eleven o'clock that same night, we'd all go quietly down near Coney Island or Sandy Hook and go to work on the first sub that came within Porky's range. The range was an unknown quantity, but as far as any of us could figure, there wasn't any reason why his astral body couldn't jump a mile or ten miles just as well as from my window down into the street.

"Well, let's go to dinner," I said.

"I was thinking I would take Lisbeth to dinner," Porky said. "Just to talk things over, you know." He gazed at her with shy confusion, and she gazed back.

"I'd like that," Lisbeth said. "Come on, let's go."

"And you be back here by eleven o'clock promptly," I warned. "Because the war depends on you."

"Should you go AWOL," Baldy put in, and he didn't smile when he said it, "I will personally see that you get put into an insane asylum for the rest of your natural life."

It occurred to me to mention that Porky could jump out of an insane asylum without much trouble, but I decided to keep that to myself.

About quarter past eleven, Lisbeth and Porky came back. They had been to a double-feature movie — Love's Lingering and Passion's Pretty Flowers. They were very happy about it. But they sobered down when I mentioned that Porky had the fate of the war on his hands; and by the time we got down to the seashore, Porky was looking a little white around the gills.

~ went_to_beach = true
~ act = beach
-> beach_intro

// =====================================================
// Act 3 — The Beach
// =====================================================

// Early-out from chapter 2's lisbeth_intervenes branch: routes forward to the
// canonical ending without skip-jumping. Mechanically a no-op.
=== early_quiet_love ===
The whole submarine business was not to be. Hitler kept his subs and we lost the ones we lost. None of it had anything to do with us really. Whatever was strange about Porky stayed in his boarding house room, and then in Lisbeth's company, and then, well.

~ act = morning_after
-> morning_after_intro

=== beach_intro ===
We sat Porky down on the sand. It was a lonely stretch, with the waves rolling up in long rhythmic lines of white and the open sea a deep purple with leaden clouds overhead and a wan moon trying to break through.

"Now then, make yourself comfortable," I told Porky as we stretched him out. "We'll be right here by you all the time."

That didn't seem to comfort him much. "I sure hope this thing works," he said weakly.

With the fate of the world at stake, I sure hoped so myself; but I wasn't going to express any doubts. Baldy and I sat down and lit up our pipes.

"Just keep your mind on the nearest submarine Commander," I said. "Then jump in. Go to work. Then withdraw. You'll be back here with us instantaneously. It's a cinch."

"I sure hope so," he agreed.

"Nazi submarine Commander," Baldy added with sudden thought. "There might be a U.S. sub out there, Porky. Now listen carefully. Don't you get the sides mixed."

"It's just plain suicide, that's what it is," Lisbeth murmured resentfully.

Porky stretched on the sand with his head and shoulders propped up by his elbows. We held our breaths. For a minute or two he just stared moodily out at the purple sea, concentrating. Then he gave a twitch. His body stiffened, then went limp. There was a little thud as his head and shoulders fell back onto the sand. Lisbeth gave a suppressed cry. Baldy and I exhaled and went back to puffing at our pipes. You've got to have poise in a thing like that.

Time passed. The wind picked up.

+ [Lisbeth gasped — a great cascade of water, far out, and the impossible silhouette of a green man-shape rising from the sea.] -> green_giant_path
+ [A low, distant thump. Then another. Out where the U-boats run, something that should be intact has stopped being intact.] -> direct_sub_path

=== green_giant_path ===
We all saw it at once. Out in front of us, half a mile out maybe, a great green man-shape towered two or three hundred feet into the air, wading waist deep in the water, parallel to the beach, toward Sandy Hook.

How can I describe him? I can't. Not adequately. He was too awesome, too weird, too incredible. But there he was. Five or six hundred feet tall, glistening green scales, slimy sea-look as though algae and barnacles might be clustered on it. A face you couldn't call human. He was breathing through his mouth with a snort that was a gruesome rumbling roar, but I could see he had gills in the sides of his neck.

Then a great many amazing things began to happen all more or less simultaneously. In the town behind us the air-raid siren began wailing. Searchlights from several spots on shore sprang up like waving silver swords. And far out to sea there was the drone of planes.

An air raid. New York being raided by Nazi planes. Four of them, flying low. The moonlight disclosed it. Hitler had picked this particular night to make good on his threat.

What happened next was chaos. One Nazi plane swerved low over the Green Giant. Suddenly the giant let out a bellow of anger; his hand reached up a hundred feet over his head and grabbed the plane. Seized it, crunched it, flung it away. The plane fell into the sea as a long finger of yellow-red flame.

I heard Baldy mutter: "Good work! Very neat!"

Good work. That tipped me off. Porky. By some mischance for Hitler, Porky landed in the giant.

~ porky_hosts += green_giant
~ sub_possessed = false
-> green_aftermath

=== green_aftermath ===
The Nazi pilots gave up their ideas of heading up the bay and circled like confused birds. The giant stooped, or should I say Porky stooped, and came up out of the sea with a monstrous dripping boulder. He flung it; another plane crashed.

Baldy was on his feet, pumping a fist. Lisbeth was on her knees in the sand beside Porky's body, crying without seeming to notice.

+ [Watch the rest. The giant has them.] -> green_finish
+ [Tell Porky to push for the subs out there too.] -> green_press
+ [Get Porky out. Now. Spectators are forming on the beach.] -> green_scattered

=== green_finish ===
A lot of our own interceptors were coming now, going at the two remaining Nazis like wasps. One was shot down. Porky took the last one with a marvelous standing high jump, grabbing the Nazi plane with both hands and tearing it into bits.

But Hitler had subs around. One of them obviously let loose a couple of torpedoes at the giant. I saw two explosions at his waistline — torpedoes that must have gone right into him and exploded inside. The giant doubled up with a bellowing roar of pain that rattled our eardrums and went down, sinking with a cataclysmic rush of white waves over him.

Porky's body on the sand gave a convulsive shudder, and he was sitting up, blinking, with a hand rubbing his forehead.

"W-well," Porky said. "Here you are. What happened?"

"Plenty," I said. "But you did fine, Porky."

~ porky_returned = true
-> withdrawal_check

=== green_press ===
"Tell him — somehow to go for the subs," I muttered, but Porky was already in the giant and the giant was already turning. He waded deeper, where the U-boats were. He went under. The water churned where his head had been.

Then a long stretch of nothing. No body, no giant, no signs.

"Where is he?" Lisbeth whispered.

"He's working," Baldy said. But his voice had a hollow in it.

A minute. Two minutes. The body on the sand had not moved. Porky's chest rose and fell in long, slow waves, but his eyes did not open. The giant did not surface. The U-boats, wherever they had been, gave no further sign.

After ten minutes, Lisbeth took my arm and held it the way a child holds an adult's hand at a funeral.

"He went too far in," she said. "He went where the giant couldn't come back from."

~ porky_returned = false
-> withdrawal_check

=== green_scattered ===
~ secrecy_intact = false
We tried to wake him. Lisbeth slapped his face, gently and then less gently. Baldy was already up the beach, shouting at Coast Guards.

But the bodies on the sand, Porky's body, our four bodies, were no longer alone. Spectators in coats over pajamas. A man with a flashlight. A woman who'd been on her porch when the air-raid siren went and now stood at the dune line with her hand over her mouth, looking at the long churn of water where the giant had been and then at us.

The man with the flashlight came over. "Was that you?" he asked.

It is a terrible question. There is no good answer.

~ porky_returned = true
-> withdrawal_check

=== direct_sub_path ===
A long minute. Then another. Porky's body lay inert. You could hardly tell that he wasn't dead. I could feel Lisbeth's gaze roving Baldy and me like we were a couple of murderers.

And then nothing dramatic happened, which was exactly what we'd been hoping for. No air-raid siren. No cascade. Just minutes ticking by, and Porky's body breathing slowly on the sand, and the suggestion, somewhere out in the dark water, of a German submarine quietly going where its Commander was now telling it to go.

"He's in," I murmured.

"He's in," Baldy agreed.

After perhaps four minutes there was a low, distant sound. Not an explosion exactly, more a thump, the kind of sound water makes when something large under it has stopped being intact. A few seconds later, another thump.

Porky's body twitched and his eyes opened, dazed.

"It worked," he whispered. "Ray, it worked. The Commander, I had him. We were running it onto the rocks. The crew didn't see it coming. Then I got out."

~ porky_hosts += sub_commander
~ sub_possessed = true
~ porky_returned = true
-> direct_aftermath

=== direct_aftermath ===
Baldy was on his feet. "Now listen, the U-boat Commanders are still out there. All we have to do —"

+ [That's enough for one night. One sub gone is one sub gone.] -> direct_retreat
+ [Do it again. Now. While the body's warm and the gift is awake.] -> direct_press
+ [Get out before this stretch of beach figures out who we are.] -> direct_scattered

=== direct_retreat ===
"That's enough for one night," I said, and I was surprised at how much I meant it. "One sub is one sub. We come back tomorrow. And then again after until we get these Nazis."

Lisbeth let out a breath I hadn't heard her holding.

We helped Porky stand. He was wobbly but on his feet. We walked back along the dunes, the four of us, very quietly, the way you walk when you have just gotten away with something and you are not yet sure with what.

-> withdrawal_check

=== direct_press ===
"Once more," I told Porky. "While we know it works."

Porky looked at Lisbeth. She didn't say anything. She looked at the water.

"All right," Porky said. "Once more."

He stretched out again. Concentrated. Twitched. Went limp.

We waited. A long time, this time. Long enough that Baldy and I stopped talking and just sat. The wind kept picking up. Far out — closer than the last one — another low thump. And another, fainter, farther. The sub had taken at least two of them with it. We waited for Porky to come back.

+ [He came back. Eyes open, breathing fast, sweating. Close, he said. Close.] -> direct_press_safe
+ [He didn't come back. The body on the sand stopped breathing.] -> direct_press_lost

=== direct_press_safe ===
He came back. Eyes open, breathing fast, sweating.

"Close," he said. "I almost — Ray, I almost didn't make it. They had a crewman on him. I think the crewman shot him. I got out maybe a half-second before."

But he had gotten out. And down at the rocks, where the first sub had run aground, there was now another. And out beyond it, the ocean was quietly minus a third.

~ porky_returned = true
-> withdrawal_check

=== direct_press_lost ===
He didn't come back.

I am putting it that simply because the alternatives, he was in too long, the withdrawal failed, the explosion took him with it, are all true and none of them are sufficient. The body on the sand kept breathing for a few minutes more, and then it stopped. Lisbeth was holding his hand. We were too far from any kind of help that would have helped.

Out on the water, three submarines were not coming back to Berlin.

~ porky_returned = false
-> withdrawal_check

=== direct_scattered ===
~ secrecy_intact = false
We tried to wake him. Lisbeth slapped his face, gently and then less gently. Baldy was already up the beach, shouting at Coast Guards.

But the bodies on the sand, Porky's body, our four bodies, were no longer alone. Spectators in coats over pajamas. A man with a flashlight. A woman who stood at the dune line with her hand over her mouth, looking at the dark water where her radio had just told her something terrible was happening, and then at us.

The man with the flashlight came over. "Was that you?" he asked. "Are you doing this?"

It is a terrible question. There is no good answer.

~ porky_returned = true
-> withdrawal_check

=== withdrawal_check ===
~ act = morning_after
-> morning_after_intro

// =====================================================
// Act 4 — The Morning After (endings live here)
// =====================================================

=== morning_after_intro ===
The next day, Baldy and I made charts in regular military fashion, outlining our exact plan of campaign — or, in some versions of how the previous night had gone, we made no charts and pretended nothing had happened. We didn't see anyone else that afternoon or evening, but we had promised faithfully to report at my study by eleven p.m. right on the dot.

{
    - !secrecy_intact:
        -> ending_exposed
    - went_to_beach && !porky_returned:
        -> ending_porky_lost
    - went_to_beach && sub_possessed:
        -> ending_war_won
    - else:
        -> ending_quiet_love
}

// =====================================================
// Endings — each is one knot of prose terminating in a divert to its END_* knot.
// =====================================================

=== ending_quiet_love ===
"Well," I said. "Here you are. That's fine. And you look in good shape for a swell night's work, Porky."

"Yes, sir," Porky agreed. "I'm all right. But you see, sir, there's er…something we want to tell you."

That sir sounded sort of queer, but I admit I didn't get the idea.

"He loves me and I love him and so it's all settled," Lisbeth said.

Baldy looked startled. What I looked like I don't know.

"What's all settled?" I demanded.

"Us, er…we're engaged," Porky stammered.

"It absolutely is," Lisbeth beamed. "He loves me and I love him. Definitely."

To say I was nonplussed would be putting it mildly. But I have always prided myself on having a true sense of values. What's the problem of a daughter compared to the problem of winning the war? Nothing. Nothing at all.

"Well, we'll talk about that later," I decided firmly. "Right now we've got a war on our hands. Come on, let's get going."

But Porky didn't look at all as though he were ready to start.

"Well," he said, "that's another thing I have to tell you." He looked very pleased. "I haven't got it any more. I've lost it."

Baldy came to life. "What's that mean? What in the devil haven't you got any more? What have you lost?"

"My gift. That's what you called it," Porky said. "It's gone. Vanished. I can't do it any more. I tried, honest I did, but it's certainly gone."

Lisbeth made an expressive gesture like one who wants to indicate that a fairy has just flown out the window.

"He tried," she said. "He really did."

"Because now your soul and heart and ego and such are all tied up with Lisbeth," Baldy said sarcastically.

"That's it," Lisbeth retorted. "And you don't need to be sarcastic about it. He and I figured it all out. Why would his ego want to roam abroad when it's in my keeping, forever?" She and Porky were holding onto each other's hands and gazing with that dying-calf look.

And there you are. I'm sorry about not being personally able to win the war, but you can see, there wasn't a thing I could do about it.
-> END_quiet_love

=== ending_war_won ===
"Well," I said. "Here you are. Ready for round two?"

Porky nodded. He looked tired but steady. Lisbeth, beside him, was holding his hand tightly enough that I could see the white of her knuckles. She didn't say anything.

We went out that night, and the night after, and the night after that. The sub came up on the rocks. Or it didn't come up at all and we found out a week later from a paper, a paper we couldn't believe printed it but they did, that two German submarines had been recovered off our coast in conditions the Navy described as "consistent with internal sabotage." The German command, the article speculated, had a leak. They were spending more on counterintelligence than on torpedoes.

Porky kept doing it. We never told anybody. Lisbeth didn't speak to me much that month. She watched Porky like a person watching something she loved fall down a well in slow motion. He came back every time, but a little less of him, and we couldn't say it but we were paying for what we got, and we knew.

By the fourth month, the U-boat campaign was effectively broken. Hitler was rationing fuel for Atlantic operations. The papers said Allied strategy. The papers said improved sonar. The papers said a lot of things. Nobody said Porky.

I tried to write about it once, years later, and burned the manuscript when Lisbeth read three pages and walked out of the room.

There you are. We won the war. You're welcome. I won't be needing the credit.
-> END_war_won

=== ending_porky_lost ===
Lisbeth came in. I'd wished Porky was standing there beside her. She just stood in the doorway of my study with her coat still on and her face composed in the particular way faces compose themselves when there has been crying earlier and there will be crying later but right now there is something to be said.

"He never came back," she said.

I stood up. Baldy stood up.

"At the beach," she said. "Last night. He went in for the second sub. Or maybe it was the third, I lost count, I lost count, Dad. And eventually the body on the sand stopped breathing, and I don't know if it was the body or him or what, but the body stopped, and an hour later I was riding in an ambulance with a corpse, and I thought you should know."

Baldy sat down very slowly.

"Lisbeth," I started.

"No," she said. "Not yet. I don't want to hear it yet."

She told us the rest in a flat administrative voice. The hospital had it down as a heart attack. There would be a small funeral. His parents in Indiana didn't know about me, or her, or any of it. The boarding house room would need to be cleared.

She did not say you killed him. She did not have to. We sat with her in my study until the gray of morning came up against the window, and then she got up and put her coat on properly and left.

I have not, since, written about anything that mattered. I tell myself I will. But you can see, there isn't a thing I can do about it.
-> END_porky_lost

=== ending_exposed ===
The headline, when it came, was on the third page of the Daily News and ran eight columns wide:

SANDY HOOK "GIANT" SIGHTED, TWO COAST GUARDSMEN, FISHERMAN AGREE. NAVY DENIES!

There was a sketch. The sketch was reasonably accurate. There were quotes. The fisherman had been a hundred yards offshore in his boat. The two Coast Guardsmen had been a half-mile down the beach. They all said the same thing: a green man-shape, hundreds of feet tall, in the water.

What they did not see, but what other people did, was the three of us sitting around a body on the sand.

The reporters found Porky first. He was easy to find. Boarding house, hardware-salesman background, the kind of person you can locate by lunchtime if you know how to use a phone. He told them the truth, which was the worst possible answer. The Bellevue intake desk took down his particulars and a doctor I had never met made a determination I could not appeal.

Lisbeth held it together for two days. Baldy got a lawyer.

I held a press conference. I told them I was a writer of pulp fiction, that the entire affair was a publicity stunt of which I had been the principal architect, and that the green giant was a hoax of my devising whose mechanics I would not disclose because hoaxes are properly mysterious. The reporters wrote it up. They liked it. It was easier to print than the alternative.

Porky was released after eleven weeks, on the condition that he never speak of it. He doesn't. He and Lisbeth got married the following spring, in a small ceremony I did not attend because I was, by then, a footnote in someone else's expose, and I thought my presence would attract the wrong sort of attention.

I'm sorry about all of it. I don't expect to be believed.
-> END_exposed

// Terminal stubs — required for verify-ink's distribution parser to find each
// declared ending name. Each just terminates the story.

=== END_quiet_love ===
-> END

=== END_war_won ===
-> END

=== END_porky_lost ===
-> END

=== END_exposed ===
-> END
