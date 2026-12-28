"""Check the quotes in a markdown write-up against the sources it cites next to them.

usage: python3 -I doc_quote_check.py DOC.md LABELS_TSV ALT_TSV ID_SOURCES OUT_TSV
ID_SOURCES: a folder searched for *.jsonl id records (the deep pass), or one .jsonl file (a document's own quote list).
A block is a paragraph, a list item or a table row. In each block, every quoted string of 12 or more
characters is looked up in the files the same block cites (backticked repo paths, `zip!member` paths,
`drive:` names) and in the recorded quotes of the ids it cites (`Q12`, `ov-beal-002`, `r3-four-001`, ...).
exact = same characters after collapsing white space and quote-mark style; loose = same letters and
digits only; missing = in none of the cited sources; uncited = the block cites no source that could be read.
Text on each side of an ellipsis is checked as a separate piece. Reads only."""
import csv, json, sys, glob, re, os, collections, zipfile
csv.field_size_limit(10**9)
doc, labels_tsv, alt_tsv, dp, out = sys.argv[1:6]
REPO = '/home/user/obelisk-everything'
lab = {r['label']: r['disk'] for r in csv.DictReader(open(labels_tsv, encoding='utf8'), delimiter='\t')}
alt = collections.defaultdict(list)
for r in csv.DictReader(open(alt_tsv, encoding='utf8'), delimiter='\t'):
    alt[r['label']].append(r['disk'])
suffix = collections.defaultdict(list)
for k in lab:
    parts = k.split('/')
    for i in range(1, len(parts)):
        suffix['/'.join(parts[i:])].append(k)
ids = collections.defaultdict(list)
for p in ([dp] if dp.endswith('.jsonl') else glob.glob(dp + '/**/*.jsonl', recursive=True)):
    for l in open(p, encoding='utf8'):
        try:
            e = json.loads(l)
        except Exception:
            continue
        i = str(e.get('id', ''))
        if i.startswith('WRITE-UP-'):
            i = i[len('WRITE-UP-'):]
        if i:
            ids[i].append((e.get('file', ''), e.get('quote', '')))
QM = str.maketrans({'\u2019': "'", '\u2018': "'", '\u201c': '"', '\u201d': '"', '\u2013': '-', '\u2014': '-', '\u00a0': ' '})
def ws(t): return re.sub(r'\s+', ' ', re.sub(r'\\([_*$#\[\]()|`])', r'\1', t.translate(QM)).replace('**', '').replace('`', '')).strip()
def al(t): return re.sub(r'[\W_]+', '', t).lower()
cache = {}
def text(label):
    if label in cache:
        return cache[label]
    t = None
    p = lab.get(label)
    if p is None and os.path.isfile(os.path.join(REPO, label)):
        p = os.path.join(REPO, label)
    if p is None and '!' in label:
        z, m = label.split('!', 1)
        zp = lab.get(z) or (os.path.join(REPO, z) if os.path.isfile(os.path.join(REPO, z)) else None)
        if zp and zp.endswith('.zip'):
            try:
                t = zipfile.ZipFile(zp).read(m).decode('utf8', 'replace')
            except Exception:
                t = None
    if p and os.path.isfile(p):
        try:
            t = open(p, encoding='utf8', errors='replace').read()
        except Exception:
            t = None
    if label in alt:
        t = (t or '') + '\n' + '\n'.join(open(q, encoding='utf8', errors='replace').read() for q in alt[label])
    cache[label] = None if t is None else (ws(t), al(t))
    return cache[label]
def resolve(tok):
    tok = tok.strip()
    tok = re.sub(r'[:#]L?\d+(-\d+)?$', '', tok)
    tok = re.sub(r'\s+§.*$', '', tok)
    if tok in lab or os.path.isfile(os.path.join(REPO, tok)) or ('!' in tok and tok.split('!')[0] in lab):
        return [tok]
    if tok.startswith('drive:') and tok in lab:
        return [tok]
    c = suffix.get(tok.lstrip('./'), [])
    return c if 0 < len(c) <= 3 else []
