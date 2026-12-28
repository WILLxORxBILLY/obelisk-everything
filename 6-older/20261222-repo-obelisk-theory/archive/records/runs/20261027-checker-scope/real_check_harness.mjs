// tracker #41: runs the committed check_research.mjs functions with the REAL markdown-it 15.0.2, katex 0.19.0 and
// github-slugger 2.0.0 (resolved by resolve_external_modules.mjs), over the document set the CLI's main block builds.
// It copies the CLI main block, with two recorded deviations so that every check still gets a real result when the
// CLI itself aborts: (1) an `external` scope prefix that git rejects is skipped and its git error recorded;
// (2) if relocatedTargets() throws, the error is recorded and an empty relocation map is used (stricter: a link must
// then resolve directly). Nothing else differs. It also reports, per document, any rendering error, grouped by top
// folder, and the count of selected documents under records/runs/.
// Usage: node real_check_harness.mjs <repo root> [<program_scope.json path>]
import {readFileSync} from 'node:fs';
import {resolve, posix} from 'node:path';
import {pathToFileURL} from 'node:url';
import {execFileSync, spawnSync} from 'node:child_process';

const [root, scopePath] = process.argv.slice(2);
const scripts = resolve(root, '.github/scripts');
const api = await import(pathToFileURL(resolve(scripts, 'check_research.mjs')).href);
const contract = JSON.parse(readFileSync(resolve(scripts, 'research_contract.json'), 'utf8'));
const scope = JSON.parse(readFileSync(scopePath ?? resolve(scripts, 'program_scope.json'), 'utf8'));
const deviations = [];
const git = (args, cwd = root) => execFileSync('git', args, {cwd, encoding: 'utf8', maxBuffer: 64 * 1024 * 1024});
const tracked = git(['ls-files', '-z']).split('\0').filter(Boolean);
const external = [];
for (const prefix of scope.external) {
  const r = spawnSync('git', ['ls-files', '-z', '--', prefix], {cwd: root, encoding: 'utf8'});
  if (r.status !== 0) { deviations.push({skippedExternal: prefix, gitExit: r.status, stderr: r.stderr.trim()}); continue; }
  external.push(...r.stdout.split('\0').filter(Boolean).map((n) => posix.normalize(n)));
}
const files = [...new Set([...tracked, ...contract.readingFiles, ...external])];
const inProgram = (name) => scope.included.some((p) => name.startsWith(p))
  || !scope.excluded.some((p) => name === p || name.startsWith(p));
const documents = Object.fromEntries(files.filter((n) => n.endsWith('.md') && inProgram(n))
  .map((n) => [n, readFileSync(resolve(root, n), 'utf8')]));
const repository = git(['rev-parse', '--show-toplevel']).trim();
const list = (args) => git(args, repository).split('\0').filter(Boolean)
  .map((n) => posix.relative(root, resolve(repository, n)));
const knownFiles = [...new Set([...files, ...list(['ls-files', '-z']),
  ...list(['ls-files', '--others', '--exclude-standard', '-z'])])];
let targets;
try { targets = api.relocatedTargets(documents); }
catch (error) {
  deviations.push({relocatedTargets: 'threw; empty map used', error: String(error.message).split('\n').slice(0, 1).join(' '),
    stderrTail: String(error.stderr ?? '').trim().split('\n').slice(-1)[0]});
  targets = new Map();
}
const coverage = api.checkCoverage(documents);
const links = api.checkLinks(documents, knownFiles, targets);
const errors = [...coverage, ...links];
const math = Object.fromEntries(contract.readingFiles.map((n) => [n, api.renderDocument(documents[n]).math.length]));
let mathSpans = 0; const renderFailures = {};
for (const [name, text] of Object.entries(documents)) {
  try { mathSpans += api.renderDocument(text).math.length; }
  catch (error) { (renderFailures[name.split('/').slice(0, name.startsWith('records/runs/') ? 3 : 1).join('/')] ??= []).push(`${name}: ${error.message.split('\n')[0]}`); }
}
const byTop = {};
for (const n of Object.keys(documents)) { const k = n.startsWith('records/runs/') ? 'records/runs' : n.split('/')[0]; byTop[k] = (byTop[k] ?? 0) + 1; }
const linkErrorsByTop = {};
for (const e of links) { const n = e.split(':')[0]; const k = n.startsWith('records/runs/') ? 'records/runs' : n.split('/')[0]; linkErrorsByTop[k] = (linkErrorsByTop[k] ?? 0) + 1; }
console.log(JSON.stringify({status: errors.length ? 'FAIL' : 'PASS', deviations,
  documents: Object.keys(documents).length, documentsByTop: byTop, math, mathSpansAllDocuments: mathSpans,
  coverageErrors: coverage, linkErrorCount: links.length, linkErrorsByTop, renderFailures, linkErrors: links}, null, 2));
