# tracker #35: Python re-implementation of parts of .github/scripts/check_research.mjs (checkCoverage and
# checkBibliographySuccessor, plus checkPrivacy on the reading files). This is NOT the node script; it does not render
# Markdown or KaTeX, and does not run checkLinks. Usage: python3 -I simulate_bibliography_check.py <repo root> [--rev REV]
# With --rev, files are read from that git revision instead of the working tree. --cited N overrides citedCount.
import hashlib, json, re, subprocess, sys
root = sys.argv[1]; args = sys.argv[2:]
rev = args[args.index('--rev') + 1] if '--rev' in args else None
cited_override = int(args[args.index('--cited') + 1]) if '--cited' in args else None
def read(path):
    if rev: return subprocess.run(['git', '-C', root, 'show', f'{rev}:{path}'], capture_output=True, check=True).stdout
    return open(f'{root}/{path}', 'rb').read()
h = lambda b: hashlib.sha256(b).hexdigest()
contract = json.loads(read('.github/scripts/research_contract.json'))
frozen_bytes = read('.github/scripts/research_contract.json')
current = json.loads(read('.github/scripts/research_contract.current-edition.json'))
pre, ce = current['predecessor'], current['currentEdition']
if cited_override is not None: ce['citedCount'] = cited_override
docs = {n: read(n).decode('utf-8') for n in contract['readingFiles'] + ['theory/README.md']}
refs, comp, theory = docs['theory/REFERENCES.md'], docs['theory/CONNECTED-RESEARCH.md'], docs['theory/THEORY.md']
errors, notes = [], []
# checkCoverage (parts)
cp = read('theory/README.md')[:contract['checkpoint']['bytes']]
if h(cp) != contract['checkpoint']['sha256']: errors.append('Historical checkpoint changed')
sections = {m.group(1): m.group(0).strip() for m in re.finditer(r'^## (.+)\n[\s\S]*?(?=^## |\Z)', theory, re.M)}
for head, dig in contract['theorySections'].items():
    sel = (current.get('proofStatusCorrection', {}).get('sections', {}).get(head)
           or current.get('theoryClarification', {}).get('sections', {}).get(head) or dig)
    if head not in sections or h(sections[head].encode()) != sel: errors.append(f'Theory section changed: {head}')
notes.append('Original theory mathematics: not simulated (needs KaTeX rendering)')
heads = re.findall(r'^#{2,3} (.+)$', comp, re.M)
if heads != contract['companionHeadings']: errors.append('Companion heading coverage changed')
for c in contract['requiredConcepts']:
    if c not in comp: errors.append(f'Missing scoped content: {c}')
# checkBibliographySuccessor
pairs = sorted((int(a), b) for a, b in re.findall(r'<a id="source-(\d+)"></a>\s+### [^\n]+\s+<(https?://[^\s<>]+)>', refs))
uh = lambda ps: h(''.join(f'{i}\t{u}\n' for i, u in ps).encode())
if h(frozen_bytes) != pre['sha256']: errors.append('Frozen bibliography contract changed')
if (pre['bibliographyCount'] != contract['bibliographyCount'] or pre['bibliographyUrlsSha256'] != contract['bibliographyUrlsSha256']
        or pre['retrievalOnly'] != contract['retrievalOnly']): errors.append('Frozen bibliography contract successor mismatch')
if h(refs.encode()) != ce['referencesSha256']: errors.append('Current bibliography source changed')
ids = [i for i, _ in pairs]; expected = list(range(1, ce['bibliographyCount'] + 1))
if ids != expected: errors.append('Bibliography IDs missing, duplicated, or unknown')
if uh(pairs) != ce['bibliographyUrlsSha256']: errors.append('Current bibliography URLs changed')
fp = [p for p in pairs if p[0] <= pre['bibliographyCount']]
if [i for i, _ in fp] != list(range(1, pre['bibliographyCount'] + 1)) or uh(fp) != pre['bibliographyUrlsSha256']:
    errors.append('Frozen bibliography source set changed')
cited = sorted({int(m) for m in re.findall(r'REFERENCES\.md#source-(\d+)', comp)})
exp_cited = [i for i in expected if i not in ce['retrievalOnly']]
if cited != exp_cited or len(cited) != ce['citedCount']: errors.append('Companion citation coverage changed')
# checkPrivacy
priv = [r'(?:/Users/|/home/|[A-Z]:\\Users\\|file://)', r'20\d{6}_\d{6}_[a-f\d]{6}', r'\bmessage\s+\d{6}\b',
        r'\b(?:D\d{6}|S\d{2}|G32|G33|PW\d+)\b', r'obelisk-reconciliation-|FULL-DIALOGUE|ALL-EVENTS|WILL-REMARKS|CUTOFF\.json',
        r'explicitly accepted|explicitly included at closeout|retained under the closeout requirement']
for n in contract['readingFiles']:
    for p in priv:
        if re.search(p, docs[n], re.I if p.startswith(r'(?:/Users') or 'message' in p else 0):
            errors.append(f'{n}: Private source/process marker: {p}')
notes.append('checkLinks and Markdown/KaTeX rendering: not simulated')
print(json.dumps({'source': rev or 'working tree', 'status': 'FAIL' if errors else 'PASS (simulated parts only)', 'errors': errors,
                  'bibliographySources': len(pairs), 'contractCount': ce['bibliographyCount'], 'citedInCompanion': len(cited),
                  'contractCitedCount': ce['citedCount'], 'notes': notes}, indent=2, ensure_ascii=False))
