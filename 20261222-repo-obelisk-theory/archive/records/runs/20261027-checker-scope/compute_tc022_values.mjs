// tracker #41 (#40 contract refresh): computes, exactly as check_research.mjs's checkCoverage does, the THEORY.md section
// digests (sha256 of the trimmed '## ' section) and the theory-math token count and sha256 at two revisions, with the
// real markdown-it/katex (resolved by resolve_external_modules.mjs). It compares each with the value the contract's
// tc020CarrierRefresh selects, so the output shows which pinned values TC-022 (35e9bce) changed and to what.
// Usage: node compute_tc022_values.mjs <root>   (reads git objects only)
import {readFileSync} from 'node:fs';
import {join} from 'node:path';
import {pathToFileURL} from 'node:url';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
const [root] = process.argv.slice(2);
const {renderDocument} = await import(pathToFileURL(join(root, '.github/scripts/check_research.mjs')).href);
const frozen = JSON.parse(readFileSync(join(root, '.github/scripts/research_contract.json'), 'utf8'));
const current = JSON.parse(execFileSync('git', ['show', '9f7f9b8:.github/scripts/research_contract.current-edition.json'], {cwd: root, encoding: 'utf8'}));
const r = current.tc020CarrierRefresh;
const hash = (t) => createHash('sha256').update(t).digest('hex');
for (const rev of ['35e9bce^', '35e9bce', 'HEAD']) {
  const text = execFileSync('git', ['show', `${rev}:theory/THEORY.md`], {cwd: root, encoding: 'utf8'});
  const sections = new Map([...text.matchAll(/^## (.+)\n[\s\S]*?(?=^## |$(?![\s\S]))/gm)].map((m) => [m[1], m[0].trim()]));
  const changed = [];
  for (const heading of Object.keys(frozen.theorySections)) {
    const pinned = r.sections?.[heading] || current.proofStatusCorrection?.sections?.[heading]
      || current.theoryClarification?.sections?.[heading] || frozen.theorySections[heading];
    const actual = hash(sections.get(r.headings?.[heading] ?? heading) ?? '');
    if (actual !== pinned) changed.push({heading, pinned, actual});
  }
  const {math} = renderDocument(text);
  console.log(JSON.stringify({rev, fileSha256: hash(text), sectionsDifferingFromTc020: changed,
    math: {count: math.length, sha256: hash(JSON.stringify(math))},
    tc020Math: r.theoryMath.successor}));
}
