// NEGATIVE FIXTURE — this is a branch-tree, not a looped story. It MUST trip
// the loop-rail checks: a hook is declared but no knot diverts back, so the
// hook is inert and the "Branch-tree" warning must fire. The eval asserts this
// fixture FAILS the rail; if it ever passes clean, the rail has regressed.
// Endings (locked at Phase 4):
//   END_a — target 50% — one way
//   END_b — target 50% — another

VAR mood = 0
# OBSERVE: mood

-> start

=== start ===
A fork in the road. {mood: you feel it.}
+ [Take the left path] -> left
+ [Take the right path] -> right

=== left ===
~ mood = 1
The left path narrows.
-> END_a

=== right ===
The right path widens.
-> END_b

=== END_a ===
You arrive, somewhere.
-> END

=== END_b ===
You arrive, elsewhere.
-> END
