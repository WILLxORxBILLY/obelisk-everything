// SPDX-License-Identifier: MIT
import assert from 'node:assert/strict';
import {existsSync, readFileSync} from 'node:fs';
import test from 'node:test';
import './test_proof_status_correction.mjs';
import {execFileSync, spawnSync} from 'node:child_process';
import {createHash} from 'node:crypto';
import {fileURLToPath} from 'node:url';

const scriptsJson = (name) => JSON.parse(readFileSync(new URL(`./${name}`, import.meta.url), 'utf8'));

function runCli() {
  const run = spawnSync(process.execPath,
    [fileURLToPath(new URL('./check_research.mjs', import.meta.url))], {encoding: 'utf8'});
  assert.ok(run.stdout.trim(), `CLI verification receipt is missing: ${run.stderr}`);
  return {result: JSON.parse(run.stdout), exit: run.status};
}

test('CLI checks the real reading set and reports its counts', () => {
  const {result, exit} = runCli();
  assert.deepEqual(result.errors, []);
  assert.equal(result.status, 'PASS');
  assert.equal(exit, 0);
  // tracker #214: the counts are reported, not pinned (the document count, the bibliography and the theory's formulas
  // grow with approved work); the frozen bibliography is pinned, and so is its size.
  assert.equal(result.frozenBibliographySources, 83);
  assert.ok(result.bibliographySources >= result.frozenBibliographySources);
  assert.ok(result.math['theory/THEORY.md'] > 0);
  assert.ok(result.requiredTheoryPhrases > 0);
});

test('the checked set is exactly its definition; link targets do not expand it (tracker #41)', () => {
  const {result} = runCli();
  const root = fileURLToPath(new URL('../../', import.meta.url));
  const scope = scriptsJson('program_scope.json');
  const listed = execFileSync('git', ['ls-files', '-z'], {cwd: root, encoding: 'utf8', maxBuffer: 64 * 1024 * 1024}).split('\0').filter(Boolean);
  const checked = [...new Set(listed)].filter((name) => name.endsWith('.md')
    && (scope.included.some((p) => name.startsWith(p)) || !scope.excluded.some((p) => name === p || name.startsWith(p))))
    .sort();
  // The definition, written out without the contract's pattern (review finding 3): the pinned set is the checked
  // set minus the files inside a records/runs/<folder>/ run folder, and nothing else.
  const inRunFolder = (name) => name.startsWith('records/runs/') && name.split('/').length > 3;
  assert.equal(result.documents, checked.length);
  assert.equal(result.runRecordDocuments, checked.filter(inRunFolder).length);
});

test('an approved THEORY.md edit needs no refresh block; what the checker requires still fails (tracker #214)', async () => {
  const {checkCoverage} = await checker();
  const docs = readingDocuments();
  // Text added above the first section and inside one, as an approved change adds it: nothing to re-pin.
  const before = 'This is an editorial explanation, not approval of new definitions.';
  assert.ok(docs['theory/THEORY.md'].indexOf(before) < docs['theory/THEORY.md'].indexOf('\n## '));
  const grown = docs['theory/THEORY.md'].replace(before, `${before}\n\nA new paragraph, as an approved change adds one.\n`)
    .replace('## 5. Activation: L2\n', '## 5. Activation: L2\n\nInserted.\n');
  assert.deepEqual(checkCoverage({...docs, 'theory/THEORY.md': grown}), []);
  // A frozen section gone, a required sentence gone, mathematics that does not render: each fails.
  const fails = (edited) => checkCoverage({...docs, 'theory/THEORY.md': edited});
  assert.ok(fails(grown.replace('## 5. Activation: L2\n', '## 5. Activation\n'))
    .includes('Theory section missing: 5. Activation: L2'));
  const phrase = scriptsJson('research_contract.current-edition.json').requiredTheoryPhrases.phrases[0].text;
  assert.ok(fails(grown.replace(phrase, '')).includes(`Theory phrase missing: ${phrase}`));
  assert.ok(fails(`${grown}\n$\\notARealCommand{x}$\n`).some((error) => error.startsWith('Theory math:')));
});

