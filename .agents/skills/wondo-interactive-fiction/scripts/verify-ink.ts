#!/usr/bin/env -S node --no-warnings=ExperimentalWarning
// verify-ink.ts — compile a Wondo .ink file and probe it with N random walks.
//
// Replaces the legacy verify_ink.sh. Compiles once with inkjs's in-process
// Compiler, then re-instantiates Story from compiled JSON for each of N
// walks (default 400) — the same probe Wondo's Insights simulator runs at
// publish time. Reports an ending-distribution table compared against the
// `// Endings (locked at Phase N):` block in the source (also accepts the
// legacy `Gate N` label).
//
// Phases run in order; the runner short-circuits on the first gating
// failure so authors don't see static errors buried under 400 walk failures.

import { execSync } from "node:child_process";
import { existsSync, mkdirSync, readFileSync, statSync, writeFileSync } from "node:fs";
import { createRequire } from "node:module";
import { homedir } from "node:os";
import { dirname, join, resolve as resolvePath } from "node:path";
import { fileURLToPath } from "node:url";

// =====================================================================
// Types
// =====================================================================

type Severity = "error" | "warn" | "info";

interface Diagnostic {
  severity: Severity;
  message: string;
  line?: number;
}

interface StaticResult {
  knots: Set<string>;
  stitches: Set<string>;
  choiceCount: number;
  divertCount: number;
  diagnostics: Diagnostic[];
  hasError: boolean;
  hasLoop: boolean;          // a knot diverts back to a prior label → an interaction loop exists
}

interface CompileResult {
  story: unknown;
  json: string;
  warnings: string[];
}

interface WalkResult {
  ok: boolean;
  steps: number;
  proseWords: number;
  terminal: string;
  reachedKnots: Set<string>;
  errorMessage?: string;
}

interface DistResult {
  endingCounts: Map<string, number>;
  knotReach: Map<string, number>;
  errorBuckets: Map<string, number>;
  runs: number;
}

interface EndingVerdict {
  name: string;
  count: number;
  pct: number;
  target: number | null;
  status: "ok" | "fail" | "warn-drift";
  message?: string;
}

interface KnotReachVerdict {
  name: string;
  pct: number;
  status: "ok" | "warn-low" | "fail-low";
}

// =====================================================================
// CLI
// =====================================================================

function usage(exitCode: number = 0): never {
  process.stderr.write(`Usage:
  verify-ink.ts <ink-file>
    [--runs <n>]            default 400
    [--seed <n>]            default = stable hash of (file mtime + size)
    [--max-steps <n>]       default 5000
    [--strict-reach]        gate on named knots reached <5%
    [--strict-craft]        gate on craft-rules / constitution-alignment warnings
    [--no-distribution]     skip the N-walk distribution phase
    [--no-static]           skip regex-based structural checks
    [--quiet]               only print one-line PASS/FAIL on stdout
    [--json]                emit full report as JSON on stdout
    [--cache-dir <path>]    override $WONDO_GAMEBOOK_CACHE / ~/.cache/wondo-gamebook
    [--seed-run <n>]        replay walk #n only (debug aid; implies --runs 1)
    [--help|-h]

Exits 0 on PASS; 1 on compile/runtime/static-error failure; 2 on
distribution-rubric failure; 3 on craft-rules failure (--strict-craft);
64/66/69/70 on invocation problems.
`);
  process.exit(exitCode);
}

interface Flags {
  inkFile: string;
  runs: number;
  seed: number;
  maxSteps: number;
  strictReach: boolean;
  strictCraft: boolean;
  noDistribution: boolean;
  noStatic: boolean;
  quiet: boolean;
  json: boolean;
  cacheDir: string;
  seedRun: number | null;
}

function parseArgs(argv: string[]): Flags {
  if (argv.includes("--help") || argv.includes("-h")) usage(0);
  if (argv.length === 0) usage(64);

  let inkFile: string | null = null;
  let runs = 400;
  let seed: number | null = null;
  let maxSteps = 5000;
  let strictReach = false;
  let strictCraft = false;
  let noDistribution = false;
  let noStatic = false;
  let quiet = false;
  let json = false;
  let cacheDir = process.env.WONDO_GAMEBOOK_CACHE ?? join(homedir(), ".cache", "wondo-gamebook");
  let seedRun: number | null = null;

  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    const next = () => {
      const v = argv[++i];
      if (v === undefined) {
        process.stderr.write(`verify-ink: ${a} needs a value\n`);
        process.exit(64);
      }
      return v;
    };
    switch (a) {
      case "--runs": runs = parseInt(next(), 10); break;
      case "--seed": seed = parseInt(next(), 10); break;
      case "--max-steps": maxSteps = parseInt(next(), 10); break;
      case "--strict-reach": strictReach = true; break;
      case "--strict-craft": strictCraft = true; break;
      case "--no-distribution": noDistribution = true; break;
      case "--no-static": noStatic = true; break;
      case "--quiet": quiet = true; break;
      case "--json": json = true; break;
      case "--cache-dir": cacheDir = next(); break;
      case "--seed-run": seedRun = parseInt(next(), 10); break;
      default:
        if (a.startsWith("--")) {
          process.stderr.write(`verify-ink: unknown flag ${a}\n`);
          process.exit(64);
        }
        if (inkFile === null) inkFile = a;
        else {
          process.stderr.write(`verify-ink: unexpected positional ${a}\n`);
          process.exit(64);
        }
    }
  }

  if (!inkFile) {
    process.stderr.write("verify-ink: missing <ink-file>\n");
    process.exit(64);
  }
  if (!existsSync(inkFile)) {
    process.stderr.write(`verify-ink: file not found: ${inkFile}\n`);
    process.exit(66);
  }

  if (seed === null) {
    const st = statSync(inkFile);
    seed = (Math.floor(st.mtimeMs) ^ st.size) >>> 0;
  }

  if (seedRun !== null) runs = 1;

  return {
    inkFile,
    runs,
    seed,
    maxSteps,
    strictReach,
    strictCraft,
    noDistribution,
    noStatic,
    quiet,
    json,
    cacheDir,
    seedRun,
  };
}

// =====================================================================
// PRNG (mulberry32) — seedable, no deps
// =====================================================================

function makeRng(seed: number): () => number {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) | 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

function deriveSeed(master: number, runIndex: number): number {
  return (Math.imul(master, 0x9e3779b1) + runIndex) | 0;
}

// =====================================================================
// inkjs bootstrap
// =====================================================================

interface InkJs {
  Compiler: new (source: string) => { Compile: () => InkStory };
  Story: new (json: string) => InkStory;
}

interface InkStory {
  canContinue: boolean;
  currentChoices: { text: string }[];
  currentTags: string[] | null;
  state: { currentPathString: string | null };
  hasError: boolean;
  currentErrors: string[];
  Continue(): string;
  ChooseChoiceIndex(idx: number): void;
  ToJson(): string;
}

// Tag prefix injected into every knot/stitch header so Continue()'s
// currentTags reveals which knot just ran. inkjs's currentPathString
// goes null at story end and skips knots when execution diverts inside
// a single Continue, so tags are the only reliable knot probe.
const PROBE_TAG_PREFIX = "__VERIFY_INK__:";

function ensureInkjs(cacheDir: string, quiet: boolean): InkJs {
  if (!existsSync(cacheDir)) mkdirSync(cacheDir, { recursive: true });

  const inkjsDir = join(cacheDir, "node_modules", "inkjs");
  if (!existsSync(inkjsDir)) {
    if (!quiet) process.stderr.write(`[verify-ink] installing inkjs into ${cacheDir} (one-time, ~30 MB)\n`);
    const pkgJson = join(cacheDir, "package.json");
    if (!existsSync(pkgJson)) {
      try {
        execSync("npm init -y", { cwd: cacheDir, stdio: "ignore" });
      } catch {
        process.stderr.write(`verify-ink: npm init failed in ${cacheDir}\n`);
        process.exit(69);
      }
    }
    try {
      execSync("npm install --silent inkjs", { cwd: cacheDir, stdio: "inherit" });
    } catch {
      process.stderr.write(`verify-ink: npm install inkjs failed\n`);
      process.exit(69);
    }
  }

  const fullJs = join(inkjsDir, "dist", "ink-full.js");
  if (!existsSync(fullJs)) {
    process.stderr.write(`verify-ink: inkjs install incomplete (${fullJs} missing). Try: rm -rf '${cacheDir}'\n`);
    process.exit(70);
  }

  const requireFromCache = createRequire(join(cacheDir, "package.json"));
  const mod = requireFromCache("inkjs/full") as Partial<InkJs>;
  if (!mod.Compiler || !mod.Story) {
    process.stderr.write(`verify-ink: inkjs version mismatch — Compiler/Story not exported\n`);
    process.exit(70);
  }
  return mod as InkJs;
}

// =====================================================================
// INCLUDE resolution — read primary + every transitively-included .ink
// file relative to the primary file's directory. Returns a single source
// string with INCLUDE lines neutralized (replaced with comments) so inkjs's
// Compiler — which itself tries to load INCLUDEs — sees the content already
// inlined and skips a second load attempt.
// =====================================================================

