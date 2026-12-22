// tracker #41: end-to-end negative controls through the CLI (node .github/scripts/check_research.mjs) and the node
// CLI test, on a scratch checkout whose CLI passes. For each case it edits the scratch checkout's contract and/or
// reading files, runs the CLI (and, for the pin case, test_research.mjs), records status, exit and errors, then
// restores the original bytes. Never run on the repository itself.
// Usage: node cli_negative_controls.mjs <scratch checkout whose CLI passes>
import {readFileSync, writeFileSync} from 'node:fs';
import {join} from 'node:path';
import {spawnSync, execFileSync} from 'node:child_process';
import {createHash} from 'node:crypto';
const [root] = process.argv.slice(2);
if (!root.includes('/scratchpad/')) throw new Error('refusing: not a scratch checkout');
const P = '/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261026-research-contract';
const H = '/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468/records/runs/20261027-checker-scope';
const contractPath = join(root, '.github/scripts/research_contract.current-edition.json');
const reading = ['theory/THEORY.md', 'theory/CONNECTED-RESEARCH.md', 'theory/REFERENCES.md', 'theory/README.md',
  'theory/RESEARCH-INTEGRATION.md'];
const files = [contractPath, ...reading.map((p) => join(root, p))];
const original = new Map(files.map((f) => [f, readFileSync(f)]));
const restore = () => { for (const [f, b] of original) writeFileSync(f, b); };
const flip = (hex) => hex.slice(0, -1) + (hex.at(-1) === '0' ? '1' : '0');
const editContract = (fn) => { const c = JSON.parse(original.get(contractPath)); fn(c); writeFileSync(contractPath, JSON.stringify(c, null, 2) + '\n'); };
const editDoc = (p, a, b) => { const f = join(root, p); const t = readFileSync(f, 'utf8'); if (!t.includes(a)) throw new Error(`not found: ${a}`); writeFileSync(f, t.replace(a, b)); };
const section5Digest = () => {
  const text = readFileSync(join(root, 'theory/THEORY.md'), 'utf8');
  const body = [...text.matchAll(/^## (.+)\n[\s\S]*?(?=^## |$(?![\s\S]))/gm)].find((m) => m[1] === '5. Activation: L2')[0].trim();
  return createHash('sha256').update(body).digest('hex');
};
const cases = [
  ['control (no edit)', () => {}],
  ['NEGATIVE CONTROL 1: the five reading files from 21b654b^', () => { for (const p of reading)
    writeFileSync(join(root, p), execFileSync('git', ['show', `21b654b^:${p}`], {cwd: root})); }],
  ['NEGATIVE CONTROL 2 = adversarial (a), #37 file as is (no checkedDocuments block)', () => { writeFileSync(contractPath, readFileSync(join(P, 'adversarial-empty-replacement.json')));
    editDoc('theory/CONNECTED-RESEARCH.md', '1. **Constraints organize.**', ''); }],
  ['NEGATIVE CONTROL 3 = adversarial (b), #37 file as is', () => writeFileSync(contractPath, readFileSync(join(P, 'adversarial-heading-alias.json')))],
  ['NEGATIVE CONTROL 4 = adversarial (c), #37 file as is', () => { writeFileSync(contractPath, readFileSync(join(P, 'adversarial-unpinned-alias.json')));
    editDoc('theory/THEORY.md', 'No particular driving law is selected', 'A particular driving law is selected'); }],
  ['NEGATIVE CONTROL 2 = adversarial (a), rebased onto the current contract (-v41)', () => { writeFileSync(contractPath, readFileSync(join(H, 'adversarial-empty-replacement-v41.json')));
    editDoc('theory/CONNECTED-RESEARCH.md', '1. **Constraints organize.**', ''); }],
  ['NEGATIVE CONTROL 3 = adversarial (b), rebased (-v41)', () => writeFileSync(contractPath, readFileSync(join(H, 'adversarial-heading-alias-v41.json')))],
  ['NEGATIVE CONTROL 4 = adversarial (c), rebased (-v41)', () => { writeFileSync(contractPath, readFileSync(join(H, 'adversarial-unpinned-alias-v41.json')));
    editDoc('theory/THEORY.md', 'No particular driving law is selected', 'A particular driving law is selected'); }],
  ['NEGATIVE CONTROL 2 = adversarial (a), rebased onto the follow-up contract (-head)', () => { writeFileSync(contractPath, readFileSync(join(H, 'adversarial-empty-replacement-head.json')));
    editDoc('theory/CONNECTED-RESEARCH.md', '1. **Constraints organize.**', ''); }],
  ['NEGATIVE CONTROL 3 = adversarial (b), rebased (-head)', () => writeFileSync(contractPath, readFileSync(join(H, 'adversarial-heading-alias-head.json')))],
  ['NEGATIVE CONTROL 4 = adversarial (c), rebased (-head)', () => { writeFileSync(contractPath, readFileSync(join(H, 'adversarial-unpinned-alias-head.json')));
    editDoc('theory/THEORY.md', 'No particular driving law is selected', 'A particular driving law is selected'); }],
  ['NEGATIVE CONTROL 2 = adversarial (a), rebased onto the TC-023 contract (-tc023)', () => { writeFileSync(contractPath, readFileSync(join(H, 'adversarial-empty-replacement-tc023.json')));
    editDoc('theory/CONNECTED-RESEARCH.md', '1. **Constraints organize.**', ''); }],
  ['NEGATIVE CONTROL 3 = adversarial (b), rebased (-tc023)', () => writeFileSync(contractPath, readFileSync(join(H, 'adversarial-heading-alias-tc023.json')))],
  ['NEGATIVE CONTROL 4 = adversarial (c), rebased (-tc023)', () => { writeFileSync(contractPath, readFileSync(join(H, 'adversarial-unpinned-alias-tc023.json')));
    editDoc('theory/THEORY.md', 'No particular driving law is selected', 'A particular driving law is selected'); }],
  ['NEGATIVE CONTROL 2 = adversarial (a), rebased onto the marked contract (-r1)', () => { writeFileSync(contractPath, readFileSync(join(H, 'adversarial-empty-replacement-r1.json')));
    editDoc('theory/CONNECTED-RESEARCH.md', '1. **Constraints organize.**', ''); }],
  ['NEGATIVE CONTROL 3 = adversarial (b), rebased (-r1)', () => writeFileSync(contractPath, readFileSync(join(H, 'adversarial-heading-alias-r1.json')))],
  ['NEGATIVE CONTROL 4 = adversarial (c), rebased (-r1)', () => { writeFileSync(contractPath, readFileSync(join(H, 'adversarial-unpinned-alias-r1.json')));
    editDoc('theory/THEORY.md', 'No particular driving law is selected', 'A particular driving law is selected'); }],
  ['WRONG HASH: tc023Refresh section 3 digest, last hex digit flipped', () => editContract((c) => {
    const s = c.tc023Refresh.sections; const k = '3. Content, expression, state, and observation'; s[k] = flip(s[k]); })],
  ['WRONG HASH: tc023Refresh theory-math sha256, last hex digit flipped', () => editContract((c) => {
    const m = c.tc023Refresh.theoryMath.successor; m.sha256 = flip(m.sha256); })],
  ['WRONG COUNT: tc023Refresh theory-math count 163', () => editContract((c) => { c.tc023Refresh.theoryMath.successor.count = 163; })],
  ['WRONG HASH: tc023Refresh whole-file sha256, last hex digit flipped', () => editContract((c) => {
    const t = c.tc023Refresh.theorySha256; t.successor = flip(t.successor); })],
  ['WRONG HASH: tc022CarrierRefresh section 8 digest, last hex digit flipped', () => editContract((c) => {
    const s = c.tc022CarrierRefresh.sections; const k = '8. The interior accounted for by expressions'; s[k] = flip(s[k]); })],
  ['WRONG HASH: section 5 digest, last hex digit flipped', () => editContract((c) => {
    const s = c.tc020CarrierRefresh.sections; s['5. Activation: L2'] = flip(s['5. Activation: L2']); })],
  ['WRONG HASH: tc020CarrierRefresh theory-math sha256, last hex digit flipped (superseded once tc022CarrierRefresh exists)', () => editContract((c) => {
    const m = c.tc020CarrierRefresh.theoryMath.successor; m.sha256 = flip(m.sha256); })],
  ['WRONG HASH: tc022CarrierRefresh theory-math sha256, last hex digit flipped', () => editContract((c) => {
    const m = c.tc022CarrierRefresh.theoryMath.successor; m.sha256 = flip(m.sha256); })],
  ['WRONG COUNT: tc022CarrierRefresh theory-math count 162', () => editContract((c) => {
    c.tc022CarrierRefresh.theoryMath.successor.count = 162; })],
  ['WRONG HASH: currentEdition.referencesSha256, last hex digit flipped', () => editContract((c) => {
    c.currentEdition.referencesSha256 = flip(c.currentEdition.referencesSha256); })],
  ['UNEDITED CONTRACT, edited theory: one line inserted into section 5', () => editDoc('theory/THEORY.md', '## 5. Activation: L2\n', '## 5. Activation: L2\n\nInserted.\n')],
  ['REVIEW F2: THEORY.md preamble sentence changed, contract unedited (must fail since the whole-file check)', () => editDoc('theory/THEORY.md',
    'This is an editorial explanation, not approval of new definitions.', 'This is the approved statement of the definitions.')],
  ['REVIEW F3: runRecordPattern widened to theory/, count and sha re-pinned to the CLI output (test_research.mjs must fail)', () => {
    const wide = '^(records/runs/[^/]+/|theory/)';
    editContract((c) => { c.checkedDocuments.runRecordPattern = wide; });
    const out = JSON.parse(spawnSync(process.execPath, ['.github/scripts/check_research.mjs'], {cwd: root, encoding: 'utf8'}).stdout);
    editContract((c) => { Object.assign(c.checkedDocuments, {runRecordPattern: wide, count: out.pinnedDocuments.count, sha256: out.pinnedDocuments.sha256}); });
  }, true],
  ['RECHECK R1: line added to section 5, its digest planted in checkedDocuments (unmarked block)', () => {
    editDoc('theory/THEORY.md', '## 5. Activation: L2\n', '## 5. Activation: L2\n\nInserted.\n');
    editContract((c) => { c.checkedDocuments.sections = {'5. Activation: L2': section5Digest()}; }); }],
  ['RECHECK R1 variant: the same, checkedDocuments also marked bindsTheoryText (test_research.mjs must fail)', () => {
    editDoc('theory/THEORY.md', '## 5. Activation: L2\n', '## 5. Activation: L2\n\nInserted.\n');
    editContract((c) => { c.checkedDocuments.bindsTheoryText = true; c.checkedDocuments.sections = {'5. Activation: L2': section5Digest()}; }); }, true],
  ['WRONG DOCUMENTS PIN: checkedDocuments.count 107 (test_research.mjs must fail; the CLI does not enforce the pin)', () => editContract((c) => { c.checkedDocuments.count = 107; }), true],
  ['WRONG DOCUMENTS PIN: checkedDocuments.sha256 last hex digit flipped (test_research.mjs must fail)', () => editContract((c) => { c.checkedDocuments.sha256 = flip(c.checkedDocuments.sha256); }), true],
];
try {
  for (const [label, apply, runTest] of cases) {
    restore(); apply();
    const cli = spawnSync(process.execPath, ['.github/scripts/check_research.mjs'], {cwd: root, encoding: 'utf8'});
    let parsed; try { parsed = JSON.parse(cli.stdout); } catch { parsed = {status: 'UNPARSED', errors: [cli.stderr.trim()]}; }
    const row = {case: label, cliStatus: parsed.status, cliExit: cli.status, errors: parsed.errors};
    if (runTest) {
      const t = spawnSync(process.execPath, ['--test', '.github/scripts/test_research.mjs'], {cwd: root, encoding: 'utf8'});
      row.testResearchExit = t.status;
      row.testResearchFailing = t.stdout.split('\n').filter((l) => l.startsWith('✖') && !l.includes('failing tests')).map((l) => l.replace(/ \([\d.]+ms\)$/, ''));
      row.pinAssertion = (t.stdout.match(/the pinned (document )?set (changed|must be)[^\n]*/) || [''])[0];
    }
    console.log(JSON.stringify(row));
  }
} finally { restore(); }
const check = spawnSync('git', ['status', '--short'], {cwd: root, encoding: 'utf8'}).stdout;
console.log(JSON.stringify({restoredGitStatus: check.trim().split('\n')}));