test('a later refresh block renames a frozen section again; the composed map is checked (tracker #224, TC-046)', async () => {
  const {checkCoverage} = await checker();
  const docs = readingDocuments();
  const edition = scriptsJson('research_contract.current-edition.json');
  assert.equal(edition.tc046Refresh.headings['8. The interior accounted for by expressions'], '8. The inside of the cone');
  assert.deepEqual(checkCoverage(docs, edition), []);
  // Without TC-046's rename the old target (tc020's) is gone, and the check names it.
  const withoutRename = structuredClone(edition);
  delete withoutRename.tc046Refresh.headings;
  assert.ok(checkCoverage(docs, withoutRename).includes(
    'Contract refresh: heading target missing: 8. The interior accounted for by expressions -> ' +
    '8. The interior accounted for by cells'));
  // One character of the renamed section changed in its heading: the section is missing.
  const edited = docs['theory/THEORY.md'].replace('## 8. The inside of the cone\n', '## 8. The inside of the cone!\n');
  assert.ok(checkCoverage({...docs, 'theory/THEORY.md': edited}, edition)
    .includes('Theory section missing: 8. The interior accounted for by expressions'));
  // A required phrase may name a file only under theory/history/.
  const outside = structuredClone(edition);
  outside.requiredTheoryPhrases.phrases.find((p) => p.path).path = 'theory/THEORY-copy.md';
  assert.ok(checkCoverage(docs, outside).some((e) => e.startsWith('Contract: requiredTheoryPhrases names a path outside')));
});

test('the contracts keep no hand-kept count or hash of a set that grows (tracker #214)', () => {
  const contract = scriptsJson('research_contract.current-edition.json');
  assert.equal(contract.checkedDocuments, undefined);
  assert.ok(!JSON.stringify(contract).includes('"atCommit"'));
  // The current bibliography grows: its count, URL hash, file hash and cited count are not kept by hand. The frozen
  // predecessor's count and hash stay (that set no longer grows).
  for (const key of ['referencesSha256', 'bibliographyCount', 'bibliographyUrlsSha256', 'citedCount'])
    assert.equal(contract.currentEdition[key], undefined, `currentEdition.${key}`);
  assert.deepEqual(Object.keys(contract.currentEdition).sort(), ['referencesPath', 'retrievalOnly']);
  assert.equal(typeof contract.predecessor.bibliographyCount, 'number');
  assert.ok(!contract.requiredTheoryPhrases.note.includes(' tests/test_'));
  assert.ok(contract.requiredTheoryPhrases.phrases.every(({text, authority}) => text && authority));
  for (const entry of scriptsJson('program_scope.json').linkBases ?? []) assert.equal(entry.sha256, undefined);
});

test('scope paths stay inside this repository (tracker #41)', () => {
  const scope = scriptsJson('program_scope.json');
  assert.deepEqual(scope.external, []);
  const declared = (scope.linkBases ?? []).flatMap(({file, linksRelativeTo}) => [file, linksRelativeTo]);
  for (const prefix of [...scope.external, ...scope.excluded, ...scope.included, ...declared])
    assert.ok(!prefix.startsWith('/') && !prefix.split('/').includes('..'), prefix);
});

test('a declared run-folder copy resolves its links against its declared folder, and only there (tracker #149)', async () => {
  const {checkLinks, declaredBaseTargets} = await checker();
  const copy = 'records/runs/x/COPY.md';
  const files = [copy, 'records/runs/x/own.md', 'theory/changes/TC-1.md', 'theory/history/H.md', 'theory/README.md'];
  const text = '[TC-1](changes/TC-1.md) [Own](own.md) [H](history/H.md)';
  const bases = [{file: copy, linksRelativeTo: 'theory/'}];
  const docs = {[copy]: text};
  const {targets, errors} = declaredBaseTargets(docs, bases, files);
  assert.deepEqual(errors, []);
  assert.deepEqual(checkLinks(docs, files, targets), []);
  assert.ok(checkLinks(docs, files).length > 0, 'undeclared, the theory-relative link is missing');
  // Still fails when the target is missing in the declared folder, or when the mapping leaves the repository.
  for (const link of ['changes/TC-2.md', '../../../outside.md', 'changes/TC-1.md#absent']) {
    const bad = {[copy]: `[Bad](${link})`, 'theory/changes/TC-1.md': '# TC-1\n'};
    const mapped = declaredBaseTargets(bad, bases, files).targets;
    assert.ok(checkLinks(bad, files, mapped).length > 0, link);
  }
  // A link that resolves from the file's own folder is not remapped.
  assert.equal(targets.has(`${copy}\0own.md`), false);
  // Only the listed file is mapped.
  const other = {'records/runs/x/OTHER.md': '[TC-1](changes/TC-1.md)'};
  const unlisted = declaredBaseTargets(other, bases, [...files, 'records/runs/x/OTHER.md']).targets;
  assert.ok(checkLinks(other, [...files, 'records/runs/x/OTHER.md'], unlisted).length > 0);
  // Stale or outside declarations are errors.
  for (const entry of [{file: 'records/runs/x/ABSENT.md', linksRelativeTo: 'theory/'},
    {file: copy, linksRelativeTo: 'nowhere/'}, {file: copy, linksRelativeTo: '../'}, {file: copy}])
    assert.equal(declaredBaseTargets(docs, [entry], files).errors.length, 1, JSON.stringify(entry));
  // tracker #214: no sha256 pin. A declared file that changed keeps its declared folder; a link added to it must still
  // resolve from its own folder or the declared one, and one that resolves from neither is reported.
  const changed = {[copy]: text + ' [r](README.md)'};
  const result = declaredBaseTargets(changed, bases, files);
  assert.deepEqual(result.errors, []);
  assert.deepEqual(checkLinks(changed, files, result.targets), []);
  const broken = {[copy]: text + ' [x](nothing.md)'};
  assert.ok(checkLinks(broken, files, declaredBaseTargets(broken, bases, files).targets).length > 0);
});

