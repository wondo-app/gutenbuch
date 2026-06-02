// CONSTITUTION: ledger-constitution.md
// Reinforcing core loop: each collection makes the next easier (the slide).
// Endings (locked at Phase 4):
//   END_collected — target 50% — you cleared the route, and lost something
//   END_walked    — target 50% — you walked away, and kept it

VAR ledger = 0
# OBSERVE: ledger

-> route

=== route ===
- (door)
Another door on the route. {ledger > 0: The chain rattles before you even knock.}
{ledger >= 3: -> nightfall}
+ [Collect in full] -> collect
+ [Soften the terms] -> soften
+ [Walk away] -> walk

=== collect ===
~ ledger += 2
The money, and the silence after it.
-> route.door

=== soften ===
~ ledger += 1
You take less than the quota wants.
-> route.door

=== walk ===
You leave the last door unknocked.
-> END_walked

=== nightfall ===
The route runs out of doors. {ledger >= 4: You collected everything that could be collected.}
-> END_collected

=== END_collected ===
You made quota. You are not sure what it cost.
-> END

=== END_walked ===
You go home lighter, and poorer.
-> END
