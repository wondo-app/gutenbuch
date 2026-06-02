// CONSTITUTION: ward-constitution.md
// Balancing core loop: the deeper the bond, the more each visit costs (the climb).
// Endings (locked at Phase 4):
//   END_stayed — target 50% — you were there at the end
//   END_left   — target 50% — you stepped out before dawn

VAR bond = 0
# OBSERVE: bond

-> ward

=== ward ===
- (top)
You sit with him. {bond > 0: He looks at you differently now.}
{bond >= 2: -> last_request}
+ [Ask about his life] -> deepen
+ [Tend the machines] -> deepen
+ [Step out for air] -> END_left

=== deepen ===
~ bond += 1
A closed answer becomes a story. The room feels warmer, and heavier.
-> ward.top

=== last_request ===
He asks one last thing of you, and you understand what staying has cost.
-> END_stayed

=== END_stayed ===
Dawn finds you still in the chair.
-> END

=== END_left ===
The corridor is cold and bright.
-> END
