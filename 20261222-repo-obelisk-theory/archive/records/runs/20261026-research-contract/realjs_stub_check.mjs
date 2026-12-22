// tracker #37: runs the REAL checkCoverage() from .github/scripts/check_research.mjs (working tree) with stub
// markdown-it / katex / github-slugger modules that throw, so every check except the math rendering is the real JS.
// Nothing is installed: the stubs are three tiny local files written into a scratch folder given as an argument.
// Usage: node realjs_stub_check.mjs <repo root> <empty scratch dir>
import {mkdirSync, writeFileSync, readFileSync, copyFileSync} from 'node:fs';
import {join} from 'node:path';
import {pathToFileURL, fileURLToPath} from 'node:url';
const [root, scratch] = process.argv.slice(2);
const here = fileURLToPath(new URL('.', import.meta.url));
const read = (p) => readFileSync(join(root, p), 'utf8');
const stub = (name, body) => {
  const d = join(scratch, 'node_modules', name); mkdirSync(d, {recursive: true});
  writeFileSync(join(d, 'package.json'), JSON.stringify({name, type: 'module', main: 'index.js'}));
  writeFileSync(join(d, 'index.js'), body);
};
mkdirSync(scratch, {recursive: true});
stub('markdown-it', "export default class { constructor() { throw new Error('stub markdown-it (not installed)'); } }\n");
stub('katex', "export default {renderToString() { throw new Error('stub katex'); }};\n");
stub('github-slugger', "export default class { slug(s) { return s; } }\n");
const cases = [
  ['finished tree', '.github/scripts/research_contract.current-edition.json', null],
  ['adversarial (a) empty replacement, phrase deleted', join(here, 'adversarial-empty-replacement.json'), '1. **Constraints organize.**'],
  ['adversarial (b) section 9 aliased onto section 2', join(here, 'adversarial-heading-alias.json'), null],
  ['adversarial (c) section 9 aliased onto Research connections, section 9 prose rewritten',
    join(here, 'adversarial-unpinned-alias.json'), null,
    ['No particular driving law is selected', 'A particular driving law is selected']],
];
const docs0 = Object.fromEntries(['theory/THEORY.md', 'theory/CONNECTED-RESEARCH.md', 'theory/REFERENCES.md',
  'theory/README.md', 'theory/RESEARCH-INTEGRATION.md'].map((p) => [p, read(p)]));
for (const [i, [label, contractPath, deletion, theoryEdit]] of cases.entries()) {
  const d = join(scratch, `case${i}`); mkdirSync(d, {recursive: true});
  copyFileSync(join(root, '.github/scripts/check_research.mjs'), join(d, 'check_research.mjs'));
  copyFileSync(join(root, '.github/scripts/research_contract.json'), join(d, 'research_contract.json'));
  copyFileSync(contractPath.startsWith('/') ? contractPath : join(root, contractPath), join(d, 'research_contract.current-edition.json'));
  const {checkCoverage} = await import(pathToFileURL(join(d, 'check_research.mjs')).href);
  const docs = {...docs0};
  if (deletion) docs['theory/CONNECTED-RESEARCH.md'] = docs['theory/CONNECTED-RESEARCH.md'].replace(deletion, '');
  if (theoryEdit) {
    if (!docs['theory/THEORY.md'].includes(theoryEdit[0])) throw new Error('theory text to replace not found');
    docs['theory/THEORY.md'] = docs['theory/THEORY.md'].replace(theoryEdit[0], theoryEdit[1]);
  }
  console.log(JSON.stringify({case: label, errors: checkCoverage(docs)}));
}
