# `verify-ink.ts` reference

Wondo gamebook verifier. Compiles a `.ink` file with `inkjs.Compiler` (programmatic, in-process — no CLI binary), then runs N seeded random walks. Compares ending distribution against the `// Endings (locked at Phase N):` block (the regex also accepts the legacy `Gate N` label, any digit; tolerates skill-version drift).

The static phase also emits two non-gating warnings tied to the emotion-first reframe: a **deprecated display directive** warning when it sees `# DISPLAY`/`# ITEMS`/`# PLACES` (migrate to `# OBSERVE` + `# TOOLBAR`), and an **`# OBSERVE` awareness** warning when `# OBSERVE: var` names something not declared as `VAR`/`LIST`.

Source: `.agents/skills/wondo-interactive-fiction/scripts/verify-ink.ts`.
inkjs cache: `~/.cache/wondo-gamebook/node_modules/inkjs` (auto-installed on first run; ~30 MB).

## Parity with Wondo's publish-time simulator

The distribution phase (phase 4, `runDistribution()`) is the **local twin of Wondo's publish-time ending-distribution simulator** — Wondo's in-browser Web Worker `dist-walk.worker.ts`. `verify-ink.ts` is the single Node implementation of that simulator (no duplicate worker is vendored into this skill — the two just have to stay in sync). They run the *same* simulation:

- **Same probe tags** — both inject `# __VERIFY_INK__:<knot>` at every knot/stitch header (`injectProbeTags`), then read `currentTags` after each `Continue()` to classify the terminal knot. `state.currentPathString` is unreliable at story end, so the tag probe is the only faithful knot tracker — and both use it identically.
- **Same PRNG** — mulberry32, seeded `a = seed >>> 0`, advanced with `0x6d2b79f5`.
- **Same per-run seed** — `deriveSeed(master, i) = (Math.imul(master, 0x9e3779b1) + i) | 0`.
- **Same walk loop** — drain `Continue()`, then `ChooseChoiceIndex(floor(rng() * choices.length))`, 5000-step cap, terminal classified by `classifyTerminal` (`END_*` → that ending; otherwise `__terminal:<knot>` / `__max-steps` / `__error`).

Because the algorithm is identical, **a clean local run predicts a clean publish**, and passing the *same* master seed (`--seed`) to `verify-ink.ts` reproduces a specific Wondo walk set exactly (deterministic parity). `verify-ink.ts` adds, on top of the raw counts, the publish rubric Wondo applies on the other side: the 1–60% ending band (`HARD_LOWER_PCT`/`HARD_UPPER_PCT`), the 5% knot-reach floor, and drift tolerance — the worker returns raw `endingCounts`/`knotReach`; the verifier turns them into pass/fail verdicts.

**One intentional divergence.** `verify-ink.ts` *pre-seeds* its `knotReach` map with every knot found in the source, so a knot reached on **0** runs still appears (at 0.0%) and trips the buried-knot floor. Wondo's worker only counts knots it actually reaches. The pre-seeding makes the local check *stricter* (it catches a totally unreachable knot the raw worker would silently omit) — never weaker. Keep the two in sync if Wondo's worker changes; the constants above (`0x9e3779b1`, `__VERIFY_INK__:`) are the contract.

## Two-file output

The `wondo-interactive-fiction` and `wondo-rework` skills both emit two monolithic `.ink` files per story — `{slug}-outline.ink` (Phase A) and `{slug}.ink` (Phase B) — with no `INCLUDE` directives. Run the verifier **twice**, once per file: the outline run is the hard gate that authorizes Phase B, and the prose run is the final ship check.

## INCLUDE resolution (legacy, unused by these skills)

The script does support `INCLUDE` resolution for files that contain such directives: on startup, it reads the file, finds every `^[ \t]*INCLUDE[ \t]+<path>$` line, recursively reads each referenced file (paths resolve relative to the parent), and inlines content in place. The INCLUDE line itself is replaced with `// [resolved INCLUDE: <path>]` so inkjs's Compiler sees a single fully-inlined source rather than re-loading. Cycles short-circuit (already-visited files return empty).

The current Wondo skills produce monolithic outputs, so this path runs but finds nothing — the stderr file-count line is suppressed when only one file is read. Keep the resolver in place for compatibility with hand-written or legacy multi-file stories.

## Run

```
node --no-warnings=ExperimentalWarning \
  .agents/skills/wondo-interactive-fiction/scripts/verify-ink.ts <ink-file> [flags]
```

Node 22+ required; Node 24 has direct `.ts` execution as a stable feature.

## Flags