test('the real linkBases entries resolve (tracker #149; no count or pin since #214)', async () => {
  const {declaredBaseTargets} = await checker();
  const scope = scriptsJson('program_scope.json');
  const root = fileURLToPath(new URL('../../', import.meta.url));
  const docs = Object.fromEntries(scope.linkBases.map(({file}) => [file, readFileSync(root + file, 'utf8')]));
  const listed = execFileSync('git', ['ls-files', '-z'], {cwd: root, encoding: 'utf8', maxBuffer: 64 * 1024 * 1024}).split('\0').filter(Boolean);
  assert.deepEqual(declaredBaseTargets(docs, scope.linkBases, listed).errors, []);
});

async function checker() {
  assert.ok(existsSync(new URL('./check_research.mjs', import.meta.url)),
    'the research-document verifier is not implemented');
  return import('./check_research.mjs');
}

function readingDocuments() {
  return Object.fromEntries(['theory/THEORY.md', 'theory/CONNECTED-RESEARCH.md',
    'theory/REFERENCES.md', 'theory/README.md', 'theory/RESEARCH-INTEGRATION.md']
    .map((name) => [name, readFileSync(new URL('../../' + name, import.meta.url), 'utf8')]));
}

test('links check rendered targets, headings, escapes, and duplicates', async () => {
  const api = await checker();
  assert.equal(typeof api.checkLinks, 'function', 'link check is missing');
  const docs = {'README.md': '[Part](docs/part(with).md#section)\n',
    'docs/part(with).md': '# Section\n\n[Root](../README.md)\n'};
  assert.deepEqual(api.checkLinks(docs), []);
  assert.deepEqual(api.checkLinks({...docs, 'README.md': '[Folder](docs/)'}), []);
  assert.deepEqual(api.checkLinks({...docs, 'README.md': '[Root](./)'}), []);
  assert.deepEqual(api.checkLinks({'README.md': '[Ref][r]\n\n[r]: #here\n\n# Here\n'}), []);
  for (const target of ['missing.md', '#missing', 'docs/part(with).md#absent',
    '../escape.md', '/absolute.md', 'file:///private/input']) {
    const bad = {...docs, 'README.md': `[Bad](${target})`};
    assert.ok(api.checkLinks(bad).length > 0, target);
  }
  assert.deepEqual(api.checkLinks({'README.md': '`[Not a link](missing.md)`'}), []);
  assert.ok(api.checkLinks({'README.md': '<a id="x"></a>\n\n<a id="x"></a>'}).length > 0);
  const exact = 'https://example.org/circular-cone(JNCA).pdf';
  assert.ok(api.renderDocument(`<${exact}>`).links.includes(exact));
});

test('listed repository targets are not additional checked documents', async () => {
  const {checkLinks} = await checker();
  const source = '../experiments/README.md';
  const target = '../records/archive/example.md';
  const docs = {[source]: '[Archive](../records/archive/example.md#historical)'};
  const files = [source, target];
  assert.deepEqual(checkLinks(docs, files), []);
  assert.deepEqual(Object.keys(docs), [source], 'target is not selected for rendering');
  assert.ok(checkLinks(docs, [source]).length > 0, 'unlisted target rejected');
  for (const link of ['../records/archive/missing.md', '../../../outside.md']) {
    assert.ok(checkLinks({[source]: `[Missing](${link})`}, files).length > 0, link);
  }
  assert.ok(checkLinks({...docs, [target]: '# Different\n'}, files).length > 0,
    'selected target still validates its headings');
  assert.ok(checkLinks({...docs, [target]: '$broken'}, files).length > 0,
    'selected target still validates its mathematics');
});

