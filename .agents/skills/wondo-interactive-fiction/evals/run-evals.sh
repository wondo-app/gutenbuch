#!/usr/bin/env bash
# =====================================================================
# Loop-rail end-to-end eval (task E3).
#
# Guards the headline claim of the loop-rail iteration: the skill's output
# is a hook-driven *loop*, not a branch-tree. Two positive fixtures model the
# two canonical loops from SKILL.md's walkthrough (the reinforcing `ledger`
# loop and the balancing `bond` loop); one negative fixture is a branch-tree
# that MUST trip the rail.
#
# For each positive fixture we assert:
#   (a) the constitution declares >=1 core loop (a Polarity field),
#   (b) the Ink contains a closed loop (a divert back to a prior label),
#   (c) the hook is read at a later beat (a {hook ...} conditional exists),
#   (d) verify-ink.ts passes with NO inert-hook and NO branch-tree warning.
# For the negative fixture we assert the rail FIRES (branch-tree warning).
#
# Note on scope: this validates representative artifacts of what the skill
# should produce. The skill itself is human+LLM-driven authoring, so we can't
# "run the skill" headlessly; these fixtures are the contract its output meets.
# Distribution gating is disabled here (--no-distribution) because the rail —
# not ending balance — is what this eval defends; the verifier's own fixtures
# cover distribution.
#
# E2 decision (recorded no-op): loop role and polarity are kept as PROSE design
# guidance (constitution markdown), NOT encoded as typed metadata. There is no
# constitution.ts schema in this repo to mirror into, and the rail is enforced
# by verify-ink.ts reading the prose declaration + the Ink. Revisit only if a
# typed constitution schema is introduced.
# =====================================================================
set -u

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$HERE/.." && pwd)"
VERIFY="$SKILL_DIR/scripts/verify-ink.ts"
FIX="$HERE/fixtures"
NODE_FLAGS="--no-warnings=ExperimentalWarning"

pass=0
fail=0

ok()   { echo "  PASS: $1"; pass=$((pass+1)); }
bad()  { echo "  FAIL: $1"; fail=$((fail+1)); }

run_verify() {
  # $1 = ink file ; prints combined stdout+stderr
  node $NODE_FLAGS "$VERIFY" "$1" --no-distribution 2>&1
}

assert_positive() {
  local name="$1" ink="$2" hook="$3"
  local const="${ink%.ink}-constitution.md"
  echo "=== positive: $name ==="

  # (a) constitution declares a core loop
  if grep -qiE 'Polarity' "$const" && grep -qiE 'Core[- ]?loop' "$const"; then
    ok "(a) constitution declares a core loop"
  else
    bad "(a) constitution declares a core loop"
  fi

  # (b) closed loop: a divert back to a gather/stitch label or the knot itself
  if grep -qE '\->\s*[A-Za-z_][A-Za-z0-9_]*\.[A-Za-z_]' "$ink" || grep -qE '\->\s*(top|door|hub)\b' "$ink"; then
    ok "(b) Ink contains a divert-back (closed loop)"
  else
    bad "(b) Ink contains a divert-back (closed loop)"
  fi

  # (c) hook read at a later beat
  if grep -qE "\{[^}]*\b${hook}\b" "$ink"; then
    ok "(c) hook '${hook}' read in a {…} conditional"
  else
    bad "(c) hook '${hook}' read in a {…} conditional"
  fi

  # (d) verifier clean of inert-hook / branch-tree
  local out; out="$(run_verify "$ink")"
  local code=$?
  if [ "$code" -ne 0 ]; then
    bad "(d) verify-ink exits 0 (got $code)"; echo "$out" | sed 's/^/      /'
  elif echo "$out" | grep -qiE 'Inert hook|Branch-tree'; then
    bad "(d) verify-ink free of inert-hook / branch-tree warnings"
    echo "$out" | grep -iE 'Inert hook|Branch-tree' | sed 's/^/      /'
  else
    ok "(d) verify-ink clean (no inert-hook / branch-tree)"
  fi
}

assert_negative() {
  local name="$1" ink="$2"
  echo "=== negative: $name (must trip the rail) ==="
  local out; out="$(run_verify "$ink")"
  if echo "$out" | grep -qiE 'Branch-tree|Inert hook'; then
    ok "rail fired on branch-tree fixture"
  else
    bad "rail did NOT fire on branch-tree fixture"
    echo "$out" | sed 's/^/      /'
  fi
}

assert_positive "ledger (reinforcing)" "$FIX/ledger.ink" "ledger"
assert_positive "ward (balancing)"     "$FIX/ward.ink"   "bond"
assert_negative "branch-tree"          "$FIX/branch-tree.ink"

echo
echo "==================================="
echo "eval result: $pass passed, $fail failed"
echo "==================================="
[ "$fail" -eq 0 ]