IDRE = re.compile(r'^(Q\d+|[A-Za-z0-9]+(?:-[A-Za-z0-9]+)*-\d{3})$')
lines = open(doc, encoding='utf8').read().split('\n')
blocks, cur = [], []
for l in lines:
    starts = re.match(r'\s*([-*]\s|\d+\.\s|\|)', l)
    if not l.strip() or l.startswith('#'):
        if cur: blocks.append(cur); cur = []
        continue
    if starts and cur:
        blocks.append(cur); cur = []
    cur.append(l)
if cur: blocks.append(cur)
sec_of, sec = [], 0
for b in blocks:
    sec_of.append(sec)
res = collections.Counter(); rows = []
sec_srcs = collections.defaultdict(list); sec_ids = collections.defaultdict(list)
# section numbers: count headings before each block
heads, k = [], 0
for l in lines:
    if l.startswith('#'): k += 1
    heads.append(k)
bi, li = 0, 0
bsec = []
for b in blocks:
    while li < len(lines) and lines[li] != b[0]: li += 1
    bsec.append(heads[li] if li < len(lines) else k)
for bn, b in enumerate(blocks):
    t = '\n'.join(b)
    for k2 in re.findall(r'`([^`\n]+)`', t):
        for part in re.split(r',\s*', k2):
            part = part.strip()
            if IDRE.match(part) and part in ids: sec_ids[bsec[bn]].append(part)
            else: sec_srcs[bsec[bn]] += resolve(part)
    for m in re.findall(r'\[(Q\d+)\]|\((Q\d+)', t):
        for x in m:
            if x in ids: sec_ids[bsec[bn]].append(x)
for bn, b in enumerate(blocks):
    t = '\n'.join(b)
    toks = re.findall(r'`([^`\n]+)`', t)
    srcs, qids = [], []
    for k in toks:
        for part in re.split(r',\s*', k):
            part = part.strip()
            if IDRE.match(part) and part in ids:
                qids.append(part)
            else:
                srcs += resolve(part)
    for m in re.findall(r'\[(Q\d+)\]|\((Q\d+)', t):
      for m in [x for x in m if x]:
        if m in ids and m not in qids:
            qids.append(m)
    body = re.sub(r'`([^`\n]*)`', lambda m: ' ' if (resolve(m.group(1)) or IDRE.match(m.group(1).strip())) else m.group(0), t)
    quotes = re.findall(r'\u201c([^\u201d]{12,}?)\u201d', body) + re.findall(r'"([^"\n]{12,}?)"', body)
    for q in quotes:
        pieces = [x for x in re.split(r'\s*(?:\.\.\.|\u2026)\s*', q) if len(x.strip()) >= 8] or [q]
        verdicts = []
        for piece in pieces:
            pw, pa = ws(piece), al(piece)
            texts = [text(s) for s in srcs] + [(ws(qq), al(qq)) for i in qids for f, qq in ids[i]] + [text(f) for i in qids for f, qq in ids[i]]
            texts = [x for x in texts if x]
            sec_texts = [text(s) for s in sec_srcs[bsec[bn]]] + [(ws(qq), al(qq)) for i in sec_ids[bsec[bn]] for f, qq in ids[i]] + [text(f) for i in sec_ids[bsec[bn]] for f, qq in ids[i]]
            sec_texts = [x for x in sec_texts if x]
            if not texts and not sec_texts:
                verdicts.append('uncited')
            elif not any(pw in x[0] for x in texts) and any(pw in x[0] for x in sec_texts):
                verdicts.append('exact-in-section')
            elif any(pw in x[0] for x in texts):
                verdicts.append('exact')
            elif len(pa) > 15 and any(pa in x[1] for x in texts):
                verdicts.append('loose')
            else:
                verdicts.append('missing')
        v = 'missing' if 'missing' in verdicts else 'uncited' if 'uncited' in verdicts else 'loose' if 'loose' in verdicts else 'exact-in-section' if 'exact-in-section' in verdicts else 'exact'
        res[v] += 1
        rows.append((v, q, ';'.join(srcs[:4]), ';'.join(qids[:6])))
with open(out, 'w', encoding='utf8') as f:
    f.write('result\tquote\tcited_files\tcited_ids\n')
    for r in rows:
        f.write('\t'.join(x.replace('\t', ' ').replace('\n', ' ') for x in r) + '\n')
print(os.path.basename(doc), dict(res), 'blocks', len(blocks))
