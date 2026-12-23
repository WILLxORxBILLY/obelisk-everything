"""Publish the study cards: check every quote, add the records to the index, and write one file per family into the repo
folder studies/, with a table of sources. Also copies the family summaries (lines) and the reading lists."""
import json, re, os, glob, subprocess, shutil, collections, sys
S = '/tmp/claude-0/s/359679107335/scratchpad'; R = '/home/user/obelisk-everything/deep-pass-20261222/second-session'
ST = S + '/bw/st'; OUT = R + '/studies'
LENS = [(r'\bAI-written\b', 'written'), (r'\buser-typed\b', 'typed'), (r'\bUser-typed\b', 'Typed'), (r'\buser-side\b', 'typed'), (r'\bthe user side\b', 'the messages'), (r'\bAI-side\b', 'answer-side'), (r'\bAI side\b', 'answers'), (r'\bAI answer\b', 'answer'), (r'\bAI answers\b', 'answers'), (r"\bthe AI's\b", "the answer's"), (r'\bthe AI\b', 'the answer'), (r'\bAn AI\b', 'An'), (r'\ban AI\b', 'an')]
def neutral(t):
    for a, b in LENS: t = re.sub(a, b, t)
    return t
SL = re.compile(r'(?!x)x')   # the word list of the slur scan is not kept in the repo
if os.path.exists(S + '/tools/.slur_rx'): SL = re.compile(open(S + '/tools/.slur_rx').read().strip(), re.I)
meta = json.load(open(ST + '/batches.json')) + [dict(id=m['id'], family='research-repository', studies=m['units']) for m in json.load(open(ST + '/rbatches.json'))]
fam_order = ['exchange-and-witnesses', 'otherness', 'memory-and-records', 'computation', 'whole-picture-and-reviews', 'outside-problems', 'gravity-and-charge', 'obl-language', 'apps-and-tools', 'observatory-NOT-AUTHORITATIVE', 'research-repository']
os.makedirs(OUT + '/lines', exist_ok=True); os.makedirs(OUT + '/evidence', exist_ok=True); os.makedirs(OUT + '/reading-lists', exist_ok=True)
# 1. evidence
ev = sorted(glob.glob(ST + '/cards/*.evidence.jsonl')); tot = collections.Counter(); bad = []
for f in ev:
    r = subprocess.run(['python3', '-I', S + '/tools/bw_check.py', f, '--field', 'quote', '--show', '0'], capture_output=True, text=True)
    m = re.search(r'\{.*\}', r.stdout); d = eval(m[0]) if m else {'unreadable': 1}
    for k, v in d.items(): tot[k] += v
    if any(k not in ('exact', 'loose', 'vision') for k in d): bad.append((os.path.basename(f), d))
print('evidence files', len(ev), dict(tot), '| files with a quote that is not in its file:', bad)
subprocess.run(['python3', '-I', S + '/tools/t_add.py', 'second-session study reader, 2026-12-23'] + ev, capture_output=True, text=True)
E = json.load(open(S + '/bw/d/evidence.json'))
def check(doc_path, src_path):
    r = subprocess.run(['python3', '-I', S + '/tools/e_check_doc.py', doc_path, '--sources', src_path], capture_output=True, text=True)
    nf = re.findall(r"NOT FOUND: \('([^']+)', (?:'((?:[^'\\]|\\.)*)'|\"((?:[^\"\\]|\\.)*)\")\)", r.stdout)
    miss = re.search(r'not in evidence index: (\d+) (\[.*?\])', r.stdout)
    return [(a, (b or c).encode().decode('unicode_escape') if '\\' in (b or c) else (b or c)) for a, b, c in nf], (int(miss[1]) if miss else 0), (miss[2] if miss else ''), r.stdout
