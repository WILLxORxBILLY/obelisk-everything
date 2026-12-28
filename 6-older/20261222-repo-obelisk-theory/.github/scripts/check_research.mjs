// SPDX-License-Identifier: MIT
// Documentation tools only. No Obelisk runtime code is imported.
import MarkdownIt from 'markdown-it';
import katex from 'katex';
import {createHash} from 'node:crypto';
import {readFileSync} from 'node:fs';
import {posix, dirname, resolve} from 'node:path';
import {fileURLToPath} from 'node:url';
import {execFileSync} from 'node:child_process';
import GithubSlugger from 'github-slugger';

const modulePath = fileURLToPath(import.meta.url);

const unavailableLinksRef = {value: []};

export function unavailableLinks() {
  return unavailableLinksRef.value;
}

export function checkLinks(documents, files = Object.keys(documents), targets = new Map(), unavailable = []) {
  const errors = [];
  let linkUnavailable = [];
  const rendered = new Map();
  for (const [name, text] of Object.entries(documents)) {
    try {
      const result = renderDocument(text);
      rendered.set(name, result);
      if (new Set(result.anchors).size !== result.anchors.length)
        errors.push(`${name}: duplicate anchor`);
    } catch (error) { errors.push(`${name}: ${error.message}`); }
  }
  const known = new Set(files);
  for (const [name, result] of rendered) {
    for (const link of result.links) {
      if (/^(https?:|mailto:)/i.test(link)) continue;
      if (/^([a-z][a-z\d+.-]*:|\/)/i.test(link)) {
        errors.push(`${name}: unsupported link ${link}`);
        continue;
      }
      try {
        const [rawPath, fragment] = link.split('#');
        const decoded = decodeURIComponent(rawPath.split('?')[0]);
        // One root-relative key. A target that leaves this repository keeps its leading ../ and so
        // matches no listed file (tracker #41: the canonicle layout's ../obelisk/ alias is gone).
        const joined = decoded ? posix.join(posix.dirname(name), decoded) : name;
        let destination = posix.normalize(joined);
        if (!known.has(destination)) destination = targets.get(`${name}\0${decoded}`) ?? destination;
        const directory = destination.replace(/\/$/, '');
        const isDirectory = directory === '.' || files.some((file) => file.startsWith(directory + '/'));
        const anchorDocument = isDirectory ? posix.join(directory, 'README.md') : destination;
        // External targets require a listed file or a directory with listed children.
        if (posix.isAbsolute(decoded) || (!known.has(destination) && !isDirectory)) {
          // A target under a declared unavailable root (a gitignored evidence directory) is
          // correct locally and cannot resolve in a clean checkout. Report it as unavailable
          // evidence, not as a broken link; any other missing target stays an error.
          if (unavailable.some((prefix) => decoded.startsWith(prefix) || joined.startsWith(prefix)))
            linkUnavailable.push(`${name}: target unavailable in a clean checkout ${link}`);
          else
            errors.push(`${name}: missing or outside target ${link}`);
        }
        // Only selected documents have validated headings. A listed, unselected
        // target is existence-checked without importing its archival content.
        else if (fragment && (Object.hasOwn(documents, anchorDocument) || !known.has(anchorDocument))
            && !rendered.get(anchorDocument)?.anchors.includes(decodeURIComponent(fragment)))
          errors.push(`${name}: missing heading ${link}`);
      } catch (error) { errors.push(`${name}: invalid link ${link}: ${error.message}`); }
    }
  }
  unavailableLinksRef.value = linkUnavailable;
  return errors;
}


// This repository has no relocation table. The canonicle one (oversight/records/, read by
// research_link_targets.py from outside this repository) is not part of it, so no link is relocated
// and every link must resolve directly (tracker #41). checkLinks still honours an explicit map.
export function relocatedTargets(_documents) {
  return new Map();
}

