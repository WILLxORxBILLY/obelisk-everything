// tracker #83 review probe (starscream). Reads THEORY.md from git objects; uses the checker's renderDocument
// and the checker's section regex; compares with the committed contract at the given contract revision.
import {execFileSync} from 'node:child_process';
import {createHash} from 'node:crypto';
const [W, contractRev, ...revs] = process.argv.slice(2);
const {renderDocument} = await import(W + '/.github/scripts/check_research.mjs');
const h = (t) => createHash('sha256').update(t).digest('hex');
const show = (rev, p) => execFileSync('git', ['-C', W, 'show', `${rev}:${p}`], {encoding: 'utf8', maxBuffer: 1 << 26});
const frozen = JSON.parse(show(contractRev, '.github/scripts/research_contract.json'));
const cur = JSON.parse(show(contractRev, '.github/scripts/research_contract.current-edition.json'));
const headings = cur.tc020CarrierRefresh.headings ?? {};
let prevMath;
for (const rev of revs) {
  const t = show(rev, 'theory/THEORY.md');
  const sections = new Map([...t.matchAll(/^## (.+)\n[\s\S]*?(?=^## |$(?![\s\S]))/gm)].map((m) => [m[1], m[0].trim()]));
  const out = {rev, file: h(t), sections: {}};
  for (const k of Object.keys(frozen.theorySections)) out.sections[k] = h(sections.get(headings[k] ?? k) ?? '');
  const {math} = renderDocument(t);
  out.math = {count: math.length, sha256: h(JSON.stringify(math))};
  if (prevMath) out.mathListIdentical = JSON.stringify(prevMath) === JSON.stringify(math);
  prevMath = math;
  console.log(JSON.stringify(out, null, 1));
}
const b = cur.tc025Refresh;
console.log('committed tc025Refresh:', JSON.stringify({file: b.theorySha256, sec: b.sections, math: b.theoryMath.successor}));
// expected value for every frozen section from the checker's newest-block rule
const blocks = Object.values(cur).filter((x) => x && x.bindsTheoryText === true);
const sel = {};
for (const [k, d] of Object.entries(frozen.theorySections)) sel[k] = blocks.map((x) => x.sections?.[k]).filter(Boolean).at(-1) || d;
console.log('selected section digests:', JSON.stringify(sel, null, 1));
