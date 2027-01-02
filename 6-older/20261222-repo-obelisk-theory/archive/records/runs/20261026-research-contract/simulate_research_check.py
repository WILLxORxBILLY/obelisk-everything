# tracker #37: Python re-implementation of checkCoverage (with checkBibliographySuccessor and checkPrivacy) from
# .github/scripts/check_research.mjs, extended from records/runs/20261026-nlab-references/simulate_bibliography_check.py
# (tracker #35) to cover the theory-math token list ("Original theory mathematics changed").
#
# This is NOT the node script. node_modules (markdown-it 15.0.2, katex 0.19.0, github-slugger 2.0.0) are not installed
# in this checkout, so check_research.mjs cannot run. What is replicated and what is not:
#   - section hashes, companion headings, required phrases, bibliography successor fields, privacy markers: replicated
#     from the script's own regexes (JS regex semantics: \d, \b, \w ASCII; \s the JS whitespace set);
#   - the theory-math token list: renderDocument() collects every math_inline / math_block token content in render
#     order. Here a small block/inline scanner reproduces markdown-it's tokenization for the constructs that decide
#     where math tokens are (fenced/indented code, ATX/setext headings, paragraphs, list items, $$ blocks, code spans,
#     backslash escapes, inline HTML and autolinks, the unpaired-price rule). Constructs it does not model (tables,
#     blockquotes, HTML blocks, reference definitions, $ in link destinations, multi-line math inside list items)
#     abort the run if they carry a '$', instead of being guessed. Validation: on 21b654b^ it must reproduce the frozen
#     contract's theoryMath count AND sha256 (the sha256 covers every token's exact text and order);
#   - NOT replicated: KaTeX rendering (strict, throwOnError), checkLinks, heading anchors (github-slugger),
#     relocatedTargets. Those parts of the real checker are not covered by this simulation.
#
# Three semantics, matching three states of check_research.mjs:
#   --semantics as-is       : the checker before tracker #37 (its state at ee243e4~1). It reads only
#                             proofStatusCorrection.sections and theoryClarification.sections from the current-edition
#                             file for section digests, and takes theoryMath and requiredConcepts from the frozen
#                             research_contract.json only.
#   --semantics refresh-v1  : the checker with proposed-check_research.patch only (committed in ee243e4): the
#                             tc020CarrierRefresh block's sections take precedence over the older blocks (looked up under
#                             its headings map, frozen heading -> current heading, for sections renamed by 21b654b), its
#                             theoryMath.successor replaces the frozen theoryMath, and its requiredConcepts.replacements
#                             (frozen phrase -> current phrase, the head's choice) are used.
#   --semantics refresh-v2  : refresh-v1 plus the first hardening (review finding 2; the checker at e83add1): each
#                             headings target must be an existing heading, no two frozen sections may resolve to the same
#                             current heading, headings keys must be frozen headings; each replacement must be a non-empty
#                             string occurring exactly once in the companion, for a phrase in the frozen list.
#   --semantics refresh     : refresh-v2 plus the recheck's guard A, the checker now on this branch (ee243e4 +
#                             hardening-check_research.patch): a renamed frozen heading must no longer occur in THEORY.md.
#
# Usage: python3 -I simulate_research_check.py <repo root> [--rev REV] [--contract-file PATH]
#        [--semantics as-is|refresh-v1|refresh-v2|refresh] [--delete-from-companion TEXT]
#        [--theory-old TEXT --theory-new TEXT] [--emit-refresh-values]
# --delete-from-companion TEXT removes the first occurrence of TEXT from CONNECTED-RESEARCH.md before checking
#   (used by the empty-replacement negative control).
# --theory-old/--theory-new replace the first occurrence of one text by another in THEORY.md before checking
#   (used by the unpinned-alias negative control, to rewrite section 9's prose).
# --rev REV reads the theory files and both contract files from that git revision (default: working tree).
# --contract-file PATH reads research_contract.current-edition.json from PATH instead (e.g. the edited working copy).
# --emit-refresh-values prints the recomputed section digests, math count/sha256 and phrase presence for the tree read.
import hashlib, json, re, subprocess, sys