// tracker #149: run-folder copies of text written for a theory file keep that file's relative links. Each is declared in
// program_scope.json 'linkBases' with the folder its links were written against. A link in a listed document that does
// not resolve from the document's own folder is mapped into the declared folder; checkLinks then requires the mapped
// target to be listed, exactly as for any other link. A listed file that is not a known file, or a declared folder
// that leaves this repository or has no listed children, is an error. tracker #214: entries no longer pin the file's
// sha256 (review finding 2 of #149 had them pinned, and every edit of a listed file meant a re-pin by hand); a listed file
// may change, and each of its links must still resolve, from its own folder or from the declared one. A 'sha256' left
// on an entry is not read. 'elided' is check_docs.py's concern (this parser does not read links in code spans).
export function declaredBaseTargets(documents, linkBases = [], files = Object.keys(documents)) {
  const targets = new Map();
  const errors = [];
  const known = new Set(files);
  const exists = (path) => {
    const directory = path.replace(/\/$/, '');
    return known.has(path) || directory === '.' || files.some((file) => file.startsWith(directory + '/'));
  };
  for (const {file, linksRelativeTo} of linkBases) {
    const folder = typeof linksRelativeTo === 'string' ? posix.normalize(linksRelativeTo).replace(/\/$/, '') : '';
    if (typeof file !== 'string' || !known.has(file)) {
      errors.push(`program_scope.json linkBases: listed file missing: ${file}`);
      continue;
    }
    if (!folder || posix.isAbsolute(folder) || folder.split('/')[0] === '..' || !exists(folder + '/')) {
      errors.push(`program_scope.json linkBases: ${file}: folder missing or outside this repository: ${linksRelativeTo}`);
      continue;
    }
    if (typeof documents[file] !== 'string') {
      errors.push(`program_scope.json linkBases: ${file}: not a checked document`);
      continue;
    }
    for (const link of renderDocument(documents[file]).links) {
      if (/^([a-z][a-z\d+.-]*:|\/)/i.test(link)) continue;
      const decoded = decodeURIComponent(link.split('#')[0].split('?')[0]);
      if (!decoded || exists(posix.normalize(posix.join(posix.dirname(file), decoded)))) continue;
      targets.set(`${file}\0${decoded}`, posix.normalize(posix.join(folder, decoded)));
    }
  }
  return {targets, errors};
}

const frozenContractBytes = readFileSync(new URL('./research_contract.json', import.meta.url));
const contract = JSON.parse(frozenContractBytes);
const currentContract = JSON.parse(readFileSync(
  new URL('./research_contract.current-edition.json', import.meta.url), 'utf8'));
const hash = (text) => createHash('sha256').update(text).digest('hex');