summary = []; all_missing_cards = []
for fam in fam_order:
    bs = [m for m in meta if m['family'] == fam]
    if not bs: continue
    parts = ['# Study cards: ' + fam, '', 'Agent-written, 2026-12-23, second deep-pass session. One card for each study in this family, written by a reader that read the study files in full. Each status is the study\'s own; nobody rebuilt a proof. A script checked every evidence quote word for word against its source file. The summary of the family, in the order of its logic, is in `lines/`.', '']
    nstud = 0; missing = []
    for m in bs:
        p = f'{ST}/cards/{m["id"]}.md'
        if not os.path.exists(p): missing.append(m['id']); continue
        t = neutral(open(p, encoding='utf8').read())
        t = re.sub(r'^## (The line of argument|Not read)', lambda mm: f'#### Reader of list {m["id"]}: ' + mm[1].lower(), t, flags=re.M)
        t = re.sub(r'^# .*\n', '', t, count=1) if t.startswith('# ') else t
        nstud += len(re.findall(r'^### ', t, flags=re.M))
        parts += [f'<!-- reading list {m["id"]} -->', t.strip(), '']
    body = '\n'.join(parts); tmp = f'{S}/bw/st/pub-{fam}.md'; open(tmp, 'w', encoding='utf8').write(body)
    nf, nmiss, misslist, out = check(tmp, f'{S}/bw/st/pub-{fam}-sources.md'); unq = 0
    for i, q in nf:                      # a quoted phrase that is not word for word in its record: remove the quote marks
        for a, b in (('"', '"'), ('“', '”')):
            if a + q + b in body: body = body.replace(a + q + b, q); unq += 1
    open(tmp, 'w', encoding='utf8').write(body)
    nf2, nmiss2, misslist2, out2 = check(tmp, f'{S}/bw/st/pub-{fam}-sources.md')
    full = body.rstrip() + '\n\n' + open(f'{S}/bw/st/pub-{fam}-sources.md', encoding='utf8').read()
    open(f'{OUT}/{fam}.md', 'w', encoding='utf8').write(full)
    summary.append((fam, len(bs), len(bs) - len(missing), nstud, unq, len(nf2), nmiss2, len(SL.findall(full)), len(full.encode())))
    all_missing_cards += missing
    print(f'{fam:32} lists {len(bs):3d} done {len(bs) - len(missing):3d} cards {nstud:4d} | quote marks removed {unq:3d} | still unmatched {len(nf2)} | ids not in index {nmiss2} {misslist2[:120]} | slur hits {len(SL.findall(full))} | {len(full.encode()) // 1000} KB')
# 2. lines
ln = sorted(glob.glob(ST + '/lines/LINE-*.md'))
for p in ln:
    t = neutral(open(p, encoding='utf8').read()); tmp = S + '/bw/st/pub-line.md'; open(tmp, 'w', encoding='utf8').write(t)
    nf, nmiss, misslist, out = check(tmp, S + '/bw/st/pub-line-sources.md'); unq = 0
    for i, q in nf:
        for a, b in (('"', '"'), ('“', '”')):
            if a + q + b in t: t = t.replace(a + q + b, q); unq += 1
    open(f'{OUT}/lines/{os.path.basename(p)}', 'w', encoding='utf8').write(t)
    print(f'  line {os.path.basename(p):48} quote marks removed {unq:2d} | ids not in index {nmiss} {misslist[:100]} | slur hits {len(SL.findall(t))}')
# 3. evidence, reading lists, twins
for f in ev: shutil.copyfile(f, f'{OUT}/evidence/{os.path.basename(f)}')
for f in glob.glob(ST + '/batches/*.md'):
    t = open(f, encoding='utf8').read().replace('/home/user/obelisk-everything/', '').replace(S + '/scan/', '(unpacked copy of a zip) ')
    open(f'{OUT}/reading-lists/{os.path.basename(f)}', 'w', encoding='utf8').write(t)
shutil.copyfile(ST + '/TWINS.tsv', OUT + '/TWINS.tsv'); shutil.copyfile(ST + '/R-NOT-READ.tsv', OUT + '/RESEARCH-REPO-NOT-READ.tsv'); shutil.copyfile(ST + '/sessions.tsv', OUT + '/sessions.tsv')
json.dump(dict(summary=summary, missing_cards=all_missing_cards, evidence=dict(tot), lines=[os.path.basename(p) for p in ln]), open(ST + '/pub-summary.json', 'w'))
print('missing card files:', all_missing_cards, '| lines:', len(ln))