root = sys.argv[1]; args = sys.argv[2:]
def opt(name, default=None):
    return args[args.index(name) + 1] if name in args else default
rev = opt('--rev'); contract_file = opt('--contract-file'); semantics = opt('--semantics', 'as-is')
emit = '--emit-refresh-values' in args
assert semantics in ('as-is', 'refresh-v1', 'refresh-v2', 'refresh'), semantics
theory_old, theory_new = opt('--theory-old'), opt('--theory-new')
delete_from_companion = opt('--delete-from-companion')
BLOCK = 'tc020CarrierRefresh'

def read(path):
    if rev: return subprocess.run(['git', '-C', root, 'show', f'{rev}:{path}'], capture_output=True, check=True).stdout
    return open(f'{root}/{path}', 'rb').read()

h = lambda b: hashlib.sha256(b if isinstance(b, bytes) else b.encode('utf-8')).hexdigest()

# ---- JS regex/string helpers -------------------------------------------------------------------------------------
JS_WS = '\t\n\v\f\r \u00a0\u1680\u2000\u2001\u2002\u2003\u2004\u2005\u2006\u2007\u2008\u2009\u200a\u2028\u2029\u202f\u205f\u3000\ufeff'
JS_S = '[' + re.escape(JS_WS) + ']'
def jsre(pattern, flags=0):
    """Compile a JS regex source with JS character-class semantics (ASCII \\d \\w \\b, JS whitespace \\s)."""
    out, i = [], 0
    while i < len(pattern):
        if pattern[i] == '\\' and i + 1 < len(pattern):
            nxt = pattern[i + 1]
            if nxt == 's': out.append(JS_S if not _in_class(pattern, i) else re.escape(JS_WS)); i += 2; continue
            out.append(pattern[i:i + 2]); i += 2; continue
        out.append(pattern[i]); i += 1
    return re.compile(''.join(out), flags | re.ASCII)
def _in_class(p, idx):
    depth, i = False, 0
    while i < idx:
        if p[i] == '\\': i += 2; continue
        if p[i] == '[' and not depth: depth = True
        elif p[i] == ']' and depth: depth = False
        i += 1
    return depth
def js_trim(s): return s.strip(JS_WS)
def js_stringify_list(items):
    def enc(s):
        o = ['"']
        for ch in s:
            c = ord(ch)
            if ch == '"': o.append('\\"')
            elif ch == '\\': o.append('\\\\')
            elif ch == '\b': o.append('\\b')
            elif ch == '\f': o.append('\\f')
            elif ch == '\n': o.append('\\n')
            elif ch == '\r': o.append('\\r')
            elif ch == '\t': o.append('\\t')
            elif c < 0x20 or 0xD800 <= c <= 0xDFFF: o.append('\\u%04x' % c)
            else: o.append(ch)
        o.append('"'); return ''.join(o)
    return '[' + ','.join(enc(s) for s in items) + ']'

class Unsupported(Exception): pass
class RenderError(Exception): pass

# ---- inline math scan (markdown-it inline ruler order: text, linkify(off), newline, math_inline, escape, backticks,
#      strikethrough, emphasis, link, image, autolink, html_inline, entity) ---------------------------------------
ESCAPABLE = set('\\!"#$%&\'()*+,./:;<=>?@[]^_`{|}~-')
ATTR = r'(?:\s+[a-zA-Z_:][a-zA-Z0-9:._-]*(?:\s*=\s*(?:[^"\'=<>`\x00-\x20]+|\'[^\']*\'|"[^"]*"))?)'
HTML_TAG = jsre(r'^(?:<[A-Za-z][A-Za-z0-9\-]*' + ATTR + r'*\s*\/?>|<\/[A-Za-z][A-Za-z0-9\-]*\s*>|<!---?>|<!--(?:[^-]|-[^-]|--[^>])*-->'
                r'|<[?][\s\S]*?[?]>|<![A-Za-z][^>]*>|<!\[CDATA\[[\s\S]*?\]\]>)')