// tracker #228 (review-228 finding 6): the October checkpoint in theory/README.md, found by its heading line. The line
// must start a line and occur exactly once outside HTML comments and fenced code blocks; the pinned bytes are read from
// that occurrence. Returns {bytes} or {error}.
const CHECKPOINT_HEADING = '## Current planning state\n';
export function checkpointBytes(text) {
  const hidden = [];
  for (const match of text.matchAll(/<!--[\s\S]*?(?:-->|$(?![\s\S]))/g)) hidden.push([match.index, match.index + match[0].length]);
  for (const match of text.matchAll(/^(`{3,}|~{3,})[^\n]*\n[\s\S]*?(?:^\1[^\n]*$|$(?![\s\S]))/gm)) {
    hidden.push([match.index, match.index + match[0].length]);
  }
  const visible = [];
  for (let at = text.indexOf(CHECKPOINT_HEADING); at >= 0; at = text.indexOf(CHECKPOINT_HEADING, at + 1)) {
    if ((at === 0 || text[at - 1] === '\n') && !hidden.some(([a, b]) => at >= a && at < b)) visible.push(at);
  }
  if (visible.length !== 1) {
    return {error: `Historical checkpoint heading must occur exactly once outside comments and code (found ${visible.length})`};
  }
  const start = Buffer.byteLength(text.slice(0, visible[0]));
  return {bytes: Buffer.from(text).subarray(start, start + contract.checkpoint.bytes)};
}
const equal = (a, b) => JSON.stringify(a) === JSON.stringify(b);

function bibliographyPairs(references) {
  return [...references.matchAll(/<a id="source-(\d+)"><\/a>\s+### [^\n]+\s+<(https?:\/\/[^\s<>]+)>/g)]
    .map((match) => [Number(match[1]), match[2]]).sort((a, b) => a[0] - b[0]);
}

function bibliographyUrlHash(pairs) {
  return hash(pairs.map(([id, url]) => `${id}\t${url}\n`).join(''));
}

// tracker #214: the frozen part stays pinned (the frozen contract's bytes, its count, its URL hash and the frozen
// prefix of sources 1..N). The current edition is checked by its controls, not by a count and hash re-pinned by hand
// whenever a source is added: ids run 1, 2, 3, ... with none missing or repeated, the frozen prefix is unchanged, and
// the companion cites exactly the ids that are not retrieval-only.
function checkBibliographySuccessor(references, companion) {
  const errors = [];
  const predecessor = currentContract.predecessor;
  const current = currentContract.currentEdition;
  if (hash(frozenContractBytes) !== predecessor.sha256) errors.push('Frozen bibliography contract changed');
  if (predecessor.bibliographyCount !== contract.bibliographyCount
      || predecessor.bibliographyUrlsSha256 !== contract.bibliographyUrlsSha256
      || !equal(predecessor.retrievalOnly, contract.retrievalOnly))
    errors.push('Frozen bibliography contract successor mismatch');
  const pairs = bibliographyPairs(references);
  const ids = pairs.map(([id]) => id);
  const currentExpected = Array.from({length: ids.length}, (_, i) => i + 1);
  if (!equal(ids, currentExpected) || ids.length < predecessor.bibliographyCount)
    errors.push('Bibliography IDs missing, duplicated, or unknown');
  const frozenPairs = pairs.filter(([id]) => id <= predecessor.bibliographyCount);
  const frozenExpected = Array.from({length: predecessor.bibliographyCount}, (_, i) => i + 1);
  if (!equal(frozenPairs.map(([id]) => id), frozenExpected)
      || bibliographyUrlHash(frozenPairs) !== predecessor.bibliographyUrlsSha256)
    errors.push('Frozen bibliography source set changed');
  const cited = [...new Set([...companion.matchAll(/REFERENCES\.md#source-(\d+)/g)]
    .map((match) => Number(match[1])))].sort((a, b) => a - b);
  const expectedCited = currentExpected.filter((id) => !current.retrievalOnly.includes(id));
  if (!equal(cited, expectedCited))
    errors.push('Companion citation coverage changed');
  return errors;
}

// `edition` defaults to the committed current-edition contract; tests may pass an edited copy (tracker #41, recheck R1).
export function checkCoverage(documents, edition = currentContract) {
  const errors = [];
  for (const name of [...contract.readingFiles, 'theory/README.md']) {
    if (typeof documents[name] !== 'string') errors.push(`Missing reading document: ${name}`);
  }
  if (errors.length) return errors;
  const theory = documents['theory/THEORY.md'];
  const companion = documents['theory/CONNECTED-RESEARCH.md'];
  const references = documents['theory/REFERENCES.md'];
  // tracker #228: the checkpoint is kept byte for byte, but under a dated history heading rather than at byte 0, so it is
  // read from its own first line wherever that line starts; the same bytes and hash are still required. The heading line
  // must occur exactly once outside HTML comments and fenced code blocks (review-228 finding 6: a planted copy above, or
  // a copy hidden in a comment, must not satisfy the check), and the bytes are read from that one occurrence.
  const checkpoint = checkpointBytes(documents['theory/README.md']);
  if (checkpoint.error) errors.push(checkpoint.error);
  else if (hash(checkpoint.bytes) !== contract.checkpoint.sha256) errors.push('Historical checkpoint changed');
  const sections = new Map([...theory.matchAll(/^## (.+)\n[\s\S]*?(?=^## |$(?![\s\S]))/gm)]
    .map((match) => [match[1], match[0].trim()]));
  // Heading renames come from tc020CarrierRefresh (tracker #37), whose map may only rename. tracker #224: a later
  // refresh block marked bindsTheoryText may rename a frozen section again (tc046Refresh: TC-046 made section 8 "The
  // inside of the cone"); the maps are read in the contract's key order, each later one overriding an earlier one for
  // the same frozen heading, and the checks below hold for the resulting map. The required-concept replacements stay
  // tc020's.
  const refresh = edition.tc020CarrierRefresh;
  const renames = Object.assign({}, ...Object.values(edition)
    .filter((block) => block && typeof block === 'object' && block.bindsTheoryText === true && block.headings)
    .map((block) => block.headings));
  // tracker #214: THEORY.md is not pinned by section digest, whole-file sha256 or a hash of its mathematics any more;
  // each of those was re-pinned by hand, in a new refresh block, after every approved edit (history: the blocks marked
  // bindsTheoryText, kept in the contract and no longer read for digests). What is checked instead holds wherever the
  // text grows: every frozen section is still there (under its heading or its recorded rename), every sentence the
  // contract requires is present word for word (requiredTheoryPhrases), and the mathematics renders.
  // A heading map may only rename: each target is an existing heading, and no two frozen
  // sections resolve to the same current section (tracker #37 review finding 2).
  const frozenHeadings = Object.keys(contract.theorySections);
  for (const [heading, target] of Object.entries(renames)) {
    if (!Object.hasOwn(contract.theorySections, heading))
      errors.push(`Contract refresh: heading not in the frozen contract: ${heading}`);
    if (typeof target !== 'string' || !sections.has(target))
      errors.push(`Contract refresh: heading target missing: ${heading} -> ${target}`);
    // A renamed section's old heading must be gone, so a frozen section cannot be mapped onto
    // another existing (unpinned) section while its own text stays (tracker #37 recheck finding A).
    if (target !== heading && sections.has(heading))
      errors.push(`Contract refresh: renamed heading still present: ${heading}`);
  }
  const targets = frozenHeadings.map((heading) => renames[heading] ?? heading);
  for (const target of new Set(targets.filter((target, i) => targets.indexOf(target) !== i)))
    errors.push(`Contract refresh: heading target used twice: ${target}`);
  for (const heading of frozenHeadings) {
    const currentHeading = renames[heading] ?? heading;
    if (!sections.has(currentHeading)) errors.push(`Theory section missing: ${heading}`);
  }
  for (const {text, path} of edition.requiredTheoryPhrases?.phrases ?? []) {
    if (typeof text !== 'string' || !text) errors.push('Contract: requiredTheoryPhrases holds an empty phrase');
    else if (path === undefined || path === 'theory/THEORY.md') {
      if (!theory.includes(text)) errors.push(`Theory phrase missing: ${text}`);
    } else {
      // tracker #224: a required sentence that a change record moved word for word out of THEORY.md into a history
      // file (TC-046) is required there, under the path its entry names; it is read from the documents given, or from
      // the tracked file.
      let body = documents[path];
      if (typeof body !== 'string') {
        try { body = readFileSync(new URL(`../../${path}`, import.meta.url), 'utf8'); } catch { body = undefined; }
      }
      if (typeof path !== 'string' || !/^theory\/history\/[^/]+\.md$/.test(path))
        errors.push(`Contract: requiredTheoryPhrases names a path outside theory/history/: ${path}`);
      else if (typeof body !== 'string') errors.push(`Required phrase file missing: ${path}`);
      else if (!body.includes(text)) errors.push(`Required phrase missing from ${path}: ${text}`);
    }
  }
  try {
    renderDocument(theory);
  } catch (error) { errors.push(`Theory math: ${error.message}`); }
  const headings = [...companion.matchAll(/^#{2,3} (.+)$/gm)].map((match) => match[1]);
  if (!equal(headings, contract.companionHeadings)) errors.push('Companion heading coverage changed');
  // A replacement phrase must be non-empty and occur exactly once (tracker #37 review finding 2).
  for (const [frozenConcept, replacement] of Object.entries(refresh?.requiredConcepts?.replacements ?? {})) {
    if (!contract.requiredConcepts.includes(frozenConcept))
      errors.push(`Contract refresh: replacement for a phrase not in the frozen contract: ${frozenConcept}`);
    if (typeof replacement !== 'string' || replacement.length === 0)
      errors.push(`Contract refresh: empty replacement for: ${frozenConcept}`);
    else {
      const count = companion.split(replacement).length - 1;
      if (count !== 1)
        errors.push(`Contract refresh: replacement must occur exactly once (found ${count}): ${replacement}`);
    }
  }
  for (const frozenConcept of contract.requiredConcepts) {
    const concept = refresh?.requiredConcepts?.replacements?.[frozenConcept] ?? frozenConcept;
    if (!companion.includes(concept)) errors.push(`Missing scoped content: ${concept}`);
  }
  errors.push(...checkBibliographySuccessor(references, companion));
  for (const name of contract.readingFiles) {
    errors.push(...checkPrivacy(documents[name]).map((error) => `${name}: ${error}`));
  }
  return errors;
}


const PRIVATE_MARKERS = [
  /(?:\/Users\/|\/home\/|[A-Z]:\\Users\\|file:\/\/)/i,
  /20\d{6}_\d{6}_[a-f\d]{6}/,
  /\bmessage\s+\d{6}\b/i,
  /\b(?:D\d{6}|S\d{2}|G32|G33|PW\d+)\b/,
  /obelisk-reconciliation-|FULL-DIALOGUE|ALL-EVENTS|WILL-REMARKS|CUTOFF\.json/,
  /explicitly accepted|explicitly included at closeout|retained under the closeout requirement/,
];

export function checkPrivacy(text) {
  return PRIVATE_MARKERS.filter((pattern) => pattern.test(text))
    .map((pattern) => `Private source/process marker: ${pattern}`);
}

export function renderDocument(text) {
  const md = new MarkdownIt({html: true});
  // Parse rejected schemes too, then reject them explicitly before rendering.
  md.validateLink = () => true;
  const math = [];
  md.inline.ruler.before('escape', 'math_inline', (state, silent) => {
    if (state.src[state.pos] !== '$') return false;
    const end = state.src.indexOf('$', state.pos + 1);
    if (end < 0) {
      // A bare numeric price followed only by prose/punctuation is not a math opener.
      // Delimited numeric math still takes the strict path below; operators fail closed.
      const rest = state.src.slice(state.pos);
      // A bare numeric price is not a math opener when no math operator follows it.
      // A hyphen is allowed immediately after the number because $8-25 is a price range.
      // Anything containing +, ^, {, }, \ or = after the number is treated as an
      // expression and still fails closed.
      const price = /^\$\d+(?:,\d{3})*(?:\.\d+)?(?:(?=-)|(?=$|[\s),.;:!?]))/.exec(rest);
      if (price && ![...rest.slice(price[0].length)].some((c) => "+^{}\\=".includes(c)))
        return false;
      throw new Error('Unclosed inline math');
    }
    if (!silent) {
      const token = state.push('math_inline', 'math', 0);
      token.content = state.src.slice(state.pos + 1, end);
    }
    state.pos = end + 1;
    return true;
  });
  md.block.ruler.before('fence', 'math_block', (state, start, end, silent) => {
    const line = (n) => state.src.slice(state.bMarks[n], state.eMarks[n]).trim();
    if (line(start) !== '$$') return false;
    let close = start + 1;
    while (close < end && line(close) !== '$$') close++;
    if (close === end) throw new Error('Unclosed display math');
    if (silent) return true;
    const token = state.push('math_block', 'math', 0);
    token.content = state.getLines(start + 1, close, 0, false);
    state.line = close + 1;
    return true;
  });
  for (const type of ['math_inline', 'math_block']) {
    md.renderer.rules[type] = (tokens, i) => {
      math.push(tokens[i].content);
      return katex.renderToString(tokens[i].content, {
        displayMode: type === 'math_block', strict: 'error',
        throwOnError: true, trust: false,
      });
    };
  }
  const tokens = md.parse(text, {});
  const slugger = new GithubSlugger();
  const anchors = [];
  const links = [];
  for (let i = 0; i < tokens.length; i++) {
    if (tokens[i].type === 'heading_open') {
      const id = slugger.slug(tokens[i + 1].content);
      anchors.push(id);
      tokens[i].attrSet('id', id);
    }
  }
  function inspect(token) {
    for (const attribute of ['href', 'src']) {
      const link = token.attrGet(attribute);
      if (!link) continue;
      if (/^[a-z][a-z\d+.-]*:/i.test(link) && !/^(https?:|mailto:)/i.test(link))
        throw new Error(`Unsupported link scheme: ${link}`);
      links.push(link);
    }
    if (token.type.startsWith('html')) {
      for (const match of token.content.matchAll(/\bid=["']([^"']+)["']/g)) anchors.push(match[1]);
    }
    for (const child of token.children || []) inspect(child);
  }
  tokens.forEach(inspect);
  return {html: md.renderer.render(tokens, md.options, {}), math, tokens, anchors, links};
}

if (process.argv[1] && resolve(process.argv[1]) === modulePath) {
  try {
    if (process.argv.length !== 2) throw new Error('This checker takes no arguments');
    const root = resolve(dirname(modulePath), '../..');
    // tracker #224 (2026-11-14): the tracked-file list passed Node's default 1 MiB output limit on this day
    // (14,942 files), and the check stopped with "spawnSync git ENOBUFS"; every git listing gets the same limit.
    const gitOptions = {cwd: root, encoding: 'utf8', maxBuffer: 64 * 1024 * 1024};
    const tracked = execFileSync('git', ['ls-files', '-z'], gitOptions)
      .split('\0').filter(Boolean);
    const scope = JSON.parse(readFileSync(new URL('./program_scope.json', import.meta.url), 'utf8'));
    // The checks are scoped to this repository (tracker #41): a scope path that leaves it is an error.
    for (const prefix of [...scope.external, ...scope.excluded, ...scope.included])
      if (posix.isAbsolute(prefix) || posix.normalize(prefix).split('/')[0] === '..')
        throw new Error(`program_scope.json path outside this repository: ${prefix}`);
    const external = scope.external.flatMap((prefix) =>
      execFileSync('git', ['ls-files', '-z', '--', prefix], gitOptions)
        .split('\0').filter(Boolean).map((name) => posix.normalize(name)));
    const files = [...new Set([...tracked, ...contract.readingFiles, ...external])];
    // Sealed records and other non-program files are link targets, not checked documents.
    const inProgram = (name) => scope.included.some((prefix) => name.startsWith(prefix))
      || !scope.excluded.some((prefix) => name === prefix || name.startsWith(prefix));
    const documents = Object.fromEntries(files.filter((name) => name.endsWith('.md') && inProgram(name))
      .map((name) => [name, readFileSync(resolve(root, name), 'utf8')]));
    // Repository link targets are broader than the selected program documents.
    // Listing paths must not render or lint unselected archival Markdown.
    const repository = execFileSync('git', ['rev-parse', '--show-toplevel'], {cwd: root, encoding: 'utf8'}).trim();
    const listRepositoryFiles = (args) => execFileSync('git', args,
      {cwd: repository, encoding: 'utf8', maxBuffer: 64 * 1024 * 1024})
      .split('\0').filter(Boolean).map((name) => posix.relative(root, resolve(repository, name)));
    // tracker #214: link targets are what git tracks (staged files count). An untracked file on disk used to be a
    // valid target, so a link to a draft passed here and broke in every clone; now it fails until the draft is added.
    const repositoryFiles = [...new Set(listRepositoryFiles(['ls-files', '-z']))];
    const knownFiles = [...new Set([...files, ...repositoryFiles])];
    const declared = declaredBaseTargets(documents, scope.linkBases ?? [], knownFiles);
    const targets = new Map([...relocatedTargets(documents), ...declared.targets]);
    const linkReport = checkLinks(documents, knownFiles, targets, scope.linkUnavailable ?? []);
    const errors = [...checkCoverage(documents), ...declared.errors, ...linkReport];
    const unavailable = unavailableLinks();
    const math = Object.fromEntries(contract.readingFiles.map((name) =>
      [name, renderDocument(documents[name]).math.length]));
    // tracker #214: the counts below are reported, not pinned. The checked set is its definition (every tracked
    // Markdown file in program scope); a count re-pinned by hand after each added record protected nothing.
    const runRecord = /^records\/runs\/[^/]+\//;
    const checked = Object.keys(documents).sort();
    const bibliography = bibliographyPairs(documents['theory/REFERENCES.md'] ?? '');
    console.log(JSON.stringify({status: errors.length ? 'FAIL' : 'PASS', errors,
      unavailableLinks: unavailable,
      documents: checked.length,
      runRecordDocuments: checked.filter((name) => runRecord.test(name)).length, math,
      bibliographySources: bibliography.length,
      frozenBibliographySources: contract.bibliographyCount,
      companionHeadings: contract.companionHeadings.length,
      requiredConcepts: contract.requiredConcepts.length,
      requiredTheoryPhrases: (currentContract.requiredTheoryPhrases?.phrases ?? []).length}, null, 2));
    process.exitCode = errors.length ? 1 : 0;
  } catch (error) {
    console.error(JSON.stringify({status: 'FAIL', errors: [error.message]}));
    process.exitCode = 1;
  }
}