| Flag | Default | Effect |
|---|---|---|
| (positional) `<ink-file>` | required | Path to `.ink` source |
| `--runs <n>` | `400` | Distribution-walk count. `<100` suppresses gating and prints informational only. |
| `--seed <n>` | `hash(file mtime ^ size)` | Master seed; derived per-run as `(master * 0x9E3779B1 + i) | 0`. Same file → same seed sequence across runs. |
| `--max-steps <n>` | `5000` | Step cap per walk (Continue + ChooseChoiceIndex). Walks exceeding it classify as `__max-steps`. |
| `--strict-reach` | off | Escalate `<5%` knot-reach warnings to gating failures (exit 2). |
| `--no-distribution` | off | Skip phase 4. Equivalent of the legacy bash 1-walk pre-flight. |
| `--no-static` | off | Skip phase 3 regex checks. Use only when re-running after a known-fixed static issue. |
| `--quiet` | off | Stdout collapses to `verify-ink: PASS` / `FAIL — <phase>`. Stderr suppressed too. |
| `--json` | off | Stdout becomes the full report as JSON. Use for CI parsing. |
| `--cache-dir <path>` | `$WONDO_GAMEBOOK_CACHE` then `~/.cache/wondo-gamebook` | inkjs install location. |
| `--seed-run <n>` | unset | Replay only walk `n` from the master seed (debug aid; implies `--runs 1`). |
| `--help`, `-h` | — | Print usage. |

## Exit codes

| Code | Meaning |
|---|---|
| 0 | All gating phases passed. |
| 1 | Compile failed, smoke walk errored / hit max-steps, or static phase found a structural error (dangling divert, etc.). |
| 2 | Distribution rubric failed: a declared `END_*` outside 1–60% on N≥100 runs, or never reached. With `--strict-reach`, also fires for any named knot reached <5%. |
| 64 | Bad invocation (unknown flag, missing positional). |
| 66 | Input file not found / unreadable. |
| 69 | npm bootstrap failed (npm not on PATH, cache dir not writable). |
| 70 | inkjs version mismatch (Compiler/Story not exported). |

## Pipeline (in order; short-circuits on first gating failure)

1. **Argv & file checks** — exit 64/66 on bad CLI.
2. **INCLUDE resolution** — `resolveIncludes()` reads the primary file and transitively inlines every `INCLUDE <path>` directive. Returns the merged source plus a list of resolved file paths (primary + each INCLUDE) for the stderr count.
3. **inkjs bootstrap** — install if `~/.cache/wondo-gamebook/node_modules/inkjs/dist/ink-full.js` missing. Loaded via `createRequire` from cache `package.json`, imported as `inkjs/full`.
4. **Static checks** (regex on resolved source) — runs *before* compile. Errors gate (exit 1). Warnings print but don't gate. Sees knots from every INCLUDEd file.
5. **Compile** via `new ink.Compiler(taggedSource).Compile()`. Source is rewritten in memory to inject `# __VERIFY_INK__:<knot>` tags into every knot and `# __VERIFY_INK__:<knot>.<stitch>` into every stitch — disk source untouched. Compiler operates on the inlined source so no fileHandler is required.
6. **Smoke walk** — one walk with seed `deriveSeed(masterSeed, 0xb007)`. Failure → exit 1. A 1-step walk landing in `__terminal:unknown` typically means `-> start` is positioned after the knot definitions (or, in legacy multi-file stories, after the `INCLUDE` block).
7. **Distribution** — N walks via `new ink.Story(json)` per walk, mulberry32 PRNG for choice picks, `story.currentTags` filtered for the probe prefix to track per-walk knot reach and terminal classification.
8. **Report** — human (default), `--quiet`, or `--json`.

## Loop-rail checks

The skill's center of gravity is the hook-driven interaction **loop** (SKILL.md Step 2.5): the reader acts, a hook mutates, the world re-renders, the reader feels the change, and acts again. A hook that never closes a loop is inert decoration on a branch-tree. The verifier enforces this with four checks — three in the static phase (regex/graph on the ink), one in constitution-alignment (where the loop's declared *intent* lives).

| # | Check | Where | Severity | Fires when |
|---|---|---|---|---|
| 1 | **Inert hook** | static | warn | A declared `VAR`/`LIST` is mutated (`~ name …`) but never read back (no `{… name …}` conditional/interpolation, no `# OBSERVE: name`, no `value={name}`) — or read but never mutated. Either way it does no loop work. |
| 2 | **Open loop** | static | **error (exit 1)** | A knot diverts back on itself (self-divert, or a back-edge to a same-knot stitch/gather label) with *no* threshold guard (`{var >= N: -> exit}` / any `{…: -> …}`) and *no* choice diverting out of the loop. The loop can only end by exhausting sticky choices. Conservative (within-knot only) because it gates; cross-knot runaway loops are caught by the smoke walk's step cap. |
| 3 | **Branch-tree** | static | warn | No loop exists *anywhere* (cycle detection over the knot divert graph finds no knot reachable from itself) yet ≥1 hook is declared — the hooks are almost certainly inert. The headline failure the rail exists to catch. |
| 4 | **Declared-but-unbuilt loop** | constitution-alignment | warn (gates with `--strict-craft`, exit 3) | The constitution's Core-Loop Declaration names a loop (a `Polarity:` field) but the ink builds none (`StaticResult.hasLoop` is false). The rail's promise — a declared loop is actually built — is unkept. The message echoes the declared polarity for context. |

