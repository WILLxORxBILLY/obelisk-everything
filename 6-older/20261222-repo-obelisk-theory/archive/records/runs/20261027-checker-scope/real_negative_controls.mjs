// tracker #41: the #37 negative controls, run through the REAL checkCoverage of <root>/.github/scripts/check_research.mjs
// with the real markdown-it / katex / github-slugger (resolved by resolve_external_modules.mjs; nothing installed).
// Same cases as records/runs/20261026-research-contract/realjs_stub_check.mjs and run_simulations.sh, plus wrong-hash
// cases. Each case copies check_research.mjs and both contracts into <scratch>/caseN (the case's contract edited
// there), imports it, and calls checkCoverage on the five reading files read from git at <rev> (default HEAD).
// Usage: node real_negative_controls.mjs <root> <empty scratch dir>
import {mkdirSync, writeFileSync, readFileSync, copyFileSync} from 'node:fs';
import {join} from 'node:path';
import {pathToFileURL, fileURLToPath} from 'node:url';
import {execFileSync} from 'node:child_process';
import {createHash} from 'node:crypto';

const [root, scratch] = process.argv.slice(2);
const here = fileURLToPath(new URL('.', import.meta.url));
const prev = '/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261026-research-contract';
const reading = ['theory/THEORY.md', 'theory/CONNECTED-RESEARCH.md', 'theory/REFERENCES.md', 'theory/README.md',
  'theory/RESEARCH-INTEGRATION.md'];