function resolveIncludes(primaryPath: string): { source: string; files: string[] } {
  const visited = new Set<string>();
  const files: string[] = [];

  function read(absPath: string): string {
    const normalized = resolvePath(absPath);
    if (visited.has(normalized)) return "";
    visited.add(normalized);
    files.push(normalized);
    let body: string;
    try {
      body = readFileSync(normalized, "utf8");
    } catch (e) {
      const msg = e instanceof Error ? e.message : String(e);
      process.stderr.write(`verify-ink: cannot read INCLUDE target ${normalized}: ${msg}\n`);
      return "";
    }
    const baseDir = dirname(normalized);
    const includeRe = /^[ \t]*INCLUDE[ \t]+(.+?)[ \t]*$/gm;
    const out: string[] = [];
    let lastIdx = 0;
    let m: RegExpExecArray | null;
    while ((m = includeRe.exec(body)) !== null) {
      out.push(body.slice(lastIdx, m.index));
      const includedSource = read(resolvePath(baseDir, m[1].trim()));
      out.push(`// [resolved INCLUDE: ${m[1].trim()}]\n`);
      out.push(includedSource);
      out.push("\n");
      lastIdx = m.index + m[0].length;
    }
    out.push(body.slice(lastIdx));
    return out.join("");
  }

  const source = read(resolvePath(primaryPath));
  return { source, files };
}

// =====================================================================
// Static checks (regex on source) — run BEFORE compile
// =====================================================================

const RESERVED_DIVERTS = new Set(["END", "DONE"]);

function runStaticChecks(source: string): StaticResult {
  const knotMatches = [...source.matchAll(/^===\s*(\w+)\s*===/gm)];
  const stitchMatches = [...source.matchAll(/^=\s+(\w+)\s*$/gm)];
  const choiceMatches = [...source.matchAll(/^\s*[*+]\s/gm)];
  // Strip line comments before scanning for diverts so a `->` inside a `//`
  // comment (e.g. a "Want -> need" premise note, or a prose-beat description)
  // isn't misread as a dangling divert.
  const sourceNoComments = source.replace(/\/\/[^\n]*/g, "");
  const divertMatches = [...sourceNoComments.matchAll(/->\s*([\w.]+)/g)];

  const knots = new Set(knotMatches.map((m) => m[1]));
  const stitches = new Set(stitchMatches.map((m) => m[1]));
  const allTargets = new Set([...knots, ...stitches]);
  const diagnostics: Diagnostic[] = [];

  // Dangling diverts → error
  const dangling = new Set<string>();
  for (const m of divertMatches) {
    const targetFull = m[1];
    if (!targetFull) continue;
    const head = targetFull.split(".")[0];
    if (RESERVED_DIVERTS.has(head)) continue;
    if (head === "->") continue;
    if (!allTargets.has(head)) dangling.add(head);
  }
  for (const t of dangling) {
    diagnostics.push({ severity: "error", message: `Dangling divert: -> ${t} (not declared as knot or stitch)` });
  }

  // Orphan knots → warn
  const referencedDivertHeads = new Set(divertMatches.map((m) => m[1].split(".")[0]));
  for (const k of knots) {
    if (k === "intro") continue;
    if (k === "start") continue;
    if (referencedDivertHeads.has(k)) continue;
    diagnostics.push({ severity: "warn", message: `Orphan knot: === ${k} === has no divert pointing to it` });
  }

  // Tilde with prose on the same line → warn
  // Use [ \t] (not \s) for inline-whitespace so the match cannot span a newline
  // into a legal `+ [Choice] -> target / \n    ~ var = expr` block.
  const tildeProse = [...source.matchAll(/^[^\n/]*\S+[ \t]+~[ \t]/gm)];
  for (const _m of tildeProse) {
    diagnostics.push({ severity: "warn", message: `Tilde directive appears mid-line; move to its own line so it isn't printed as prose` });
  }

  // Endings-block parseability check (warn-only on absence; error on malformed).
  // Tolerates any number and either label — early skill versions placed endings
  // at "Gate 3"/"Gate 4"; the emotion-first reframe locks them at "Phase 4".
  // The block content is what matters.
  const endingsHeader = /\/\/\s*Endings\s*\(locked\s*at\s*(?:Gate|Phase)\s*\d+\)/i;
  if (!endingsHeader.test(source)) {
    diagnostics.push({ severity: "warn", message: `No "// Endings (locked at Phase N):" comment block found — distribution will be informational only` });
  }

  // Deprecated display directives → warn. The fixed `# DISPLAY`/`# ITEMS`/`# PLACES`
  // panels are replaced by `# OBSERVE: var` + a `# TOOLBAR: fn` render. Non-gating.
  {
    const srcLines = source.split("\n");
    for (let i = 0; i < srcLines.length; i++) {
      const dm = srcLines[i].match(/#\s*(DISPLAY|ITEMS|PLACES)\b/);
      if (dm) {
        diagnostics.push({
          severity: "warn",
          message: `Deprecated display directive '# ${dm[1]}' — migrate to '# OBSERVE: var' + a '# TOOLBAR' render`,
          line: i + 1,
        });
      }
    }
  }

  // `# OBSERVE: var` awareness — warn when the observed name isn't a declared
  // VAR/LIST (typo or stale rename). Non-gating; helps the OBSERVE/TOOLBAR path.
  {
    const declared = new Set([...source.matchAll(/^[ \t]*(?:VAR|LIST)[ \t]+(\w+)/gm)].map((m) => m[1]));
    for (const m of source.matchAll(/#\s*OBSERVE:\s*(\w+)/g)) {
      if (!declared.has(m[1])) {
        diagnostics.push({ severity: "warn", message: `'# OBSERVE: ${m[1]}' references a name not declared as VAR/LIST` });
      }
    }
  }

  // ===================================================================
  // Loop-rail checks (regex heuristics). The skill's center of gravity is
  // the hook-driven interaction loop (SKILL.md Step 2.5); a hook that never
  // closes a loop is inert decoration on a branch-tree. These catch the
  // three source-detectable failure shapes. (Polarity — the 4th check — is
  // intent, so it lives in constitution-alignment where the declaration is.)
  // ===================================================================
  let hasLoop = false;
  {
    const esc = (s: string) => s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

    // Knot regions: name -> body text (header-exclusive, up to the next header).
    type Region = { name: string; body: string };
    const regions: Region[] = [];
    for (let i = 0; i < knotMatches.length; i++) {
      const cur = knotMatches[i];
      const start = (cur.index ?? 0) + cur[0].length;
      const end = i + 1 < knotMatches.length ? (knotMatches[i + 1].index ?? source.length) : source.length;
      regions.push({ name: cur[1], body: source.slice(start, end) });
    }

    const declaredVars = [...source.matchAll(/^[ \t]*(?:VAR|LIST)[ \t]+(\w+)/gm)].map((m) => m[1]);

    // --- Check 1: inert hook → warn.
    // A hook mutated but never read back (or read but never mutated) does no
    // loop work. "Read" = appears in a {…} conditional/interpolation, is
    // surfaced via # OBSERVE, or rendered in a value={…}.
    for (const name of declaredVars) {
      const e = esc(name);
      const mutated = new RegExp(`~\\s*${e}\\b`).test(source);
      // `[^}]` (not `[^}\n]`) so a read inside a multi-line block-form
      // conditional/switch — `{\n  - var >= N:\n }` — is still found; the span
      // is still bounded by the next `}`, so it stays within one brace group.
      const read =
        new RegExp(`\\{[^}]*\\b${e}\\b`).test(source) ||
        new RegExp(`#\\s*OBSERVE:\\s*${e}\\b`).test(source) ||
        new RegExp(`value\\s*=\\s*\\{?\\s*${e}\\b`).test(source);
      if (mutated && !read) {
        diagnostics.push({ severity: "warn", message: `Inert hook '${name}': mutated but never read back — it drives no loop. Read it on a later pass (a {${name}: …} feedback or threshold) or cut it.` });
      } else if (read && !mutated) {
        diagnostics.push({ severity: "warn", message: `Inert hook '${name}': read but never mutated — it never changes, so the loop never turns. Mutate it on the reader's repeated action or cut it.` });
      }
    }

    // --- Check 3 (hasLoop): cycle detection over the knot divert graph. A
    // loop is a cycle — a knot reachable from itself through diverts. This
    // catches both within-knot loops (-> top) and cross-knot loops (the
    // canonical scaffold: hub -> action_knot -> hub.top). Stitch targets
    // resolve to their parent knot.
    const stitchToKnot = new Map<string, string>();
    for (const r of regions) {
      for (const m of r.body.matchAll(/^=\s+(\w+)\s*$/gm)) stitchToKnot.set(m[1], r.name);
    }
    const resolveHead = (target: string): string | null => {
      const head = target.split(".")[0];
      if (RESERVED_DIVERTS.has(head)) return null;
      if (knots.has(head)) return head;
      if (stitchToKnot.has(head)) return stitchToKnot.get(head)!;
      return null; // dangling — reported elsewhere
    };
    const adjacency = new Map<string, Set<string>>();
    for (const r of regions) {
      const targets = new Set<string>();
      const bodyNoComments = r.body.replace(/\/\/[^\n]*/g, "");
      for (const m of bodyNoComments.matchAll(/->\s*([\w.]+)/g)) {
        const k = resolveHead(m[1]);
        if (k) targets.add(k);
      }
      adjacency.set(r.name, targets);
    }
    const cyclic = new Set<string>(); // knots that sit on a cycle
    {
      const WHITE = 0, GRAY = 1, BLACK = 2;
      const color = new Map<string, number>();
      for (const k of adjacency.keys()) color.set(k, WHITE);
      const stack: string[] = [];
      const dfs = (node: string): void => {
        color.set(node, GRAY);
        stack.push(node);
        for (const next of adjacency.get(node) ?? []) {
          if (color.get(next) === GRAY) {
            // back-edge → everything from `next` up the stack is on a cycle.
            const from = stack.lastIndexOf(next);
            if (from >= 0) for (let i = from; i < stack.length; i++) cyclic.add(stack[i]);
          } else if (color.get(next) === WHITE) {
            dfs(next);
          }
        }
        stack.pop();
        color.set(node, BLACK);
      };
      for (const k of adjacency.keys()) if (color.get(k) === WHITE) dfs(k);
    }
    hasLoop = cyclic.size > 0;

    // --- Check 2: open loop → error. A within-knot loop (self-divert or a
    // back-edge to a same-knot label) with no threshold guard and no choice
    // leading out can only end by exhausting sticky choices. Kept within-knot
    // (conservative) because this is an error-level gate; cross-knot infinite
    // loops are caught by the smoke walk's step cap.
    for (const r of regions) {
      const labels = new Set<string>();
      for (const m of r.body.matchAll(/^=\s+(\w+)\s*$/gm)) labels.add(m[1]);
      for (const m of r.body.matchAll(/^\s*-\s*\((\w+)\)/gm)) labels.add(m[1]);

      let selfLoop = new RegExp(`->\\s*${esc(r.name)}\\b`).test(r.body);
      if (!selfLoop) {
        for (const lab of labels) {
          const def = r.body.match(new RegExp(`^(?:=\\s+${esc(lab)}\\s*$|\\s*-\\s*\\(${esc(lab)}\\))`, "m"));
          if (!def) continue;
          const defIdx = def.index ?? 0;
          const back = new RegExp(`->\\s*${esc(lab)}\\b`, "g");
          let bm: RegExpExecArray | null;
          while ((bm = back.exec(r.body)) !== null) {
            if (bm.index > defIdx) { selfLoop = true; break; }
          }
          if (selfLoop) break;
        }
      }
      if (!selfLoop) continue;

      const loopTargets = new Set<string>([r.name, ...labels]);
      const choiceExits = [...r.body.matchAll(/^[ \t]*[*+][^\n]*->\s*([\w.]+)/gm)]
        .map((m) => m[1].split(".")[0])
        .some((t) => !loopTargets.has(t) && !RESERVED_DIVERTS.has(t));
      // `[^}]` (not `[^}\n]`) so a block-form threshold guard
      // `{\n  - count >= N: -> exit\n }` counts as a guard and the open-loop
      // error doesn't false-fire. Span stays bounded by the next `}`.
      const conditionalGuard =
        /\{[^}]*->/.test(r.body) ||
        /\{[^}]*(>=|<=|==|!=|>|<)[^}]*\}/.test(r.body);
      if (!choiceExits && !conditionalGuard) {
        diagnostics.push({ severity: "error", message: `Open loop: knot '${r.name}' diverts back on itself with no threshold exit and no choice leading out. Add a {var >= N: -> exit} guard or an exit choice (SKILL.md § Layer 2.5 scaffold).` });
      }
    }

    // --- Check 3 (story-level): no loop anywhere, but hooks declared → branch-tree.
    if (!hasLoop && declaredVars.length > 0) {
      diagnostics.push({ severity: "warn", message: `Branch-tree: no interaction loop found (no knot diverts back to a prior label), yet ${declaredVars.length} hook(s) are declared — they are likely inert. Declare a core loop (SKILL.md Step 2.5).` });
    }
  }

  const hasError = diagnostics.some((d) => d.severity === "error");
  return {
    knots,
    stitches,
    choiceCount: choiceMatches.length,
    divertCount: divertMatches.length,
    diagnostics,
    hasError,
    hasLoop,
  };
}