test('a link that leaves this repository is rejected, including the old ../obelisk/ alias (tracker #41)', async () => {
  const {checkLinks} = await checker();
  const docs = {'README.md': '[Theory](theory/THEORY.md#state-law)', 'theory/THEORY.md': '# State Law\n'};
  assert.deepEqual(checkLinks(docs), []);
  for (const link of ['../obelisk/theory/THEORY.md#state-law', '../experiments/README.md',
    'theory/../../obelisk/theory/THEORY.md']) {
    assert.ok(checkLinks({...docs, 'README.md': `[Out](${link})`}).length > 0, link);
  }
  assert.ok(checkLinks({...docs, 'README.md': '[Missing](theory/THEORY.md#absent)'}).length > 0);
});

test('external directories require listed children and validate README fragments', async () => {
  const {checkLinks} = await checker();
  const name = '../experiments/runs/example/DESIGN.md';
  const directory = '../experiments/runs/example/prompts';
  const docs = {[name]: '[Prompts](prompts/)'};
  const files = [name, `${directory}/sample.txt`];
  assert.deepEqual(checkLinks(docs, files), []);
  for (const target of ['unknown/', '../../../../outside/', 'prompts-other/',
    'prompts/#absent', 'prompts/../unknown/']) {
    assert.ok(checkLinks({[name]: `[Bad](${target})`}, files).length > 0, target);
  }
  assert.ok(checkLinks(docs, [name]).length > 0, 'unlisted children do not admit a directory');
  const withReadme = {...docs, [`${directory}/README.md`]: '# Prompts\n'};
  const listed = [...files, `${directory}/README.md`];
  assert.deepEqual(checkLinks({...withReadme, [name]: '[Prompts](prompts/#prompts)'}, listed), []);
  assert.ok(checkLinks({...withReadme, [name]: '[Bad](prompts/#absent)'}, listed).length > 0);
});

test('no relocation table in this repository: sealed links must resolve directly (tracker #41)', async () => {
  const {checkLinks, relocatedTargets} = await checker();
  assert.equal(typeof relocatedTargets, 'function');
  const docs = {
    'theory/changes/README.md': '[Design](../../PROGRAM-DESIGN.md#42-identifiers)',
    'design/PROGRAM-DESIGN.md': '# 4.2 Identifiers\n',
  };
  assert.equal(relocatedTargets(docs).size, 0);
  assert.ok(checkLinks(docs, Object.keys(docs), relocatedTargets(docs)).length > 0,
    'a link that only a relocation could resolve fails');
  assert.deepEqual(checkLinks({...docs, 'theory/changes/README.md':
    '[Design](../../design/PROGRAM-DESIGN.md#42-identifiers)'}, Object.keys(docs), relocatedTargets(docs)), []);
  // checkLinks still honours an explicit map, and still validates the mapped target.
  const targets = new Map([['theory/changes/README.md\0../../PROGRAM-DESIGN.md', 'design/PROGRAM-DESIGN.md']]);
  assert.deepEqual(checkLinks(docs, Object.keys(docs), targets), []);
  assert.ok(checkLinks(docs, ['theory/changes/README.md'], targets).length > 0,
    'a mapping must not admit an unlisted target');
  assert.ok(checkLinks({...docs,
    'theory/changes/README.md': '[Missing](../../PROGRAM-DESIGN.md#not-a-heading)',
  }, Object.keys(docs), targets).length > 0);
});

test('the October checkpoint cannot be satisfied by a planted or hidden copy (tracker #228, review-228 finding 6)', async () => {
  const api = await checker();
  const docs = readingDocuments();
  const readme = docs['theory/README.md'];
  const at = readme.indexOf('## Current planning state\n');
  assert.ok(at > 0, 'the checkpoint heading is in theory/README.md, below its new opening');
  const copy = Buffer.from(readme).subarray(Buffer.byteLength(readme.slice(0, at)),
    Buffer.byteLength(readme.slice(0, at)) + 1784).toString('utf8');
  const plants = {
    // an exact copy of the pinned bytes placed above, then the visible checkpoint edited
    'copy above, visible edited': copy + '\n\n' + readme.replace('**Nothing decided.**', '**Decided.**'),
    // the copy hidden in an HTML comment at the top, then the visible checkpoint deleted
    'copy in a comment, visible deleted': '<!--\n' + copy + '\n-->\n' + readme.slice(0, at),
    // the copy hidden in a fenced code block, then the visible checkpoint deleted
    'copy in a code block, visible deleted': '```\n' + copy + '\n```\n' + readme.slice(0, at),
  };
  for (const [name, text] of Object.entries(plants)) {
    const errors = api.checkCoverage({...docs, 'theory/README.md': text});
    assert.ok(errors.some((e) => e.startsWith('Historical checkpoint')), 'undetected plant: ' + name);
  }
  // the checkpoint moved, unchanged, still passes
  assert.ok(!api.checkCoverage({...docs, 'theory/README.md': readme.slice(at) + '\n' + readme.slice(0, at)})
    .some((e) => e.startsWith('Historical checkpoint')));
});