AUTOLINK = re.compile(r'^<([a-zA-Z][a-zA-Z0-9+.\-]{1,31}):([^<>\x00-\x20]*)>|^<([a-zA-Z0-9.!#$%&\'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*)>')
PRICE = jsre(r'^\$\d+(?:,\d{3})*(?:\.\d+)?(?=\Z|[\s),.;:!?])')   # JS '$' (no m flag) = end of input
PRICE_REST = jsre(r'^(?:[\s),.;:!?]|[A-Za-z]{2,}\b)*\Z')

def inline_math(src, multiline_ok=True):
    out, pos, n = [], 0, len(src)
    if re.search(r'\]\([^)]*\$', src): raise Unsupported('$ inside a link destination')
    while pos < n:
        ch = src[pos]
        if ch == '$':
            end = src.find('$', pos + 1)
            if end < 0:
                rest = src[pos:]
                m = PRICE.match(rest)
                if m and PRICE_REST.match(rest[len(m.group(0)):]): pos += 1; continue
                raise RenderError('Unclosed inline math')
            content = src[pos + 1:end]
            if '\n' in content and not multiline_ok: raise Unsupported('multi-line inline math inside a list item')
            out.append(content); pos = end + 1; continue
        if ch == '\\':
            if pos + 1 < n and src[pos + 1] in ESCAPABLE: pos += 2
            else: pos += 1
            continue
        if ch == '`':
            run = pos
            while run < n and src[run] == '`': run += 1
            length = run - pos; search = run; closed = False
            while True:
                j = src.find('`', search)
                if j < 0: break
                k = j
                while k < n and src[k] == '`': k += 1
                if k - j == length: pos = k; closed = True; break
                search = k
            if not closed: pos = run
            continue
        if ch == '<':
            m = AUTOLINK.match(src[pos:]) or HTML_TAG.match(src[pos:])
            if m: pos += len(m.group(0)); continue
        pos += 1
    return out

# ---- block scan --------------------------------------------------------------------------------------------------
FENCE = re.compile(r'^ {0,3}(`{3,}|~{3,})(.*)$')
ATX = re.compile(r'^ {0,3}(#{1,6})(?:[ \t]+(.*?))?[ \t]*$')
HR = re.compile(r'^ {0,3}(?:(?:\*[ \t]*){3,}|(?:-[ \t]*){3,}|(?:_[ \t]*){3,})$')
SETEXT = re.compile(r'^ {0,3}(?:=+|-+)[ \t]*$')
BULLET = re.compile(r'^( {0,3})([-+*])([ \t]+|$)(.*)$')
ORDERED = re.compile(r'^( {0,3})(\d{1,9})([.)])([ \t]+|$)(.*)$')