// =====================================================================
// Compile
// =====================================================================

function injectProbeTags(source: string): string {
  // After every `=== knot ===` header, insert `# __VERIFY_INK__:knot` on the
  // next line. After every `= stitch` line, insert `# __VERIFY_INK__:knot.stitch`
  // (we track the most recent knot to qualify the stitch).
  const lines = source.split("\n");
  const out: string[] = [];
  let currentKnot = "";
  for (const line of lines) {
    out.push(line);
    const knotM = line.match(/^===\s*(\w+)\s*===/);
    if (knotM) {
      currentKnot = knotM[1];
      out.push(`# ${PROBE_TAG_PREFIX}${currentKnot}`);
      continue;
    }
    const stitchM = line.match(/^=\s+(\w+)\s*$/);
    if (stitchM && currentKnot) {
      out.push(`# ${PROBE_TAG_PREFIX}${currentKnot}.${stitchM[1]}`);
    }
  }
  return out.join("\n");
}

function compile(source: string, ink: InkJs): CompileResult {
  const tagged = injectProbeTags(source);
  let story: InkStory;
  try {
    story = new ink.Compiler(tagged).Compile();
  } catch (e) {
    const msg = e instanceof Error ? e.message : String(e);
    process.stderr.write(`[verify-ink] COMPILE FAILED\n${msg}\n`);
    process.exit(1);
  }
  let json: string;
  try {
    json = story.ToJson();
  } catch (e) {
    const msg = e instanceof Error ? e.message : String(e);
    process.stderr.write(`[verify-ink] compiled but could not serialize: ${msg}\n`);
    process.exit(1);
  }
  return { story, json, warnings: [] };
}

// =====================================================================
// Walk
// =====================================================================

function classifyTerminal(lastKnot: string | null): string {
  if (!lastKnot) return "__terminal:unknown";
  if (lastKnot.startsWith("END_") || lastKnot === "END") return lastKnot;
  return `__terminal:${lastKnot}`;
}

function runWalk(json: string, ink: InkJs, seed: number, maxSteps: number): WalkResult {
  const rng = makeRng(seed);
  let story: InkStory;
  try {
    story = new ink.Story(json);
  } catch (e) {
    return {
      ok: false,
      steps: 0,
      proseWords: 0,
      terminal: "__error",
      reachedKnots: new Set(),
      errorMessage: e instanceof Error ? e.message : String(e),
    };
  }

  let prose = "";
  let steps = 0;
  let lastKnot: string | null = null;
  const reachedKnots = new Set<string>();

  const consumeTags = () => {
    const tags = story.currentTags ?? [];
    for (const t of tags) {
      if (!t.startsWith(PROBE_TAG_PREFIX)) continue;
      const fullName = t.slice(PROBE_TAG_PREFIX.length);
      const knot = fullName.split(".")[0];
      lastKnot = knot;
      reachedKnots.add(knot);
    }
  };

  try {
    while (story.canContinue || story.currentChoices.length > 0) {
      while (story.canContinue) {
        prose += story.Continue();
        consumeTags();
        if (++steps > maxSteps) {
          return {
            ok: false,
            steps,
            proseWords: countWords(prose),
            terminal: "__max-steps",
            reachedKnots,
            errorMessage: `exceeded ${maxSteps} continue steps`,
          };
        }
      }
      if (story.currentChoices.length === 0) break;
      const idx = Math.floor(rng() * story.currentChoices.length);
      story.ChooseChoiceIndex(idx);
      if (++steps > maxSteps) {
        return {
          ok: false,
          steps,
          proseWords: countWords(prose),
          terminal: "__max-steps",
          reachedKnots,
          errorMessage: `exceeded ${maxSteps} choice steps`,
        };
      }
    }
  } catch (e) {
    return {
      ok: false,
      steps,
      proseWords: countWords(prose),
      terminal: "__error",
      reachedKnots,
      errorMessage: e instanceof Error ? e.message : String(e),
    };
  }

  if (story.hasError) {
    return {
      ok: false,
      steps,
      proseWords: countWords(prose),
      terminal: "__error",
      reachedKnots,
      errorMessage: story.currentErrors.join("; "),
    };
  }

  return {
    ok: true,
    steps,
    proseWords: countWords(prose),
    terminal: classifyTerminal(lastKnot),
    reachedKnots,
  };
}

function countWords(text: string): number {
  return text.trim().split(/\s+/).filter(Boolean).length;
}

// =====================================================================
// Distribution
// =====================================================================

