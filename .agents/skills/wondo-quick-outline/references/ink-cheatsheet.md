# Ink syntax — the surface this skill teaches

The model is asked to use these features. The fewShots in `bundle.json` demonstrate every one of them so the model has patterns to imitate. Source: https://github.com/inkle/ink/blob/master/Documentation/WritingWithInk.md.

The intent is **expansive, not minimal** — when an author reads back the outline, they should see real game-dev patterns and absorb them.

## Knots

Top-level destinations.

```ink
=== knot_name ===
Prose body here.
-> next_knot
```

## Stitches

Subsections inside a knot. Divert into them as `knot.stitch`. Use when a knot has 2-4 closely-related sub-beats — teaches authors that knots can be small worlds, not just nodes.

```ink
=== arrival ===
You step off the train.
-> arrival.platform

= platform
The platform smells of rain.
-> arrival.exit

= exit
The street is quiet.
-> first_choice
```

## Choices

Sticky (`+`) re-appear on revisit; once-only (`*`) burn after first selection. Square brackets suppress text after the choice is taken — a small, powerful discipline for showing two different surfaces of the same moment.

```ink
+ [Knock anyway.] You knock anyway.
* [Slip the note under the door.] You slide it under, smooth as cards.
```

## Diverts

```ink
-> knot
-> knot.stitch
-> END        // story is over
-> DONE       // this thread is over (used inside threads/tunnels — rare in outlines)
```

## Nested flows / weaves with gather points

Indented choice trees that **converge at a gather** (`-` followed by an optional label). The canonical Ink pattern for "choices that branch and re-merge." Every outline this skill produces should contain at least one weave so authors learn the gather instinct.

```ink
=== porch ===
The porch is half-lit. You hear two people talking inside.

+ [Listen for a minute.]
    You hold your breath. They're talking about you.
+ [Knock now.]
    You rap twice. The voices stop.
+ [Walk away.]
    You turn down the path.
    -> walk_home

- (decided)
    Whatever you chose, the moment passes. The door opens.
    -> threshold
```

## Variables

```ink
VAR resolve     = 0           // int
VAR has_letter  = false       // bool
VAR partner     = "Maya"      // string — fine for protagonist names, location flavor, NPC tells
```

## Mutations

Always on their own line. **Never mid-prose** — the #1 footgun the model is reminded about.

```ink
~ resolve += 1
~ has_letter = true
~ partner = "Marcus"
```

## Conditional text — the full family

Far richer than if/else. Each form is a different game-dev idea about *time and repetition*.

```ink
// Basic toggle
{has_letter: You still feel the envelope in your pocket. | Your hand finds nothing.}

// Sequences — advance once per visit, then stick on the last
You knock. {The door creaks. | The door creaks again, slower. | Nothing answers.}

// Cycles — loop forever
The lighthouse beam sweeps {& red | blue | green} across the wall.

// Once-only — show the line the first time, then vanish
{!Mara watches you from the kitchen.}

// Shuffles — random per visit
Above you, a gull cries {~ once | twice | not at all}.
```

## Lists

Typed enums. Useful for places, moods, factions.

```ink
LIST locations = (kitchen, alley, rooftop)
~ locations += alley     // mark visited
{ alley ? locations: You've been here. | Fresh territory. }
```

## Comments

```ink
// Endings (locked at Gate 4): three values-named outcomes
// ASSET: cover — neon-soaked rain over the marina
```

This skill uses comments heavily — every gate emits a comment block that downstream tools (e.g. `wondo-pixellab-assets`) parse.

## Out of scope

These exist in Ink but are not in the cheatsheet — the small LLM doesn't need them, and authors of 20-30-knot outlines won't either:

- Functions (`=== function name ===`)
- Tunnels (`-> knot ->`)
- Threads (`<- thread`)
- External bindings
- `INCLUDE` (this skill emits a single file)
- List arithmetic