**Loop = cycle.** Check 3's `hasLoop` is a true cycle detection (three-color DFS) over a graph whose nodes are knots and whose edges are diverts (stitch targets resolve to their parent knot). This catches both within-knot loops (`-> top`) and the canonical cross-knot scaffold (`hub -> action_knot -> hub.top`). `hasLoop` is threaded out of `runStaticChecks()` on `StaticResult` so the alignment phase can run check 4 against it.

**Why polarity isn't a source-only check.** Polarity (reinforcing vs balancing) is *intent* — whether the same hook should feel like the slide or the climb. It cannot be read off the ink (a signed opposition-axis counter moves both directions by design — that's the canonical complicity recipe, not a bug). So check 4 lives in the alignment phase, where the constitution's declaration is available, and only flags the unambiguous case: a loop declared but not built.

## Knot tracking

`state.currentPathString` is unreliable: nulls at story end, and skips `END_*` knots when execution diverts inside a single `Continue()`. The script works around this by injecting probe tags at compile time and reading `story.currentTags` after each `Continue()`. Tag prefix is `__VERIFY_INK__:` (constant `PROBE_TAG_PREFIX` near the top of the file).

To debug what was tracked: `--json` emits `{ endings, knotReach }` arrays directly; for a single walk, `--seed-run <n> --runs 1 --json` is reproducible.

## Tunable thresholds

These are file-top constants in `verify-ink.ts`. Edit there if Wondo's rubric changes:

| Constant | Default | What it gates |
|---|---|---|
| `HARD_LOWER_PCT` | `1` | Declared ending below this % → fail |
| `HARD_UPPER_PCT` | `60` | Declared ending above this % → fail |
| `DRIFT_TOLERANCE_PCT` | `10` | `|seenPct - target| >` this → warn (non-gating) |
| `KNOT_REACH_FLOOR_PCT` | `5` | Knot below this → warn, or fail with `--strict-reach` |
| `LOW_N_THRESHOLD` | `100` | Below this run count, distribution gating is suppressed |

## Extending

Future improvements likely land in these spots:

- **More static checks** — extend `runStaticChecks()`. Each new rule pushes a `Diagnostic` with severity `error` (gates) or `warn` (informational). Pattern: regex on `source`, append diagnostics, return `hasError` if any error severity present.
- **More terminal classifications** — `classifyTerminal()` currently emits `END_*`, `__max-steps`, `__error`, `__terminal:<knot>`. Add new bucket names for new pathological end states; the reporter sorts them after declared endings automatically.
- **Targeted-strategy walks** (analogue of `validate2.js`'s cautious / sells-out / press-first paths) — likely a separate script `verify-paths.ts` next to this one rather than a flag here. Out of scope for the gating verifier.
- **Ink runtime callbacks** — `story.onMakeChoice`, `story.onChoosePathString`, `story.onDidContinue` are usable for richer trace data if a future check needs per-choice telemetry. Probe in `.context/verify-ink-fixtures/probe*.js` already exercises these.
- **Endings-block parser** — `parseGate3()` (legacy name; the regex matches `(?:Gate|Phase)` and any digit, e.g. `Gate 4` or `Phase 4`). Accepts `—`, `-`, `–` between ending name and `target N%`. Add new dash variants or whitespace tolerances there if author conventions drift.
- **INCLUDE resolver** — `resolveIncludes()` follows `^[ \t]*INCLUDE[ \t]+<path>$` directives, resolves paths relative to the file's directory, and inlines content with a `// [resolved INCLUDE: <path>]` marker. Visited-set short-circuits cycles. Extend here for recursive INCLUDE search paths or other resolution strategies.
- **Bootstrap path** — `ensureInkjs()` is the single point for changing the cache layout. Keep the dir name `wondo-gamebook` — renaming costs every existing user a fresh 30 MB install.

## Test fixtures

Synthetic fixtures live in `.context/verify-ink-fixtures/` (gitignored, not part of the skill). Six cases cover happy / static-error / distribution-fail / max-steps / legacy-no-Gate3 / canonical-Gate3-example. Re-run after any change:

```
for f in happy dangling-divert skewed infinite legacy example-gate3; do
  node --no-warnings=ExperimentalWarning \
    .agents/skills/wondo-interactive-fiction/scripts/verify-ink.ts \
    ".context/verify-ink-fixtures/$f.ink" --quiet
  echo "  exit=$?"
done
```

Expected exits: `0 1 2 1 0 0`.