function runDistribution(
  json: string,
  ink: InkJs,
  masterSeed: number,
  runs: number,
  maxSteps: number,
  knotsInSource: Set<string>,
  seedRunOverride: number | null,
  quiet: boolean,
): DistResult {
  const endingCounts = new Map<string, number>();
  const knotReachCounts = new Map<string, number>();
  const errorBuckets = new Map<string, number>();

  for (const k of knotsInSource) knotReachCounts.set(k, 0);

  const start = seedRunOverride ?? 0;
  const end = seedRunOverride !== null ? seedRunOverride + 1 : runs;
  const total = end - start;

  for (let i = start; i < end; i++) {
    const seed = deriveSeed(masterSeed, i);
    const r = runWalk(json, ink, seed, maxSteps);
    endingCounts.set(r.terminal, (endingCounts.get(r.terminal) ?? 0) + 1);
    if (!r.ok && r.errorMessage && r.terminal === "__error") {
      errorBuckets.set(r.errorMessage, (errorBuckets.get(r.errorMessage) ?? 0) + 1);
    }
    for (const k of r.reachedKnots) {
      if (knotReachCounts.has(k)) knotReachCounts.set(k, (knotReachCounts.get(k) ?? 0) + 1);
    }
    if (!quiet && total > 50 && i > 0 && i % 100 === 0) {
      process.stderr.write(`[verify-ink] distribution progress: ${i}/${total}\n`);
    }
  }

  return { endingCounts, knotReach: knotReachCounts, errorBuckets, runs: total };
}

// =====================================================================
// Gate 3 parsing
// =====================================================================