def render_math(text):
    """Return the math token contents renderDocument(text) would collect, in render order."""
    text = text.replace('\r\n', '\n').replace('\r', '\n').replace('\x00', '\ufffd')
    lines = text.split('\n')
    math, i, n = [], 0, len(lines)
    para, para_multi_ok, item_indent = None, True, None   # current paragraph lines; list-item content indent
    def flush():
        nonlocal para
        if para is not None:
            src = '\n'.join(para)
            math.extend(inline_math(js_trim(src), para_multi_ok))
        para = None
    def guard(line, what):
        if '$' in line: raise Unsupported(f'{what} carrying $: {line[:60]!r}')
    while i < n:
        line = lines[i]; stripped = line.strip(' \t')
        if stripped == '':
            flush(); i += 1; continue
        indent = len(line) - len(line.lstrip(' '))
        f = FENCE.match(line)
        if f and not (f.group(1)[0] == '`' and '`' in f.group(2)):
            flush(); marker = f.group(1); i += 1
            while i < n:
                c = re.match(r'^ {0,3}(' + re.escape(marker[0]) + '{' + str(len(marker)) + r',})[ \t]*$', lines[i])
                i += 1
                if c: break
            item_indent = None; continue
        if para is None and indent >= 4 and item_indent is None:
            guard(line, 'indented code'); i += 1; continue
        if para is None and stripped == '$$' and indent < 4:
            close = i + 1
            while close < n and lines[close].strip(' \t') != '$$': close += 1
            if close >= n: raise RenderError('Unclosed display math')
            if item_indent is not None and any(lines[k].startswith(' ') for k in range(i + 1, close)):
                raise Unsupported('display math inside a list item')
            math.append('\n'.join(lines[i + 1:close])); i = close + 1; continue
        if para is not None and SETEXT.match(line):
            flush(); i += 1; continue
        if HR.match(line):
            flush(); item_indent = None; i += 1; continue
        a = ATX.match(line)
        if a:
            flush(); item_indent = None
            content = re.sub(r'[ \t]+#+[ \t]*$', '', a.group(2) or '')
            if re.fullmatch(r'#+', content or ''): content = ''
            math.extend(inline_math(js_trim(content))); i += 1; continue
        if re.match(r'^ {0,3}>', line): guard(line, 'blockquote')
        if re.match(r'^ {0,3}<', line): guard(line, 'HTML block or inline HTML line start')
        if re.match(r'^ {0,3}\|', line) or (para is not None and re.match(r'^ {0,3}\|?[ \t]*:?-+:?[ \t]*(\|[ \t]*:?-+:?[ \t]*)+\|?[ \t]*$', line)):
            guard(line, 'table row'); guard('\n'.join(para or []), 'table header')
        if re.match(r'^ {0,3}\[[^\]]+\]:', line): guard(line, 'reference definition')
        b = BULLET.match(line); o = ORDERED.match(line)
        if b or o:
            content = (b.group(4) if b else o.group(5))
            can_interrupt = content.strip() != '' and (b is not None or o.group(2) == '1')
            if para is None or can_interrupt:
                flush()
                marker_w = len(b.group(1)) + 1 if b else len(o.group(1)) + len(o.group(2)) + 1
                pad = len(b.group(3)) if b else len(o.group(4))
                item_indent = marker_w + (pad if 1 <= pad <= 4 else 1)
                para = [content]; para_multi_ok = False; i += 1; continue
        if para is None:
            para = [line if item_indent is None else line[min(indent, item_indent):]]
            para_multi_ok = item_indent is None
            if item_indent is not None and indent < item_indent and indent < 4:
                item_indent = None; para = [line]; para_multi_ok = True   # left the list
        else:
            para.append(line if item_indent is None else line[min(indent, item_indent):])
        i += 1
    flush()
    return math

# ---- inputs ------------------------------------------------------------------------------------------------------
frozen_bytes = read('.github/scripts/research_contract.json')
contract = json.loads(frozen_bytes)
current_bytes = open(contract_file, 'rb').read() if contract_file else read('.github/scripts/research_contract.current-edition.json')
current = json.loads(current_bytes)
pre, ce = current['predecessor'], current['currentEdition']
docs = {n: read(n).decode('utf-8') for n in contract['readingFiles'] + ['theory/README.md']}
refs, comp, theory = docs['theory/REFERENCES.md'], docs['theory/CONNECTED-RESEARCH.md'], docs['theory/THEORY.md']
if delete_from_companion is not None:
    assert delete_from_companion in comp, 'text to delete not found in the companion'
    comp = comp.replace(delete_from_companion, '', 1); docs['theory/CONNECTED-RESEARCH.md'] = comp
