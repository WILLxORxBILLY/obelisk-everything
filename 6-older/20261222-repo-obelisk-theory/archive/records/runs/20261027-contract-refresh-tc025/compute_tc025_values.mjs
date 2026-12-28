// tracker #83 (contract refresh after TC-025, tracker #80): computes, as check_research.mjs's checkCoverage does, the
// THEORY.md section digests, the whole-file sha256 and the theory-math count and sha256 at the given revisions, with the
// real markdown-it/katex (via records/runs/20261027-checker-scope/resolve_external_modules.mjs), and compares each with
// the value the contract committed at <contractRev> selects (newest bindsTheoryText block in key order, as the checker
// does). Prints the token-level math difference between the first two revisions. Reads git objects only, not the worktree.
// Adapted from records/runs/20261027-checker-scope/compute_tc023_values.mjs (tracker #41).
// Usage: node compute_tc025_values.mjs <root> <contractRev> <rev> [<rev> ...]
import {join} from 'node:path';
import {pathToFileURL} from 'node:url';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
const [root, contractRev, ...revs] = process.argv.slice(2);
const {renderDocument} = await import(pathToFileURL(join(root, '.github/scripts/check_research.mjs')).href);
const show = (rev, p) => execFileSync('git', ['show', `${rev}:${p}`], {cwd: root, encoding: 'utf8', maxBuffer: 1 << 26});
const frozen = JSON.parse(show(contractRev, '.github/scripts/research_contract.json'));
const current = JSON.parse(show(contractRev, '.github/scripts/research_contract.current-edition.json'));
const blocks = Object.values(current).filter((b) => b && typeof b === 'object' && b.bindsTheoryText === true);
const newest = (pick) => blocks.map(pick).filter((v) => v !== undefined && v !== null && v !== '').at(-1);
const headings = current.tc020CarrierRefresh.headings;
const hash = (t) => createHash('sha256').update(t).digest('hex');
const maths = {};
for (const rev of revs) {
  const text = show(rev, 'theory/THEORY.md');
  const sections = new Map([...text.matchAll(/^## (.+)\n[\s\S]*?(?=^## |$(?![\s\S]))/gm)].map((m) => [m[1], m[0].trim()]));
  const differing = [];
  for (const heading of Object.keys(frozen.theorySections)) {
    const pinned = newest((b) => b.sections?.[heading]) || frozen.theorySections[heading];
    const actual = hash(sections.get(headings?.[heading] ?? heading) ?? '');
    if (actual !== pinned) differing.push({heading, currentHeading: headings?.[heading] ?? heading, pinned, actual});
  }
  const {math} = renderDocument(text); maths[rev] = math;
  console.log(JSON.stringify({rev, commit: execFileSync('git', ['rev-parse', rev], {cwd: root, encoding: 'utf8'}).trim(),
    fileSha256: hash(text), pinnedWholeFile: newest((b) => b.theorySha256?.successor),
    sectionsDifferingFromContract: differing, math: {count: math.length, sha256: hash(JSON.stringify(math))},
    pinnedMath: newest((b) => b.theoryMath?.successor)}, null, 1));
}
const [a, b] = [maths[revs[0]], maths[revs[1]]];
if (a && b) {
  let i = 0; while (i < a.length && a[i] === b[i]) i++;
  console.log(JSON.stringify({compare: [revs[0], revs[1]], identicalTokenLists: JSON.stringify(a) === JSON.stringify(b),
    firstDifferingIndex: i === a.length && a.length === b.length ? null : i}));
}