const show = (rev, p) => execFileSync('git', ['show', `${rev}:${p}`], {cwd: root, encoding: 'utf8', maxBuffer: 1 << 26});
const docsAt = (rev) => Object.fromEntries(reading.map((p) => [p, show(rev, p)]));
const current = join(root, '.github/scripts/research_contract.current-edition.json');
const flip = (hex) => hex.slice(0, -1) + (hex.at(-1) === '0' ? '1' : '0');
const edit = (fn) => { const c = JSON.parse(readFileSync(current, 'utf8')); fn(c); return c; };
const insert5 = ['## 5. Activation: L2\n', '## 5. Activation: L2\n\nInserted.\n'];
const plantedDigest = (() => {
  const edited = show('HEAD', 'theory/THEORY.md').replace(insert5[0], insert5[1]);
  const body = [...edited.matchAll(/^## (.+)\n[\s\S]*?(?=^## |$(?![\s\S]))/gm)].find((m) => m[1] === '5. Activation: L2')[0].trim();
  return createHash('sha256').update(body).digest('hex');
})();
const cases = [
  {label: 'control: HEAD reading files, committed contract (must pass)', rev: 'HEAD'},
  {label: 'NEGATIVE CONTROL 1: 21b654b^ reading files, committed contract (pre-TC-020 text must fail)', rev: '21b654b^'},
  {label: 'NEGATIVE CONTROL 2 = adversarial (a): empty replacement, phrase deleted from companion', rev: 'HEAD',
    contractFile: join(prev, 'adversarial-empty-replacement.json'), deleteFromCompanion: '1. **Constraints organize.**'},
  {label: 'NEGATIVE CONTROL 3 = adversarial (b): section 9 aliased onto section 2', rev: 'HEAD',
    contractFile: join(prev, 'adversarial-heading-alias.json')},
  {label: 'NEGATIVE CONTROL 4 = adversarial (c): section 9 aliased onto Research connections, section 9 prose rewritten',
    rev: 'HEAD', contractFile: join(prev, 'adversarial-unpinned-alias.json'),
    theoryEdit: ['No particular driving law is selected', 'A particular driving law is selected']},
  {label: 'NEGATIVE CONTROL 2, rebased onto the current contract (-v41)', rev: 'HEAD',
    contractFile: join(here, 'adversarial-empty-replacement-v41.json'), deleteFromCompanion: '1. **Constraints organize.**'},
  {label: 'NEGATIVE CONTROL 3, rebased (-v41)', rev: 'HEAD', contractFile: join(here, 'adversarial-heading-alias-v41.json')},
  {label: 'NEGATIVE CONTROL 4, rebased (-v41)', rev: 'HEAD', contractFile: join(here, 'adversarial-unpinned-alias-v41.json'),
    theoryEdit: ['No particular driving law is selected', 'A particular driving law is selected']},
  {label: 'NEGATIVE CONTROL 2, rebased onto the follow-up contract (-head)', rev: 'HEAD',
    contractFile: join(here, 'adversarial-empty-replacement-head.json'), deleteFromCompanion: '1. **Constraints organize.**'},
  {label: 'NEGATIVE CONTROL 3, rebased (-head)', rev: 'HEAD', contractFile: join(here, 'adversarial-heading-alias-head.json')},
  {label: 'NEGATIVE CONTROL 4, rebased (-head)', rev: 'HEAD', contractFile: join(here, 'adversarial-unpinned-alias-head.json'),
    theoryEdit: ['No particular driving law is selected', 'A particular driving law is selected']},
  {label: 'NEGATIVE CONTROL 2, rebased onto the TC-023 contract (-tc023)', rev: 'HEAD',
    contractFile: join(here, 'adversarial-empty-replacement-tc023.json'), deleteFromCompanion: '1. **Constraints organize.**'},
  {label: 'NEGATIVE CONTROL 3, rebased (-tc023)', rev: 'HEAD', contractFile: join(here, 'adversarial-heading-alias-tc023.json')},
  {label: 'NEGATIVE CONTROL 4, rebased (-tc023)', rev: 'HEAD', contractFile: join(here, 'adversarial-unpinned-alias-tc023.json'),
    theoryEdit: ['No particular driving law is selected', 'A particular driving law is selected']},
  {label: 'NEGATIVE CONTROL 2, rebased onto the marked contract (-r1)', rev: 'HEAD',
    contractFile: join(here, 'adversarial-empty-replacement-r1.json'), deleteFromCompanion: '1. **Constraints organize.**'},
  {label: 'NEGATIVE CONTROL 3, rebased (-r1)', rev: 'HEAD', contractFile: join(here, 'adversarial-heading-alias-r1.json')},
  {label: 'NEGATIVE CONTROL 4, rebased (-r1)', rev: 'HEAD', contractFile: join(here, 'adversarial-unpinned-alias-r1.json'),
    theoryEdit: ['No particular driving law is selected', 'A particular driving law is selected']},
  {label: 'WRONG HASH: last hex digit of the tc023Refresh section 3 digest flipped', rev: 'HEAD',
    contract: edit((c) => { if (c.tc023Refresh) { const s = c.tc023Refresh.sections; const k = '3. Content, expression, state, and observation'; s[k] = flip(s[k]); } })},
  {label: 'WRONG HASH: last hex digit of the tc023Refresh theory-math sha256 flipped', rev: 'HEAD',
    contract: edit((c) => { if (c.tc023Refresh) { const m = c.tc023Refresh.theoryMath.successor; m.sha256 = flip(m.sha256); } })},
  {label: 'WRONG COUNT: tc023Refresh theory-math count 163', rev: 'HEAD',
    contract: edit((c) => { if (c.tc023Refresh) c.tc023Refresh.theoryMath.successor.count = 163; })},
  {label: 'WRONG HASH: last hex digit of the tc023Refresh whole-file sha256 flipped', rev: 'HEAD',
    contract: edit((c) => { if (c.tc023Refresh) { const t = c.tc023Refresh.theorySha256; t.successor = flip(t.successor); } })},
  {label: 'WRONG HASH: last hex digit of the tc022CarrierRefresh section 8 digest flipped', rev: 'HEAD', optional: 'tc022CarrierRefresh',
    contract: (() => { const c = JSON.parse(readFileSync(current, 'utf8')); if (c.tc022CarrierRefresh) { const s = c.tc022CarrierRefresh.sections; const k = '8. The interior accounted for by expressions'; s[k] = flip(s[k]); } return c; })()},
  {label: 'REVIEW F2: THEORY.md preamble sentence changed, contract unedited', rev: 'HEAD',
    theoryEdit: ['This is an editorial explanation, not approval of new definitions.', 'This is the approved statement of the definitions.']},
  {label: 'RECHECK R1: line added to section 5, its digest planted in checkedDocuments (unmarked block)', rev: 'HEAD',
    theoryEdit: insert5, contract: edit((c) => { c.checkedDocuments.sections = {'5. Activation: L2': plantedDigest}; })},
  {label: 'RECHECK R1 variant: the same, with checkedDocuments also marked bindsTheoryText (the node allowlist test must catch it)', rev: 'HEAD',
    theoryEdit: insert5, contract: edit((c) => { c.checkedDocuments.bindsTheoryText = true; c.checkedDocuments.sections = {'5. Activation: L2': plantedDigest}; })},
  {label: 'WRONG HASH: last hex digit of the section 5 digest flipped', rev: 'HEAD',
    contract: edit((c) => { const s = c.tc020CarrierRefresh.sections; s['5. Activation: L2'] = flip(s['5. Activation: L2']); })},
  {label: 'WRONG HASH: last hex digit of the theory-math sha256 flipped (tc020CarrierRefresh; superseded once tc022CarrierRefresh exists)', rev: 'HEAD',
    contract: edit((c) => { const m = c.tc020CarrierRefresh.theoryMath.successor; m.sha256 = flip(m.sha256); })},
  {label: 'WRONG COUNT: theory-math count 162 (tc020CarrierRefresh; superseded once tc022CarrierRefresh exists)', rev: 'HEAD',
    contract: edit((c) => { c.tc020CarrierRefresh.theoryMath.successor.count = 162; })},
  {label: 'WRONG HASH: last hex digit of the tc022CarrierRefresh theory-math sha256 flipped', rev: 'HEAD',
    contract: edit((c) => { if (c.tc022CarrierRefresh) { const m = c.tc022CarrierRefresh.theoryMath.successor; m.sha256 = flip(m.sha256); } })},
  {label: 'WRONG COUNT: tc022CarrierRefresh theory-math count 162', rev: 'HEAD',
    contract: edit((c) => { if (c.tc022CarrierRefresh) c.tc022CarrierRefresh.theoryMath.successor.count = 162; })},
  {label: 'WRONG HASH: last hex digit of currentEdition.referencesSha256 flipped', rev: 'HEAD',
    contract: edit((c) => { c.currentEdition.referencesSha256 = flip(c.currentEdition.referencesSha256); })},
];
const results = [];
for (const [i, k] of cases.entries()) {
  const d = join(scratch, `case${i}`); mkdirSync(d, {recursive: true});
  copyFileSync(join(root, '.github/scripts/check_research.mjs'), join(d, 'check_research.mjs'));
  copyFileSync(join(root, '.github/scripts/research_contract.json'), join(d, 'research_contract.json'));
  if (k.contract) writeFileSync(join(d, 'research_contract.current-edition.json'), JSON.stringify(k.contract, null, 2));
  else copyFileSync(k.contractFile ?? current, join(d, 'research_contract.current-edition.json'));
  for (const extra of ['research_link_targets.py', 'program_scope.json'])
    try { copyFileSync(join(root, '.github/scripts', extra), join(d, extra)); } catch {}
  const {checkCoverage} = await import(pathToFileURL(join(d, 'check_research.mjs')).href);
  const docs = docsAt(k.rev);
  if (k.deleteFromCompanion) {
    if (!docs['theory/CONNECTED-RESEARCH.md'].includes(k.deleteFromCompanion)) throw new Error('phrase not found');
    docs['theory/CONNECTED-RESEARCH.md'] = docs['theory/CONNECTED-RESEARCH.md'].replace(k.deleteFromCompanion, '');
  }
  if (k.theoryEdit) {
    if (!docs['theory/THEORY.md'].includes(k.theoryEdit[0])) throw new Error('theory text to replace not found');
    docs['theory/THEORY.md'] = docs['theory/THEORY.md'].replace(k.theoryEdit[0], k.theoryEdit[1]);
  }
  const errors = checkCoverage(docs);
  results.push({case: k.label, verdict: errors.length ? 'FAIL' : 'PASS', errors});
  console.log(JSON.stringify(results.at(-1)));
}
