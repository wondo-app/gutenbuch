# Mechanic-Hook Cheatsheet (Tier 1, Ink form)

The eleven hooks below are the **Tier 1 / Built-In** mechanic hooks from the spec-kit Game Narrative Writing preset:
<https://github.com/adaumann/speckit-preset-game-narrative-writing/blob/main/game-narrative-writing/README.md#tier-1-hooks-built-in>

Wondo Quick Outline emits **only Tier 1 hooks**. Every Gate 2 declaration's trailing `// <hook>` comment must be one of these names. The hook tells future readers (and validators) WHY a variable exists — what mechanic it serves — independent of how the variable is typed in Ink.

## The eleven Tier 1 hooks, in Ink

Each row shows the canonical Ink declaration form for that hook plus a typical mutation or read pattern. The `~` mutation lines belong on their own line in a knot body, never inline with prose. Conditional reads use the `{var: …}` family from the Ink cheatsheet.

| Hook | What it tracks | Ink declaration | Typical use |
|---|---|---|---|
| `flag` | Boolean state — has X happened, is Y true | `VAR alarm_triggered = false  // flag` | `~ alarm_triggered = true` · `{alarm_triggered: Sirens. \| Quiet.}` |
| `counter` | Numeric state — pressure, score, accumulation | `VAR heat_level = 0  // counter` | `~ heat_level += 15` · `{heat_level > 50: They have your face.}` |
| `visited` | Has the player been to this place / scene | `LIST locations = library, attic, garden  // visited` | `~ locations += library` · `{ library ? locations: You know this room. }` |
| `inventory` | Player items the protagonist carries | `VAR has_keycard = false  // inventory` | `~ has_keycard = true` · choice gate `{ has_keycard } -> open_door` |
| `timer` | Countdown / time pressure | `VAR escape_seconds = 60  // timer` | `~ escape_seconds -= 10` · `{escape_seconds <= 0: Too late. -> END_caught}` |
| `trust` | NPC relationship value (0–100 by convention) | `VAR insider_trust = 50  // trust` | `~ insider_trust += 20` · `{insider_trust < 30: She watches you sideways.}` |
| `currency` | Spendable resource (credits, coin, rations) | `VAR credits = 5000  // currency` | `~ credits -= 500` · choice gate `{ credits >= 500 } -> bribe_guard` |
| `npc_state` | NPC mood, status, or named string state | `VAR insider_mood = "calm"  // npc_state` | `~ insider_mood = "panicked"` · `{insider_mood == "panicked": Her hands shake.}` |
| `ending_condition` | Boolean gate that controls which ending is reachable | `VAR vault_secured = false  // ending_condition` | `+ [End the run.] { vault_secured } -> END_clean_exit` |
| `choice_memory` | Remembers a specific player decision | `VAR chose_stealth = false  // choice_memory` | `~ chose_stealth = true` · `{chose_stealth: She remembers the silence.}` |
| `clue` | Discovered piece of mystery information | `VAR vault_location_known = false  // clue` | `~ vault_location_known = true` · `{vault_location_known: You know the hallway.}` |

## Hooks live in loops (so a scaffold promotes cleanly)

A hook only does work inside a **loop**: the reader acts, the hook mutates, and the world *reads the changed hook back* on a later beat. A hook that is mutated (`~ var = …`) but never read in a `{var: …}` conditional — or read but never mutated — is **inert**: it looks like state but does nothing. The full Wondo Interactive Fiction skill (and its `verify-ink` checker) flags inert hooks and refuses a story whose hooks never close a loop. So a Quick Outline scaffold stays promotable by following one rule:

> **Every hook you declare must be both mutated *and* read somewhere downstream.** The "Typical use" column above shows both halves (`~` mutation · `{…}` read) for exactly this reason — emit both, not just the declaration.

Two terms travel with the hook vocabulary so a promoted scaffold lines up with the full skill:

- **Loop** — the repeated reader action a hook powers (work each door; ask each question; spend each ration). If you can't say what the reader does over and over that moves a hook, the hook is probably decoration.
- **Polarity** — whether the loop **accelerates** (reinforcing — each pass easier, the slide) or **resists** (balancing — each pass costlier, the climb). You don't need to declare polarity in a quick outline, but pick mutation directions that match the feeling: a complicity counter that only climbs reads as a slide; a scarcity `currency` that only drains reads as a tightening grind.

This is the *vocabulary* only — the full loop-declaration method (the seven-field Core-Loop Declaration) lives in the Interactive Fiction skill. Quick Outline just needs to avoid emitting hooks that method would reject.

## Display directives (Wondo runtime)

Three Wondo runtime tags can follow the hook on the same line to make a value reader-visible. Choosing a directive is independent of choosing a hook.

- `# DISPLAY` — generic; surfaces the value in the reader's status area. Works with any hook (`counter`, `trust`, `currency`, `timer`, …).
- `# PLACES` — Wondo shorthand for a `visited` LIST. Renders the explored-places panel.
- `# ITEMS` — Wondo shorthand for an `inventory` VAR. Renders the items-collected panel.

Declarations without a directive stay hidden — the runtime tracks them but does not render them.

```
VAR has_keycard = false  // inventory       # ITEMS
VAR heat_level = 0       // counter         # DISPLAY
LIST locations = library, attic, garden  // visited  # PLACES
VAR alarm_triggered = false  // flag                 (hidden)
```

## Hook vs. Ink type — which is which

- **Type** (`VAR int`, `VAR bool`, `VAR string`, `LIST`) is an Ink concern — it tells the runtime how to store the value.
- **Hook** (`flag`, `counter`, …) is a story concern — it tells future readers what game-design role the variable plays.

A `VAR has_keycard = false` is a `flag` if it gates a door once, an `inventory` if it's a portable item, a `clue` if it represents knowledge the protagonist carries. Pick the role the variable actually plays in the story; if two fit, pick the primary one and leave a comment.

## What's not in scope

- **Tier 2 hooks** — combat stats, multi-stage timers, faction reputation matrices, and other extensions in the spec-kit's open Tier 2 schema. The bundle stays at Tier 1 to keep the small-LLM gate predictable. If a story needs something outside the eleven, model it with the closest fit (`flag`, `counter`, `npc_state`) and leave a TODO for the human author.
- **Hook composition** — one declaration, one hook. If a value serves two purposes, pick the primary mechanic.
- **Engine translation** — the spec-kit README also shows SugarCube forms for each mechanic. Wondo Quick Outline is Ink-only, so this cheatsheet skips them.