if theory_old is not None:
    assert theory_old in theory, 'theory text to replace not found'
    theory = theory.replace(theory_old, theory_new, 1); docs['theory/THEORY.md'] = theory
refresh = current.get(BLOCK, {}) if semantics in ('refresh-v1', 'refresh-v2', 'refresh') else {}
hardened = semantics in ('refresh-v2', 'refresh')
guard_a = semantics == 'refresh'
errors, notes = [], []

# ---- checkCoverage -----------------------------------------------------------------------------------------------
cp = read('theory/README.md')[:contract['checkpoint']['bytes']]
if h(cp) != contract['checkpoint']['sha256']: errors.append('Historical checkpoint changed')
SECTION = jsre(r'^## (.+)\n[\s\S]*?(?=^## |\Z)', re.M)
sections = {m.group(1): js_trim(m.group(0)) for m in SECTION.finditer(theory)}
if hardened:
    for head, target in refresh.get('headings', {}).items():
        if head not in contract['theorySections']: errors.append(f'Contract refresh: heading not in the frozen contract: {head}')
        if not isinstance(target, str) or target not in sections:
            errors.append(f'Contract refresh: heading target missing: {head} -> {target}')
        if guard_a and target != head and head in sections:
            errors.append(f'Contract refresh: renamed heading still present: {head}')
    targets = [refresh.get('headings', {}).get(hd, hd) for hd in contract['theorySections']]
    seen = []
    for t in targets:
        if targets.count(t) > 1 and t not in seen: seen.append(t); errors.append(f'Contract refresh: heading target used twice: {t}')
for head, dig in contract['theorySections'].items():
    sel = (refresh.get('sections', {}).get(head)
           or current.get('proofStatusCorrection', {}).get('sections', {}).get(head)
           or current.get('theoryClarification', {}).get('sections', {}).get(head) or dig)
    cur = refresh.get('headings', {}).get(head, head)   # refresh semantics only: frozen heading -> current heading
    if cur not in sections or h(sections[cur]) != sel: errors.append(f'Theory section changed: {head}')
math_contract = refresh.get('theoryMath', {}).get('successor') or contract['theoryMath']
math_status = None
try:
    math = render_math(theory)
    math_status = {'count': len(math), 'sha256': h(js_stringify_list(math)),
                   'contractCount': math_contract['count'], 'contractSha256': math_contract['sha256']}
    if len(math) != math_contract['count'] or math_status['sha256'] != math_contract['sha256']:
        errors.append('Original theory mathematics changed')
    notes.append('Original theory mathematics: token list simulated (count and sha256); KaTeX strict rendering NOT simulated')
except RenderError as e:
    errors.append(f'Theory math: {e}')
except Unsupported as e:
    notes.append(f'Original theory mathematics: NOT simulated, unsupported construct ({e})')
heads = jsre(r'^#{2,3} (.+)$', re.M).findall(comp)
if heads != contract['companionHeadings']: errors.append('Companion heading coverage changed')
replacements = refresh.get('requiredConcepts', {}).get('replacements', {})
if hardened:
    for frozen_c, repl in replacements.items():
        if frozen_c not in contract['requiredConcepts']:
            errors.append(f'Contract refresh: replacement for a phrase not in the frozen contract: {frozen_c}')
        if not isinstance(repl, str) or repl == '':
            errors.append(f'Contract refresh: empty replacement for: {frozen_c}')
        elif comp.count(repl) != 1:
            errors.append(f'Contract refresh: replacement must occur exactly once (found {comp.count(repl)}): {repl}')
for c in contract['requiredConcepts']:
    c2 = replacements.get(c, c)
    if c2 not in comp: errors.append(f'Missing scoped content: {c2}')