function parseGate3(source: string): Map<string, number> | null {
  // Tolerate any number and either label ("Gate N" legacy, "Phase 4" current).
  // The block content is what matters.
  const headerIdx = source.search(/\/\/\s*Endings\s*\(locked\s*at\s*(?:Gate|Phase)\s*\d+\)/i);
  if (headerIdx < 0) return null;

  const tail = source.slice(headerIdx).split("\n");
  const out = new Map<string, number>();
  // Skip the header line itself
  for (let i = 1; i < tail.length; i++) {
    const line = tail[i];
    if (!/^\s*\/\//.test(line)) break; // first non-comment line ends the block
    const m = line.match(/^\s*\/\/\s*(END_\w+)\s*[—\-–]+\s*target\s*(\d+(?:\.\d+)?)%/i);
    if (m) out.set(m[1], parseFloat(m[2]));
  }
  return out.size > 0 ? out : null;
}

// =====================================================================
// Verdicts
// =====================================================================

const HARD_LOWER_PCT = 1;
const HARD_UPPER_PCT = 60;
const DRIFT_TOLERANCE_PCT = 10;
const KNOT_REACH_FLOOR_PCT = 5;
const LOW_N_THRESHOLD = 100;

function endingVerdicts(
  dist: DistResult,
  gate3: Map<string, number> | null,
): { rows: EndingVerdict[]; fail: boolean } {
  const total = dist.runs;
  const rows: EndingVerdict[] = [];

  const declared = gate3 ?? new Map<string, number>();

  // 1. Declared endings — gate even if 0 count
  for (const [name, target] of declared) {
    const count = dist.endingCounts.get(name) ?? 0;
    const pct = total > 0 ? (100 * count) / total : 0;
    let status: EndingVerdict["status"] = "ok";
    let message: string | undefined;
    if (count === 0) {
      status = "fail";
      message = `declared ending never reached`;
    } else if (pct < HARD_LOWER_PCT) {
      status = "fail";
      message = `below ${HARD_LOWER_PCT}% floor`;
    } else if (pct > HARD_UPPER_PCT) {
      status = "fail";
      message = `above ${HARD_UPPER_PCT}% ceiling`;
    } else if (Math.abs(pct - target) > DRIFT_TOLERANCE_PCT) {
      status = "warn-drift";
      message = `${pct.toFixed(1)}% vs. target ${target}% (drift > ${DRIFT_TOLERANCE_PCT}pp)`;
    }
    rows.push({ name, count, pct, target, status, message });
  }

  // 2. Undeclared but observed terminal buckets — informational rows
  for (const [name, count] of dist.endingCounts) {
    if (declared.has(name)) continue;
    const pct = total > 0 ? (100 * count) / total : 0;
    rows.push({ name, count, pct, target: null, status: "ok" });
  }

  // Sort: failures first, then by count desc
  rows.sort((a, b) => {
    if (a.status === "fail" && b.status !== "fail") return -1;
    if (b.status === "fail" && a.status !== "fail") return 1;
    return b.count - a.count;
  });

  const fail = rows.some((r) => r.status === "fail");
  return { rows, fail };
}

function knotReachVerdicts(
  dist: DistResult,
  strictReach: boolean,
): { rows: KnotReachVerdict[]; fail: boolean } {
  const total = dist.runs;
  const rows: KnotReachVerdict[] = [];
  for (const [name, count] of dist.knotReach) {
    const pct = total > 0 ? (100 * count) / total : 0;
    let status: KnotReachVerdict["status"] = "ok";
    if (pct < KNOT_REACH_FLOOR_PCT) {
      status = strictReach ? "fail-low" : "warn-low";
    }
    rows.push({ name, pct, status });
  }
  rows.sort((a, b) => a.pct - b.pct);
  const fail = rows.some((r) => r.status === "fail-low");
  return { rows, fail };
}

// =====================================================================
// Constitution-alignment (phase 1.5)
// =====================================================================
//
// Runs after static checks but before compile. Always collects warnings;
// `--strict-craft` controls whether warnings escalate to exit code 3
// (escalation happens in main(), not here).
//
// Sub-checks: anti-cliché regex, three-choice warn, forced-branch detector,
// visible-consequence walker, subplot resolution, Flesch-Kincaid grade.

const BUILTIN_UNIVERSAL_CLICHES: string[] = [
  "suddenly",
  "you can't help but feel",
  "as if on cue",
  "little did they know",
  "in a world where",
  "everything they knew was a lie",
];

interface Constitution {
  prose_profile?: string;
  vocabulary_register?: string;
  target_audience?: string;
  reading_level_target?: number;
  content_warnings?: string[];
  length_budget_minutes?: number;
  subplots: { id: string; start: string; develop: string[]; resolve: string }[];
}

interface KnotInfo {
  name: string;
  startLine: number;     // 1-indexed line in source
  bodyStart: number;     // line index just after the === knot === header
  bodyEnd: number;       // exclusive — line index of the next knot's header
}

interface ChoiceLineInfo {
  knot: string;
  lineIdx: number;       // 0-indexed
  raw: string;           // full source line
  divertTarget: string | null;
  inlineMutations: string[]; // var names mutated inline (rare; usually next-line)
}

// Find `// CONSTITUTION: <filename>` in the head of the primary .ink (before
// any `=== knot ===`). Returns absolute path, or null if not declared.
function findConstitutionPath(primaryInkPath: string): string | null {
  let body: string;
  try {
    body = readFileSync(primaryInkPath, "utf8");
  } catch {
    return null;
  }
  const lines = body.split("\n");
  for (const line of lines) {
    if (/^===/.test(line)) break; // headers begin → done with head matter
    const m = line.match(/^[ \t]*\/\/[ \t]*CONSTITUTION:[ \t]*(.+?)[ \t]*$/);
    if (m) {
      return resolvePath(dirname(primaryInkPath), m[1]);
    }
  }
  return null;
}

function parseConstitution(absPath: string): Constitution | null {
  let raw: string;
  try {
    raw = readFileSync(absPath, "utf8");
  } catch {
    return null;
  }
  const out: Constitution = { subplots: [] };

  // YAML frontmatter — naive parser, just key/value lines between --- markers.
  const fmMatch = raw.match(/^---\s*\n([\s\S]*?)\n---\s*\n/);
  if (fmMatch) {
    const fmBody = fmMatch[1];
    for (const line of fmBody.split("\n")) {
      const m = line.match(/^([a-z_]+):\s*(.+?)\s*$/i);
      if (!m) continue;
      const key = m[1];
      let value: string = m[2];
      // Strip trailing comments
      value = value.replace(/\s+#.*$/, "").trim();
      // Unquote
      if ((value.startsWith('"') && value.endsWith('"')) ||
          (value.startsWith("'") && value.endsWith("'"))) {
        value = value.slice(1, -1);
      }
      switch (key) {
        case "prose_profile": out.prose_profile = value; break;
        case "vocabulary_register": out.vocabulary_register = value; break;
        case "target_audience": out.target_audience = value; break;
        case "reading_level_target": {
          const n = parseInt(value, 10);
          if (!isNaN(n)) out.reading_level_target = n;
          break;
        }
        case "length_budget_minutes": {
          const n = parseInt(value, 10);
          if (!isNaN(n)) out.length_budget_minutes = n;
          break;
        }
        case "content_warnings": {
          // Tolerate `[a, b]` bracket form; ignore the YAML block-list form
          // (we don't need to be a real YAML parser here).
          const bracket = value.match(/^\[\s*(.*?)\s*\]$/);
          if (bracket) {
            out.content_warnings = bracket[1]
              .split(",")
              .map((s) => s.trim().replace(/^["']|["']$/g, ""))
              .filter(Boolean);
          }
          break;
        }
      }
    }
  }

  // Subplot table — find a markdown section that looks like a subplot table.
  // Look for `## Subplot registry` or any table whose header includes
  // "Subplot ID" and "Start knot" and "Resolve knot".
  const lines = raw.split("\n");
  for (let i = 0; i < lines.length; i++) {
    const header = lines[i];
    if (!/\|\s*Subplot ID\s*\|/i.test(header)) continue;
    if (!/Start knot/i.test(header)) continue;
    // Skip the divider row (next line, like `|---|---|...`)
    let j = i + 1;
    if (j < lines.length && /^\|[\s\-:|]+\|\s*$/.test(lines[j])) j++;
    for (; j < lines.length; j++) {
      const row = lines[j];
      if (!row.trim().startsWith("|")) break;
      const cells = row.split("|").map((c) => c.trim());
      // [empty, id, start, develop, resolve, empty]
      if (cells.length < 5) continue;
      const id = cells[1].replace(/^`|`$/g, "");
      const start = cells[2].replace(/^`|`$/g, "");
      const developCell = cells[3];
      const resolve = cells[4].replace(/^`|`$/g, "");
      if (!id || id.toLowerCase().startsWith("{") || /^id$/i.test(id)) continue;
      const develop = developCell
        .split(",")
        .map((s) => s.trim().replace(/^`|`$/g, ""))
        .filter(Boolean);
      out.subplots.push({ id, start, develop, resolve });
    }
    break;
  }

  return out;
}

interface CraftRules {
  universal: string[];
  perProfile: Map<string, string[]>;
  loaded: boolean;
}

function loadCraftRules(): CraftRules {
  // Resolve `references/craft-rules.md` relative to this script's directory.
  let scriptDir: string;
  try {
    scriptDir = dirname(fileURLToPath(import.meta.url));
  } catch {
    scriptDir = process.cwd();
  }
  const path = resolvePath(scriptDir, "..", "references", "craft-rules.md");
  const out: CraftRules = { universal: [], perProfile: new Map(), loaded: false };
  let body: string;
  try {
    body = readFileSync(path, "utf8");
  } catch {
    return out;
  }

  // Find "## Anti-AI cliché filter" section, then within it find
  // "### Universal …" and "### {profile}" subsections — bulleted lines
  // with a phrase in double quotes.
  const filterIdx = body.search(/^## Anti-AI cliché filter/m);
  if (filterIdx < 0) return out;
  // End at next "## " heading
  const tail = body.slice(filterIdx);
  const stopIdx = tail.search(/\n## [^#]/);
  const section = stopIdx > 0 ? tail.slice(0, stopIdx) : tail;

  const lines = section.split("\n");
  let currentProfile: string | null = null;
  for (const line of lines) {
    const sub = line.match(/^###\s+(.+?)\s*$/);
    if (sub) {
      const head = sub[1];
      if (/^Universal/i.test(head)) {
        currentProfile = "__universal__";
      } else {
        // Take the first word/token — the profile slug.
        const profileM = head.match(/^([a-z0-9-]+)/i);
        currentProfile = profileM ? profileM[1].toLowerCase() : null;
      }
      continue;
    }
    const bullet = line.match(/^\s*-\s*"([^"]+)"\s*$/);
    if (bullet && currentProfile) {
      const phrase = bullet[1];
      if (currentProfile === "__universal__") {
        out.universal.push(phrase);
      } else {
        const list = out.perProfile.get(currentProfile) ?? [];
        list.push(phrase);
        out.perProfile.set(currentProfile, list);
      }
    }
  }
  out.loaded = out.universal.length > 0 || out.perProfile.size > 0;
  return out;
}

// Parse the source (as already inlined by resolveIncludes) into a list
// of knot blocks. This is deliberately lighter than the inkjs Compiler:
// we just need name + line ranges to slice prose, and to extract choice
// lines and mutation lines per-knot.
function parseKnotBlocks(source: string): KnotInfo[] {
  const lines = source.split("\n");
  const knotRe = /^===\s*(\w+)\s*===/;
  const out: KnotInfo[] = [];
  let current: KnotInfo | null = null;
  for (let i = 0; i < lines.length; i++) {
    const m = lines[i].match(knotRe);
    if (m) {
      if (current) {
        current.bodyEnd = i;
        out.push(current);
      }
      current = {
        name: m[1],
        startLine: i + 1,
        bodyStart: i + 1,
        bodyEnd: lines.length,
      };
    }
  }
  if (current) {
    current.bodyEnd = lines.length;
    out.push(current);
  }
  return out;
}

// True if the line is "structural" (not prose) — comment, mutation,
// choice, divert, VAR/LIST/INCLUDE/CONST, knot/stitch header, gather,
// or empty. Used by anti-cliché scan and FK reading-level estimate.
function isProseLine(line: string): boolean {
  const t = line.trim();
  if (t === "") return false;
  if (t.startsWith("//")) return false;
  if (t.startsWith("~ ") || t === "~" || t.startsWith("~\t")) return false;
  if (/^[+*]\s/.test(t)) return false;
  if (t.startsWith("->")) return false;
  if (/^(VAR|LIST|CONST|INCLUDE|EXTERNAL)\s/.test(t)) return false;
  if (/^={2,}/.test(t)) return false;
  if (/^=\s+\w+\s*$/.test(t)) return false;
  if (/^-\s/.test(t)) return false; // gather (Ink) — not prose
  if (t === "DONE" || t === "END") return false;
  return true;
}

// Strip the `// comment` tail off a prose line so anti-cliché scan
// doesn't fire on author notes.
function stripTrailingComment(line: string): string {
  // Naive: if "//" appears outside braces, treat as comment start.
  // Good enough for our scan since we only feed prose lines here.
  const idx = line.indexOf("//");
  if (idx < 0) return line;
  return line.slice(0, idx);
}

interface ChoiceNode {
  knot: string;
  choices: ChoiceLineInfo[];
}

function collectChoiceNodes(source: string, knots: KnotInfo[]): ChoiceNode[] {
  const lines = source.split("\n");
  const out: ChoiceNode[] = [];
  for (const k of knots) {
    const choices: ChoiceLineInfo[] = [];
    for (let i = k.bodyStart; i < k.bodyEnd; i++) {
      const raw = lines[i];
      if (!/^\s*[+*]\s/.test(raw)) continue;
      // Strip leading sticky/non-sticky markers and condition prefix
      // `+ {var} [text] -> target` — pull a divert target if present.
      const divertM = raw.match(/->\s*([\w.]+)/);
      const divert = divertM ? divertM[1].split(".")[0] : null;
      // Inline mutation on the same line is rare in Ink (it lives on
      // the next indented line) — handled by inspecting next non-blank
      // indented `~` lines below.
      const inlineMutations: string[] = [];
      // Inspect the next few indented lines for `~ var = expr` etc.
      for (let j = i + 1; j < k.bodyEnd; j++) {
        const next = lines[j];
        if (next.trim() === "") continue;
        // Stop when we hit a non-indented, non-tilde, non-divert line
        if (!/^\s/.test(next)) break;
        const t = next.trim();
        if (t.startsWith("~ ")) {
          const mut = parseMutationVarName(t);
          if (mut) inlineMutations.push(mut);
          continue;
        }
        if (t.startsWith("->")) break;
        // Allow blank-ish continuation; otherwise stop
        if (/^[+*]/.test(t)) break;
        if (/^={2,}/.test(t)) break;
        // Continued prose under choice — fine, keep scanning
        continue;
      }
      choices.push({
        knot: k.name,
        lineIdx: i,
        raw,
        divertTarget: divert,
        inlineMutations,
      });
    }
    if (choices.length > 0) {
      out.push({ knot: k.name, choices });
    }
  }
  return out;
}

// Pull the variable name out of a `~ var = ...` / `~ var += ...` / `~ var++` line.
function parseMutationVarName(tildeLine: string): string | null {
  const t = tildeLine.replace(/^~\s*/, "");
  const m = t.match(/^([A-Za-z_][A-Za-z0-9_]*)\s*(?:\+\+|--|=|\+=|-=|\*=|\/=)/);
  return m ? m[1] : null;
}

// Collect every `~ ...` mutation in a knot body (var-name only).
function collectKnotMutations(source: string, knot: KnotInfo): string[] {
  const lines = source.split("\n");
  const out: string[] = [];
  for (let i = knot.bodyStart; i < knot.bodyEnd; i++) {
    const t = lines[i].trim();
    if (!t.startsWith("~ ") && !t.startsWith("~\t")) continue;
    const v = parseMutationVarName(t);
    if (v) out.push(v);
  }
  return out;
}

// Walk the divert graph from a starting knot, depth-first, capped depth.
// Returns:
//   ending: name of the END_* knot reached, or null if cycled / max-depth
//   mutated: set of var names mutated along the path
function walkBranch(
  startKnot: string,
  knotIndex: Map<string, KnotInfo>,
  source: string,
  maxDepth: number,
): { ending: string | null; mutated: Set<string> } {
  const lines = source.split("\n");
  const mutated = new Set<string>();
  const visited = new Set<string>();
  let ending: string | null = null;

  function visit(name: string, depth: number): boolean {
    if (depth > maxDepth) return false;
    if (visited.has(name)) return false;
    visited.add(name);
    if (name.startsWith("END_") || name === "END") {
      ending = name;
      return true;
    }
    const k = knotIndex.get(name);
    if (!k) return false;
    // Collect mutations in this knot
    for (const v of collectKnotMutations(source, k)) mutated.add(v);
    // Find the first divert in the knot body that doesn't sit under a choice
    // — i.e. any `-> target` line at the knot's top level. If multiple, pick
    // the first; if there's a choice block, recurse on each choice.
    const choices: string[] = [];
    let topDivert: string | null = null;
    for (let i = k.bodyStart; i < k.bodyEnd; i++) {
      const raw = lines[i];
      const t = raw.trim();
      if (/^[+*]\s/.test(t)) {
        const m = raw.match(/->\s*([\w.]+)/);
        if (m) choices.push(m[1].split(".")[0]);
        continue;
      }
      if (t.startsWith("->")) {
        const m = t.match(/->\s*([\w.]+)/);
        if (m && !topDivert) topDivert = m[1].split(".")[0];
      }
    }
    if (topDivert) return visit(topDivert, depth + 1);
    // If there are choices, follow each (we're computing reachability for
    // a single branch, but here we descend to find any END from a hub).
    for (const c of choices) {
      if (visit(c, depth + 1)) return true;
    }
    return false;
  }

  visit(startKnot, 0);
  return { ending, mutated };
}

// Graph-reachable: is `target` reachable from `from` via diverts/choices,
// optionally requiring the path to go through `via` first?
function isReachableVia(
  from: string,
  via: string[],
  target: string,
  knotIndex: Map<string, KnotInfo>,
  source: string,
  maxDepth: number,
): boolean {
  const lines = source.split("\n");

  function neighbors(name: string): string[] {
    const k = knotIndex.get(name);
    if (!k) return [];
    const out: string[] = [];
    for (let i = k.bodyStart; i < k.bodyEnd; i++) {
      const raw = lines[i];
      const m = raw.match(/->\s*([\w.]+)/g);
      if (!m) continue;
      for (const d of m) {
        const tm = d.match(/->\s*([\w.]+)/);
        if (tm) out.push(tm[1].split(".")[0]);
      }
    }
    return out;
  }

  function bfsReachable(start: string, goal: string, hopCap: number): boolean {
    if (start === goal) return true;
    const seen = new Set<string>([start]);
    const queue: { name: string; depth: number }[] = [{ name: start, depth: 0 }];
    while (queue.length > 0) {
      const cur = queue.shift()!;
      if (cur.depth > hopCap) continue;
      for (const n of neighbors(cur.name)) {
        if (n === goal) return true;
        if (seen.has(n)) continue;
        seen.add(n);
        queue.push({ name: n, depth: cur.depth + 1 });
      }
    }
    return false;
  }

  if (via.length === 0) {
    return bfsReachable(from, target, maxDepth);
  }
  // We want: from → (any develop) → resolve, with each hop bounded.
  for (const v of via) {
    if (bfsReachable(from, v, maxDepth) && bfsReachable(v, target, maxDepth)) {
      return true;
    }
  }
  return false;
}

// Flesch-Kincaid Grade Level on the combined prose of all knot bodies.
function computeFleschKincaid(
  source: string,
  knots: KnotInfo[],
): { fk: number; words: number; sentences: number; syllables: number } {
  const lines = source.split("\n");
  const proseLines: string[] = [];
  for (const k of knots) {
    for (let i = k.bodyStart; i < k.bodyEnd; i++) {
      const raw = lines[i];
      if (!isProseLine(raw)) continue;
      proseLines.push(stripTrailingComment(raw));
    }
  }
  const text = proseLines.join(" ");
  // Sentences: collapse runs of .!? — count nonempty groups
  const sentenceMatches = text.match(/[.!?]+/g);
  const sentences = Math.max(1, sentenceMatches ? sentenceMatches.length : 0);
  // Words: whitespace-separated tokens that contain at least one letter
  const tokens = text.split(/\s+/).filter((t) => /[A-Za-z]/.test(t));
  const words = Math.max(1, tokens.length);
  // Syllables: vowel-group heuristic, minus silent-e, minimum 1
  let syllables = 0;
  for (const tok of tokens) {
    const word = tok.replace(/[^A-Za-z']/g, "").toLowerCase();
    if (word.length === 0) continue;
    const groups = word.match(/[aeiouy]+/g);
    let s = groups ? groups.length : 0;
    if (s === 0) s = 1;
    if (word.length > 2 && word.endsWith("e")) {
      // Silent-e adjustment: only if preceded by a consonant and word
      // had at least one earlier vowel group.
      const beforeE = word[word.length - 2];
      if (!"aeiouy".includes(beforeE) && s > 1) s -= 1;
    }
    syllables += s;
  }
  if (syllables === 0) syllables = words;
  const fk = 0.39 * (words / sentences) + 11.8 * (syllables / words) - 15.59;
  return { fk, words, sentences, syllables };
}

interface CraftPhaseResult {
  warnings: string[];
  info: string[];
}

function runConstitutionAlignment(
  source: string,
  primaryInkPath: string,
  staticResult: StaticResult,
): CraftPhaseResult {
  const warnings: string[] = [];
  const info: string[] = [];

  // 1. Locate constitution + craft-rules.md.
  const constitutionPath = findConstitutionPath(primaryInkPath);
  let constitution: Constitution | null = null;
  if (constitutionPath) {
    constitution = parseConstitution(constitutionPath);
    if (!constitution) {
      info.push(
        `[verify-ink] CONSTITUTION declared (${constitutionPath}) but could not be read — running without it`,
      );
    }
  } else {
    info.push(
      `[verify-ink] no CONSTITUTION comment found — craft-rules checks degrade gracefully`,
    );
  }

  // 1b. Loop-rail check 4 — polarity / declared-but-unbuilt loop (advisory).
  // The Core-Loop Declaration (SKILL.md Step 2.5) lives in the constitution,
  // so it's the only place polarity intent is recorded. Cross-reference the
  // declaration against the ink the static phase already scanned: if the
  // constitution declares a core loop (a Polarity field) but no loop was
  // found in the ink, the rail's promise is unkept — the loop is declared
  // but not built. Advisory (warn), never gating on its own.
  if (constitutionPath && constitution) {
    let constitutionRaw = "";
    try {
      constitutionRaw = readFileSync(constitutionPath, "utf8");
    } catch {
      /* already reported above if unreadable */
    }
    const polarityDecl = constitutionRaw.match(/Polarity\s*[:|]\s*(reinforcing|balancing)/i);
    const declaresLoop = /Core[- ]?loop/i.test(constitutionRaw) && /Polarity/i.test(constitutionRaw);
    if (declaresLoop && !staticResult.hasLoop) {
      const pol = polarityDecl ? ` (declared polarity: ${polarityDecl[1].toLowerCase()})` : "";
      warnings.push(
        `[craft] constitution declares a core loop${pol} but the ink builds none — no knot diverts back to a prior label. The declared loop is not built (SKILL.md Step 2.5 / § Layer 2.5).`,
      );
    }
  }

  const craftRules = loadCraftRules();
  let activeCliches: string[];
  if (craftRules.loaded) {
    activeCliches = [...craftRules.universal];
    const profile = constitution?.prose_profile;
    if (profile && craftRules.perProfile.has(profile)) {
      activeCliches.push(...(craftRules.perProfile.get(profile) ?? []));
    }
  } else {
    info.push(
      `[verify-ink] could not load references/craft-rules.md — using built-in universal-only cliché list`,
    );
    activeCliches = [...BUILTIN_UNIVERSAL_CLICHES];
  }

  // 2. Parse knot blocks, build index, collect choice nodes.
  const knotBlocks = parseKnotBlocks(source);
  const knotIndex = new Map<string, KnotInfo>();
  for (const k of knotBlocks) knotIndex.set(k.name, k);
  const choiceNodes = collectChoiceNodes(source, knotBlocks);
  const lines = source.split("\n");

  // 3. Anti-cliché scan over knot prose only (skip choice/mutation/comment/etc.)
  for (const k of knotBlocks) {
    for (let i = k.bodyStart; i < k.bodyEnd; i++) {
      const raw = lines[i];
      if (!isProseLine(raw)) continue;
      const text = stripTrailingComment(raw);
      for (const phrase of activeCliches) {
        // Word-boundary, case-insensitive. Escape regex specials in phrase.
        const escaped = phrase.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
        const re = new RegExp(`\\b${escaped}\\b`, "i");
        if (re.test(text)) {
          warnings.push(
            `[craft] knot '${k.name}' line ${i + 1}: cliché phrase "${phrase}"`,
          );
        }
      }
    }
  }

  // 4. Three-choice warning + forced-branch detector.
  for (const node of choiceNodes) {
    const n = node.choices.length;
    if (n === 2) {
      warnings.push(
        `[craft] knot '${node.knot}': 2-option choice node (3 preferred) — consider whether the binary is intentional`,
      );
    }
    if (n >= 2) {
      // Forced-branch: walk each branch, capture (ending, mutated-vars-set).
      const branchResults: { ending: string | null; mutated: Set<string> }[] = [];
      let anyIncomplete = false;
      for (const ch of node.choices) {
        if (!ch.divertTarget) {
          anyIncomplete = true;
          continue;
        }
        // Seed with the choice's own inline mutations.
        const r = walkBranch(ch.divertTarget, knotIndex, source, 8);
        for (const v of ch.inlineMutations) r.mutated.add(v);
        if (r.ending === null) {
          anyIncomplete = true;
          continue;
        }
        branchResults.push(r);
      }
      if (!anyIncomplete && branchResults.length === node.choices.length && branchResults.length >= 2) {
        const firstEnding = branchResults[0].ending;
        const sameEnding = branchResults.every((b) => b.ending === firstEnding);
        if (sameEnding && firstEnding) {
          // Compare sets of mutated var names.
          const setKey = (s: Set<string>) => [...s].sort().join(",");
          const firstKey = setKey(branchResults[0].mutated);
          const sameSet = branchResults.every((b) => setKey(b.mutated) === firstKey);
          if (sameSet) {
            warnings.push(
              `[craft] knot '${node.knot}': all ${node.choices.length} choices reconverge to ${firstEnding} with no divergent state — likely illusory`,
            );
          }
        }
      }
    }
  }

  // 5. Visible-consequence walker.
  // For each choice that mutates a variable (inline OR via destination knot's
  // first non-comment line), check the next 3 knots' prose + choice text for
  // a reference to that variable name, OR a `{var ...}` conditional.
  for (const node of choiceNodes) {
    for (const ch of node.choices) {
      if (!ch.divertTarget) continue;
      const dest = knotIndex.get(ch.divertTarget);
      const muts = new Set<string>(ch.inlineMutations);
      if (dest) {
        // First non-comment, non-blank line of destination knot.
        for (let i = dest.bodyStart; i < dest.bodyEnd; i++) {
          const t = lines[i].trim();
          if (t === "" || t.startsWith("//")) continue;
          if (t.startsWith("~ ")) {
            const v = parseMutationVarName(t);
            if (v) muts.add(v);
          }
          break;
        }
      }
      if (muts.size === 0) continue;
      if (!dest) continue; // dangling — static phase already flags

      // Gather forward 3 knots via BFS on the divert graph.
      const horizon = new Set<string>([dest.name]);
      let frontier: string[] = [dest.name];
      for (let hop = 0; hop < 3 && frontier.length > 0; hop++) {
        const next: string[] = [];
        for (const f of frontier) {
          const fk = knotIndex.get(f);
          if (!fk) continue;
          for (let i = fk.bodyStart; i < fk.bodyEnd; i++) {
            const dm = lines[i].matchAll(/->\s*([\w.]+)/g);
            for (const m of dm) {
              const head = m[1].split(".")[0];
              if (!horizon.has(head) && knotIndex.has(head)) {
                horizon.add(head);
                next.push(head);
              }
            }
          }
        }
        frontier = next;
      }

      for (const varName of muts) {
        let visible = false;
        const wordRe = new RegExp(`\\b${varName.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")}\\b`);
        const condReFragments = [
          `\\{${varName}\\s*[:!=<>&|]`,
          `\\{not\\s+${varName}\\s*[:!=<>&|}]`,
        ];
        const condRes = condReFragments.map((p) => new RegExp(p));
        outer: for (const kname of horizon) {
          const kk = knotIndex.get(kname);
          if (!kk) continue;
          for (let i = kk.bodyStart; i < kk.bodyEnd; i++) {
            const raw = lines[i];
            // Skip mutation lines themselves (don't count the mutation that
            // SET the var as its own consequence).
            if (/^\s*~\s/.test(raw)) continue;
            if (wordRe.test(raw)) {
              visible = true;
              break outer;
            }
            for (const cr of condRes) {
              if (cr.test(raw)) {
                visible = true;
                break outer;
              }
            }
          }
        }
        if (!visible) {
          warnings.push(
            `[craft] knot '${node.knot}': mutation of '${varName}' has no visible consequence within 3 knots — surface it in prose or a conditional`,
          );
        }
      }
    }
  }

  // 6. Subplot resolution check.
  if (constitution && constitution.subplots.length > 0) {
    for (const sub of constitution.subplots) {
      if (!sub.start || !sub.resolve) continue;
      if (!knotIndex.has(sub.start)) {
        warnings.push(
          `[craft] subplot '${sub.id}': start knot '${sub.start}' not found in story`,
        );
        continue;
      }
      const resolveExists =
        knotIndex.has(sub.resolve) ||
        sub.resolve.startsWith("END_") ||
        sub.resolve === "END";
      if (!resolveExists) {
        warnings.push(
          `[craft] subplot '${sub.id}': resolve knot '${sub.resolve}' not declared`,
        );
        continue;
      }
      const reachable = isReachableVia(
        sub.start,
        sub.develop,
        sub.resolve,
        knotIndex,
        source,
        12,
      );
      if (!reachable) {
        warnings.push(
          `[craft] subplot '${sub.id}': resolve knot '${sub.resolve}' is not reachable from start '${sub.start}' via develop knots`,
        );
      }
    }
  }

  // 7. Flesch-Kincaid reading-level estimate.
  const fkRes = computeFleschKincaid(source, knotBlocks);
  const fkRound = Math.round(fkRes.fk * 10) / 10;
  info.push(
    `[verify-ink] reading level: FK grade ${fkRound.toFixed(1)} ` +
    `(words=${fkRes.words}, sentences=${fkRes.sentences}, syllables=${fkRes.syllables})`,
  );
  if (constitution && typeof constitution.reading_level_target === "number") {
    const target = constitution.reading_level_target;
    const delta = fkRound - target;
    if (Math.abs(delta) >= 2) {
      const direction = delta > 0 ? "harder" : "easier";
      warnings.push(
        `[craft] reading level: FK ${fkRound.toFixed(1)} vs target grade ${target} ` +
        `(delta ${delta >= 0 ? "+" : ""}${delta.toFixed(1)}) — prose is ${direction} than the constitution declares`,
      );
    }
  }

  // Suppress an unused-arg warning — staticResult is reserved for future
  // cross-checks (e.g. overlapping knot-orphan reports).
  void staticResult;

  return { warnings, info };
}

// =====================================================================
// Reporter
// =====================================================================

function pad(s: string, n: number): string {
  return s.length >= n ? s : s + " ".repeat(n - s.length);
}

function padLeft(s: string, n: number): string {
  return s.length >= n ? s : " ".repeat(n - s.length) + s;
}

interface Report {
  inkFile: string;
  runs: number;
  seed: string;
  staticCounts: { knots: number; stitches: number; choices: number; diverts: number };
  staticDiagnostics: Diagnostic[];
  smoke: { ok: boolean; terminal: string; steps: number; proseWords: number; error?: string };
  endings: EndingVerdict[];
  knotReach: KnotReachVerdict[];
  errorBuckets: { message: string; count: number }[];
  verdict: "pass" | "fail-static" | "fail-compile" | "fail-smoke" | "fail-distribution" | "fail-craft";
  warnings: number;
  exitCode: number;
  craftWarnings?: string[];
  craftFail?: boolean;
}

function renderHuman(report: Report): string {
  const lines: string[] = [];
  lines.push(`verify-ink: ${report.inkFile}`);
  lines.push("");

  const sc = report.staticCounts;
  lines.push(`[ static ] knots=${sc.knots}  stitches=${sc.stitches}  choices=${sc.choices}  diverts=${sc.diverts}`);
  for (const d of report.staticDiagnostics) {
    const tag = d.severity === "error" ? "ERROR" : d.severity === "warn" ? "warn" : "info";
    lines.push(`           [${tag}] ${d.message}`);
  }
  if (report.staticDiagnostics.length === 0) lines.push("           OK");

  if (report.verdict === "fail-static") {
    lines.push("");
    lines.push(`Result: FAIL — static check`);
    return lines.join("\n");
  }

  lines.push(`[ compile ] OK`);

  if (!report.smoke.ok) {
    lines.push(`[ smoke ] FAIL — ${report.smoke.terminal}: ${report.smoke.error ?? "unknown"}`);
    lines.push("");
    lines.push(`Result: FAIL — smoke walk`);
    return lines.join("\n");
  }
  lines.push(`[ smoke ] OK — terminal ${report.smoke.terminal}, ${report.smoke.steps} steps, ${report.smoke.proseWords} prose words`);

  if (report.runs > 0) {
    lines.push("");
    lines.push(`[ distribution ] N=${report.runs} runs, seed=${report.seed}`);
    lines.push("");
    if (report.runs < LOW_N_THRESHOLD) {
      lines.push(`  (N < ${LOW_N_THRESHOLD}: distribution thresholds suppressed; informational only)`);
      lines.push("");
    }
    lines.push(`  ${pad("Ending", 28)}${padLeft("Count", 7)}  ${padLeft("Pct", 7)}  ${padLeft("Target", 7)}  Verdict`);
    for (const e of report.endings) {
      const target = e.target === null ? "—" : `${e.target}%`;
      const verdict =
        e.status === "fail" ? `FAIL — ${e.message}` :
        e.status === "warn-drift" ? `warn — ${e.message}` : "ok";
      lines.push(`  ${pad(e.name, 28)}${padLeft(String(e.count), 7)}  ${padLeft(e.pct.toFixed(1) + "%", 7)}  ${padLeft(target, 7)}  ${verdict}`);
    }

    if (report.knotReach.length > 0) {
      lines.push("");
      lines.push(`  Knot reach (named knots only)`);
      for (const k of report.knotReach) {
        if (k.status === "ok") continue;
        const tag = k.status === "fail-low" ? "FAIL" : "warn";
        lines.push(`  ${pad(k.name, 28)}${padLeft(k.pct.toFixed(1) + "%", 7)}   ${tag} — below ${KNOT_REACH_FLOOR_PCT}% reach floor`);
      }
      const allOk = report.knotReach.every((k) => k.status === "ok");
      if (allOk) lines.push(`  all named knots reached ≥${KNOT_REACH_FLOOR_PCT}% of runs`);
    }

    if (report.errorBuckets.length > 0) {
      lines.push("");
      lines.push(`  Errors during walks:`);
      for (const e of report.errorBuckets) {
        lines.push(`    [${e.count}×] ${e.message}`);
      }
    }
  }

  if (report.craftWarnings && report.craftWarnings.length > 0) {
    lines.push("");
    lines.push(`[ craft ] ${report.craftWarnings.length} warning${report.craftWarnings.length === 1 ? "" : "s"}`);
    for (const w of report.craftWarnings) {
      lines.push(`           ${w}`);
    }
  }

  lines.push("");
  if (report.verdict === "pass") {
    const w = report.warnings;
    lines.push(`Result: PASS${w > 0 ? ` (with ${w} warning${w === 1 ? "" : "s"})` : ""}`);
  } else if (report.verdict === "fail-distribution") {
    lines.push(`Result: FAIL — distribution rubric`);
  } else if (report.verdict === "fail-craft") {
    lines.push(`Result: FAIL-CRAFT — ${report.craftWarnings?.length ?? 0} craft warning${(report.craftWarnings?.length ?? 0) === 1 ? "" : "s"} (--strict-craft → exit 3)`);
  } else {
    lines.push(`Result: FAIL — ${report.verdict}`);
  }
  return lines.join("\n");
}

// =====================================================================
// Main
// =====================================================================

function main() {
  const flags = parseArgs(process.argv.slice(2));
  const { source, files } = resolveIncludes(flags.inkFile);

  if (!flags.quiet) {
    process.stderr.write(`[verify-ink] ${flags.inkFile}\n`);
    if (files.length > 1) {
      process.stderr.write(`[verify-ink] resolved ${files.length} files (primary + ${files.length - 1} INCLUDE)\n`);
    }
  }

  // Phase 3: static checks
  let staticResult: StaticResult = {
    knots: new Set(),
    stitches: new Set(),
    choiceCount: 0,
    divertCount: 0,
    diagnostics: [],
    hasError: false,
  };
  if (!flags.noStatic) {
    staticResult = runStaticChecks(source);
    if (staticResult.hasError) {
      const report = buildStaticFailReport(flags, staticResult);
      emitReport(report, flags);
      process.exit(1);
    }
  }

  // Phase 1.5: constitution-alignment / craft-rules (always runs; --strict-craft
  // controls escalation at the very end of main()).
  let craftWarnings: string[] = [];
  if (!flags.quiet && !flags.json) {
    process.stderr.write(`[verify-ink] phase 1.5: constitution-alignment\n`);
  }
  const craftRes = runConstitutionAlignment(source, flags.inkFile, staticResult);
  craftWarnings = craftRes.warnings;
  if (!flags.quiet && !flags.json) {
    for (const i of craftRes.info) {
      process.stderr.write(`  ${i}\n`);
    }
    if (craftWarnings.length === 0) {
      process.stderr.write(`  PASS (no craft warnings)\n`);
    } else {
      for (const w of craftWarnings) {
        process.stderr.write(`  ${w}\n`);
      }
    }
    process.stderr.write(
      `[verify-ink] phase 1.5 complete: ${craftWarnings.length} warning${craftWarnings.length === 1 ? "" : "s"}\n`,
    );
  }

  // Phase 2: bootstrap inkjs (deferred so static failures don't trigger npm install)
  const ink = ensureInkjs(flags.cacheDir, flags.quiet);

  // Phase 4: compile
  const { json } = compile(source, ink);

  // Phase 5: smoke walk
  const smoke = runWalk(json, ink, deriveSeed(flags.seed, 0xb007), flags.maxSteps);
  if (!smoke.ok) {
    const report = buildSmokeFailReport(flags, staticResult, smoke);
    emitReport(report, flags);
    process.exit(1);
  }

  // Phase 6: distribution
  let distFail = false;
  let endings: EndingVerdict[] = [];
  let knotRows: KnotReachVerdict[] = [];
  let errorBuckets: { message: string; count: number }[] = [];
  let actualRuns = 0;

  if (!flags.noDistribution && flags.runs > 0) {
    const dist = runDistribution(
      json,
      ink,
      flags.seed,
      flags.runs,
      flags.maxSteps,
      staticResult.knots,
      flags.seedRun,
      flags.quiet,
    );
    actualRuns = dist.runs;
    const gate3 = parseGate3(source);

    const e = endingVerdicts(dist, gate3);
    endings = e.rows;
    const k = knotReachVerdicts(dist, flags.strictReach);
    knotRows = k.rows;

    errorBuckets = [...dist.errorBuckets.entries()]
      .sort((a, b) => b[1] - a[1])
      .map(([message, count]) => ({ message, count }));

    if (actualRuns >= LOW_N_THRESHOLD) {
      if (e.fail || k.fail) distFail = true;
    }
  }

  const warnings =
    staticResult.diagnostics.filter((d) => d.severity === "warn").length +
    endings.filter((e) => e.status === "warn-drift").length +
    knotRows.filter((k) => k.status === "warn-low").length +
    craftWarnings.length;

  // Strict-craft escalation: if --strict-craft and there were craft warnings,
  // upgrade a passing run to fail-craft / exit 3. Do NOT downgrade an existing
  // failure (1 / 2) — those carry more serious gating signal.
  const craftFail = flags.strictCraft && craftWarnings.length > 0;
  let verdict: Report["verdict"];
  let exitCode: number;
  if (distFail) {
    verdict = "fail-distribution";
    exitCode = 2;
  } else if (craftFail) {
    verdict = "fail-craft";
    exitCode = 3;
  } else {
    verdict = "pass";
    exitCode = 0;
  }

  const report: Report = {
    inkFile: flags.inkFile,
    runs: actualRuns,
    seed: `0x${(flags.seed >>> 0).toString(16)}`,
    staticCounts: {
      knots: staticResult.knots.size,
      stitches: staticResult.stitches.size,
      choices: staticResult.choiceCount,
      diverts: staticResult.divertCount,
    },
    staticDiagnostics: staticResult.diagnostics,
    smoke: {
      ok: smoke.ok,
      terminal: smoke.terminal,
      steps: smoke.steps,
      proseWords: smoke.proseWords,
      error: smoke.errorMessage,
    },
    endings,
    knotReach: knotRows,
    errorBuckets,
    verdict,
    warnings,
    exitCode,
    craftWarnings,
    craftFail,
  };

  emitReport(report, flags);
  process.exit(exitCode);
}

function buildStaticFailReport(flags: Flags, s: StaticResult): Report {
  return {
    inkFile: flags.inkFile,
    runs: 0,
    seed: `0x${(flags.seed >>> 0).toString(16)}`,
    staticCounts: {
      knots: s.knots.size,
      stitches: s.stitches.size,
      choices: s.choiceCount,
      diverts: s.divertCount,
    },
    staticDiagnostics: s.diagnostics,
    smoke: { ok: false, terminal: "__skipped", steps: 0, proseWords: 0 },
    endings: [],
    knotReach: [],
    errorBuckets: [],
    verdict: "fail-static",
    warnings: s.diagnostics.filter((d) => d.severity === "warn").length,
    exitCode: 1,
  };
}

function buildSmokeFailReport(flags: Flags, s: StaticResult, smoke: WalkResult): Report {
  return {
    inkFile: flags.inkFile,
    runs: 0,
    seed: `0x${(flags.seed >>> 0).toString(16)}`,
    staticCounts: {
      knots: s.knots.size,
      stitches: s.stitches.size,
      choices: s.choiceCount,
      diverts: s.divertCount,
    },
    staticDiagnostics: s.diagnostics,
    smoke: {
      ok: false,
      terminal: smoke.terminal,
      steps: smoke.steps,
      proseWords: smoke.proseWords,
      error: smoke.errorMessage,
    },
    endings: [],
    knotReach: [],
    errorBuckets: [],
    verdict: "fail-smoke",
    warnings: 0,
    exitCode: 1,
  };
}

function emitReport(report: Report, flags: Flags) {
  if (flags.json) {
    process.stdout.write(JSON.stringify(report, null, 2) + "\n");
    return;
  }
  if (flags.quiet) {
    if (report.verdict === "pass") {
      process.stdout.write(`verify-ink: PASS\n`);
    } else {
      process.stdout.write(`verify-ink: FAIL — ${report.verdict}\n`);
    }
    return;
  }
  process.stdout.write(renderHuman(report) + "\n");
}

main();