test('coverage rejects omissions, source changes, and core-theory changes', async () => {
  const api = await checker();
  assert.equal(typeof api.checkCoverage, 'function', 'coverage check is missing');
  const docs = readingDocuments();
  assert.deepEqual(api.checkCoverage(docs), []);
  const changes = [
    ['theory/CONNECTED-RESEARCH.md', '### Joint uncertainty must remain joint', ''],
    ['theory/CONNECTED-RESEARCH.md', '**Low activity can retain organization.**', ''],
    ['theory/CONNECTED-RESEARCH.md', 'REFERENCES.md#source-83', 'REFERENCES.md#source-84'],
    ['theory/REFERENCES.md', '<a id="source-83"></a>', ''],
    ['theory/REFERENCES.md', '<a id="source-83"></a>', '<a id="source-82"></a>'],
    ['theory/REFERENCES.md', 'circular-cone(JNCA).pdf', 'circular-cone.pdf'],
    // tracker #214: a THEORY.md edit fails only where it removes what the checker requires (a frozen section, a
    // required sentence) or breaks the mathematics; rewording a sentence is an approved change's business.
    ['theory/THEORY.md', '## 5. Activation: L2', '## 5. Activation'],
    ['theory/THEORY.md', 'No trace-sensitive geometry is adopted.', ''],
    ['theory/THEORY.md', 'V(W)=L2(W)\\,L3(W)', 'V(W)=L2(W)\\notARealCommand L3(W)'],
    ['theory/README.md', '**Nothing decided.**', '**Decided.**'],
  ];
  for (const [name, before, after] of changes) {
    assert.ok(docs[name].includes(before), 'test mutation target: ' + before);
    const changed = {...docs, [name]: docs[name].replace(before, after)};
    assert.ok(api.checkCoverage(changed).length > 0, 'undetected: ' + before);
  }
});

test('public-reading privacy rejects identifiers and process suffixes', async () => {
  const api = await checker();
  assert.equal(typeof api.checkPrivacy, 'function', 'privacy check is missing');
  for (const sample of [
    '/Users/example/private/file.md', 'file:///private/input',
    '20000101_000000_abcdef', 'message 123456', 'D123456 → 654321',
    'obelisk-reconciliation-example', 'S49', 'G32/G33', 'PW17',
    'explicitly accepted', 'explicitly included at closeout',
    'retained under the closeout requirement',
  ]) assert.ok(api.checkPrivacy(sample).length > 0, sample);
  assert.deepEqual(api.checkPrivacy('L1, L2, L3 and V. Gödel, 1964, p. 268.'), []);
});

test('unpaired dollar prices render as text without accepting broken math', async () => {
  const {renderDocument} = await checker();
  const sample = 'TypeSafe support (108 attempts, $0.002 calculated).';
  const result = renderDocument(sample);
  assert.equal(result.math.length, 0);
  assert.ok(result.html.includes('$0.002 calculated'));
  assert.equal(renderDocument('Cost: $12.50.').math.length, 0);
  assert.equal(renderDocument('$0.002$').math.length, 1);
  for (const expression of ['$x', '$2 + 2', '$2x', '$2^3', '$2 \\times x']) {
    assert.throws(() => renderDocument(expression), /Unclosed inline math/, expression);
  }
});

test('math delimiters fail closed, but code and escaped dollars are not math', async () => {
  const {renderDocument} = await checker();
  assert.throws(() => renderDocument('$x'), /Unclosed inline math/);
  assert.throws(() => renderDocument('$$\nx\n'), /Unclosed display math/);
  assert.equal(renderDocument('`$x`\n\n```tex\n$bad\n```\n\n\\$5').math.length, 0);
});

test('render inline and display math; reject an invalid command', async () => {
  const {renderDocument} = await checker();
  const result = renderDocument('# Test\n\n$V=L2\\times L3$\n\n$$\nx^2\n$$\n');
  assert.equal(result.math.length, 2);
  assert.match(result.html, /class="katex"/);
  assert.match(result.html, /class="katex-display"/);
  assert.throws(() => renderDocument('$\\notARealCommand{x}$'), /KaTeX/);
});