# ---- checkBibliographySuccessor ----------------------------------------------------------------------------------
BIB = jsre(r'<a id="source-(\d+)"><\/a>\s+### [^\n]+\s+<(https?:\/\/[^\s<>]+)>')
pairs = sorted((int(a), b) for a, b in BIB.findall(refs))
uh = lambda ps: h(''.join(f'{i}\t{u}\n' for i, u in ps))
if h(frozen_bytes) != pre['sha256']: errors.append('Frozen bibliography contract changed')
if (pre['bibliographyCount'] != contract['bibliographyCount'] or pre['bibliographyUrlsSha256'] != contract['bibliographyUrlsSha256']
        or pre['retrievalOnly'] != contract['retrievalOnly']): errors.append('Frozen bibliography contract successor mismatch')
if h(refs) != ce['referencesSha256']: errors.append('Current bibliography source changed')
ids = [i for i, _ in pairs]; expected = list(range(1, ce['bibliographyCount'] + 1))
if ids != expected: errors.append('Bibliography IDs missing, duplicated, or unknown')
if uh(pairs) != ce['bibliographyUrlsSha256']: errors.append('Current bibliography URLs changed')
fp = [p for p in pairs if p[0] <= pre['bibliographyCount']]
if [i for i, _ in fp] != list(range(1, pre['bibliographyCount'] + 1)) or uh(fp) != pre['bibliographyUrlsSha256']:
    errors.append('Frozen bibliography source set changed')
cited = sorted({int(m) for m in jsre(r'REFERENCES\.md#source-(\d+)').findall(comp)})
exp_cited = [i for i in expected if i not in ce['retrievalOnly']]
if cited != exp_cited or len(cited) != ce['citedCount']: errors.append('Companion citation coverage changed')

# ---- checkPrivacy ------------------------------------------------------------------------------------------------
PRIVATE = [(r'(?:\/Users\/|\/home\/|[A-Z]:\\Users\\|file:\/\/)', re.I), (r'20\d{6}_\d{6}_[a-f\d]{6}', 0),
           (r'\bmessage\s+\d{6}\b', re.I), (r'\b(?:D\d{6}|S\d{2}|G32|G33|PW\d+)\b', 0),
           (r'obelisk-reconciliation-|FULL-DIALOGUE|ALL-EVENTS|WILL-REMARKS|CUTOFF\.json', 0),
           (r'explicitly accepted|explicitly included at closeout|retained under the closeout requirement', 0)]
for name in contract['readingFiles']:
    for p, fl in PRIVATE:
        if jsre(p, fl).search(docs[name]): errors.append(f'{name}: Private source/process marker: /{p}/')

# ---- math delimiters in the other reading files (renderDocument would throw inside checkLinks) ---------------------
other_math = {}
for name in contract['readingFiles']:
    try: other_math[name] = len(render_math(docs[name]))
    except (RenderError, Unsupported) as e: other_math[name] = f'{type(e).__name__}: {e}'
notes.append('checkLinks, heading anchors and KaTeX rendering: not simulated')

result = {'source': rev or 'working tree', 'contractFile': contract_file or f'{rev or "working tree"}:.github/scripts/research_contract.current-edition.json',
          'semantics': semantics, 'status': 'FAIL' if errors else 'PASS (simulated parts only)', 'errors': errors,
          'theoryMath': math_status, 'mathTokensPerReadingFile (no KaTeX)': other_math,
          'bibliographySources': len(pairs), 'contractCount': ce['bibliographyCount'], 'citedInCompanion': len(cited),
          'contractCitedCount': ce['citedCount'], 'notes': notes}
if emit:
    result['refreshValues'] = {
        'sectionsInTree': {hd: h(txt) for hd, txt in sections.items()},
        'missingSections': [hd for hd in contract['theorySections'] if hd not in sections],
        'theoryMath': math_status and {'count': math_status['count'], 'sha256': math_status['sha256']},
        'requiredConceptsAbsent': [c for c in contract['requiredConcepts'] if c not in comp]}
print(json.dumps(result, indent=2, ensure_ascii=False))
