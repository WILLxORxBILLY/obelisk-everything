// tracker #105 (copied unchanged in logic from records/runs/20261029-apply-tc026-027/, tracker #103): computes, as check_research.mjs's checkCoverage does, the THEORY.md section digests (keyed by the frozen
// research_contract.json headings, looked up under tc020CarrierRefresh.headings), the whole-file sha256 and the theory
// math (count, sha256) for the committed THEORY.md at <rev> and for the worktree's THEORY.md, and compares each with the
// value the worktree contract selects (newest bindsTheoryText block in key order). Adapted from
// records/runs/20261027-contract-refresh-tc025/compute_tc025_values.mjs (tracker #83), which reads git objects only;
// this version adds the worktree file, because the edits it pins are not committed.
// Usage: node compute_theory_values.mjs <root> <rev>
import {join} from 'node:path';
import {readFileSync} from 'node:fs';
import {pathToFileURL} from 'node:url';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
const [root, rev] = process.argv.slice(2);
const {renderDocument} = await import(pathToFileURL(join(root, '.github/scripts/check_research.mjs')).href);
const frozen = JSON.parse(readFileSync(join(root, '.github/scripts/research_contract.json'), 'utf8'));
const current = JSON.parse(readFileSync(join(root, '.github/scripts/research_contract.current-edition.json'), 'utf8'));
const blocks = Object.values(current).filter((b) => b && typeof b === 'object' && b.bindsTheoryText === true);
const newest = (pick) => blocks.map(pick).filter((v) => v !== undefined && v !== null && v !== '').at(-1);
const headings = current.tc020CarrierRefresh.headings;
const hash = (t) => createHash('sha256').update(t).digest('hex');
const texts = {
  [`committed ${rev}`]: execFileSync('git', ['show', `${rev}:theory/THEORY.md`], {cwd: root, encoding: 'utf8', maxBuffer: 1 << 26}),
  worktree: readFileSync(join(root, 'theory/THEORY.md'), 'utf8'),
};
const maths = {};
for (const [label, text] of Object.entries(texts)) {
  const sections = new Map([...text.matchAll(/^## (.+)\n[\s\S]*?(?=^## |$(?![\s\S]))/gm)].map((m) => [m[1], m[0].trim()]));
  const all = {}, differing = [];
  for (const heading of Object.keys(frozen.theorySections)) {
    const pinned = newest((b) => b.sections?.[heading]) || frozen.theorySections[heading];
    const actual = hash(sections.get(headings?.[heading] ?? heading) ?? '');
    all[heading] = actual;
    if (actual !== pinned) differing.push({heading, currentHeading: headings?.[heading] ?? heading, pinned, actual});
  }
  const {math} = renderDocument(text); maths[label] = math;
  console.log(JSON.stringify({label, fileSha256: hash(text), pinnedWholeFile: newest((b) => b.theorySha256?.successor),
    sections: all, sectionsDifferingFromContract: differing, math: {count: math.length, sha256: hash(JSON.stringify(math))},
    pinnedMath: newest((b) => b.theoryMath?.successor)}, null, 1));
}
const [a, b] = Object.values(maths);
console.log(JSON.stringify({identicalTokenLists: JSON.stringify(a) === JSON.stringify(b)}));
