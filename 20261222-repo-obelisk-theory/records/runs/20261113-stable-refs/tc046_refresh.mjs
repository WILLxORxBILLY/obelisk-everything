// tracker #224: the THEORY.md digests of TC-046's refresh block (tc046Refresh), computed as every earlier refresh block's
// were: a section is the text from its "## " heading up to the next "## " (or the end), trimmed, as
// .github/scripts/check_research.mjs splits it; a digest is the sha256 (hex) of that text; theorySha256 is the sha256 of
// the whole file; theoryMath is the count and the sha256 of JSON.stringify of the mathematics renderDocument collects
// (the method of the pre-#214 checker, git show 8e472d5e^:.github/scripts/check_research.mjs, lines 196-236).
// The script first reproduces tc042Refresh's recorded values from its sourceCommit, so the method is shown to be the
// same, then prints the predecessor (main) and successor (this tree) values and every section whose digest changed.
// Run from the repository root: node records/runs/20261113-stable-refs/tc046_refresh.mjs PREDECESSOR_COMMIT
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
import {readFileSync} from 'node:fs';
import {renderDocument} from '../../../.github/scripts/check_research.mjs';

const hash = (text) => createHash('sha256').update(text).digest('hex');
const at = (rev) => execFileSync('git', ['show', `${rev}:theory/THEORY.md`], {encoding: 'utf8'});
const sections = (theory) => new Map([...theory.matchAll(/^## (.+)\n[\s\S]*?(?=^## |$(?![\s\S]))/gm)]
  .map((match) => [match[1], hash(match[0].trim())]));
const values = (theory) => {
  const {math} = renderDocument(theory);
  return {sha256: hash(theory), sections: sections(theory), math: {count: math.length, sha256: hash(JSON.stringify(math))}};
};
const edition = JSON.parse(readFileSync('.github/scripts/research_contract.current-edition.json', 'utf8'));
// The method check: the commit whose THEORY.md has the sha256 a block records as its successor (its sourceCommit names
// the commit the edit was made from, so the file is looked up by its hash among the commits that changed it), and that
// file's section digests and mathematics against the block's (its sections are keyed by frozen heading; the current
// heading is the rename tc020CarrierRefresh records).
const renamed = edition.tc020CarrierRefresh.headings;
for (const name of ['tc042Refresh', 'tc036Refresh']) {
  const block = edition[name];
  const commits = execFileSync('git', ['log', '--format=%h', '--', 'theory/THEORY.md'], {encoding: 'utf8'}).split('\n');
  const commit = commits.find((c) => c && hash(at(c)) === block.theorySha256.successor);
  const old = commit ? values(at(commit)) : null;
  const reproduced = Boolean(old)
    && Object.entries(block.sections).every(([h, d]) => old.sections.get(renamed[h] ?? h) === d)
    && old.math.count === block.theoryMath.successor.count && old.math.sha256 === block.theoryMath.successor.sha256;
  console.log(`method check: ${name}'s successor file found at ${commit}; its section digests and mathematics ` +
              `reproduced: ${reproduced}`);
}
const predecessor = values(at(process.argv[2] ?? 'main'));
const successor = values(readFileSync('theory/THEORY.md', 'utf8'));
console.log(JSON.stringify({
  theorySha256: {predecessor: predecessor.sha256, successor: successor.sha256},
  theoryMath: {predecessor: predecessor.math, successor: successor.math},
  predecessorSections: Object.fromEntries([...predecessor.sections].filter(([h, d]) => successor.sections.get(h) !== d)),
  sections: Object.fromEntries([...successor.sections].filter(([h, d]) => predecessor.sections.get(h) !== d)),
}, null, 2));
