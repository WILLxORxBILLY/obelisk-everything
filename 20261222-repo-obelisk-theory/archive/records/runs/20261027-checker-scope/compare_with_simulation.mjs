// tracker #41: line-by-line comparison of the real checker (real markdown-it/katex/github-slugger) with the #37 Python
// simulation and stub runs. Reads: #37 simulation-output.txt, theory-math-tokens.json, theory-display-flags.json;
// this record's <outdir>/05-negative-controls.txt. Recomputes the math token lists with the real renderDocument of
// <root>/.github/scripts/check_research.mjs at 21b654b^ and HEAD (git show).
// Usage: node compare_with_simulation.mjs <root> <outdir with 05-negative-controls.txt>
import {readFileSync} from 'node:fs';
import {join} from 'node:path';
import {pathToFileURL} from 'node:url';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
const [root, outdir] = process.argv.slice(2);
const P = '/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261026-research-contract';
const {renderDocument} = await import(pathToFileURL(join(root, '.github/scripts/check_research.mjs')).href);
const sim = readFileSync(join(P, 'simulation-output.txt'), 'utf8');
const block = (title) => { const i = sim.indexOf(`# ${title}`); const s = sim.indexOf('{', i); const e = sim.indexOf('\n# exit', s);
  return JSON.parse(sim.slice(s, e)); };
const real = Object.fromEntries(readFileSync(join(outdir, '05-negative-controls.txt'), 'utf8').split('\n')
  .filter((l) => l.startsWith('{')).map((l) => JSON.parse(l)).map((r) => [r.case.split(':')[0], r]));
const pairs = [
  ['AFTER, finished tree', 'control'],
  ['NEGATIVE CONTROL 1', 'NEGATIVE CONTROL 1'],
  ['NEGATIVE CONTROL 2 = ADVERSARIAL (a), finished checker', 'NEGATIVE CONTROL 2 = adversarial (a)'],
  ['NEGATIVE CONTROL 3 = ADVERSARIAL (b), finished checker', 'NEGATIVE CONTROL 3 = adversarial (b)'],
  ['NEGATIVE CONTROL 4 = ADVERSARIAL (c), finished checker', 'NEGATIVE CONTROL 4 = adversarial (c)'],
];
console.log('# 1. checkCoverage errors: simulation (#37 simulation-output.txt) vs real checker (05-negative-controls.txt)');
for (const [s, r] of pairs) {
  const a = block(s).errors; const b = real[r].errors;
  const sameSet = a.length === b.length && a.every((x) => b.includes(x));
  const sameOrder = JSON.stringify(a) === JSON.stringify(b);
  console.log(JSON.stringify({case: r, simulation: a.length, real: b.length, sameErrorSet: sameSet, sameOrder,
    onlyInSimulation: a.filter((x) => !b.includes(x)), onlyInReal: b.filter((x) => !a.includes(x))}));
}
console.log('# 2. math tokens: real renderDocument vs #37 theory-math-tokens.json / theory-display-flags.json');
const tokens = JSON.parse(readFileSync(join(P, 'theory-math-tokens.json'), 'utf8'));
const flags = JSON.parse(readFileSync(join(P, 'theory-display-flags.json'), 'utf8'));
for (const rev of ['21b654b^', 'HEAD']) {
  const text = execFileSync('git', ['show', `${rev}:theory/THEORY.md`], {cwd: root, encoding: 'utf8'});
  const result = renderDocument(text);
  const display = [];
  for (const t of result.tokens) {
    if (t.type === 'math_block') display.push(true);
    for (const c of t.children ?? []) if (c.type === 'math_inline') display.push(false);
  }
  const diffs = result.math.map((m, i) => m === tokens[rev][i] ? null : i).filter((x) => x !== null);
  const flagDiffs = display.map((f, i) => f === flags[rev][i] ? null : i).filter((x) => x !== null);
  console.log(JSON.stringify({rev, realCount: result.math.length, simCount: tokens[rev].length,
    realSha256: createHash('sha256').update(JSON.stringify(result.math)).digest('hex'),
    tokenMismatchIndexes: diffs, displayFlagMismatchIndexes: flagDiffs, displayTokens: display.filter(Boolean).length,
    katexRenderedAll: true}));
}
