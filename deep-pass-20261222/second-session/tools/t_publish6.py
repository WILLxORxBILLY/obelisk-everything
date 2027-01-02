"""Copy the material of the later-work round (version 6 of the thread) into the repo folder (no commit here). Scans every copied text for slurs.
usage: python3 -I t_publish6.py"""
import os, re, json, glob, sys, csv
S = '/tmp/claude-0/s/359679107335/scratchpad'; R = '/home/user/obelisk-everything/deep-pass-20261222/second-session'
SL = re.compile(open(S + '/tools/.slur_rx').read().strip(), re.I)
hits = []; n = 0
def put(src, dst, blank_rx=False):
    global n
    if not os.path.exists(src): return
    t = open(src, encoding='utf8', errors='replace').read().replace(S + '/', 'scratch/').replace('/home/user/obelisk-everything/', '')
    if blank_rx: t = re.sub(r"SL = re\.compile\(r'[^']*', re\.I\)", "SL = re.compile(r'(?!x)x')   # the word list of the slur scan is not kept in the repo", t)
    elif SL.search(t): hits.append((dst, len(SL.findall(t)))); return
    os.makedirs(os.path.dirname(dst), exist_ok=True); open(dst, 'w', encoding='utf8').write(t); n += 1
L = S + '/lw'
for f in glob.glob(L + '/cards/LN-*.md'): put(f, R + '/studies/later-work/' + os.path.basename(f))
for f in glob.glob(L + '/cards/LN-*.evidence.jsonl'): put(f, R + '/studies/later-work/evidence/' + os.path.basename(f))
for f in glob.glob(L + '/lists/*'): put(f, R + '/studies/later-work/lists/' + os.path.basename(f))
for f in glob.glob(L + '/fam/plan.json'): put(f, R + '/studies/later-work/families.json')
for f in glob.glob(L + '/out/*.changes.json') + glob.glob(L + '/out/*.verify.md') + glob.glob(L + '/out/*.verify.json') + glob.glob(L + '/out/CROSS*'): put(f, R + '/review/later-work-v6/' + os.path.basename(f))
for f in glob.glob(L + '/out/DN-*.evidence.jsonl'):
    if os.path.getsize(f) > 0: put(f, R + '/review/thread-evidence/v6-' + os.path.basename(f))
for name in ('applied.json', 'gathered.json', 'overrides.json', 'late-texts.json'): put(S + '/bw/t/v6/' + name, R + '/review/later-work-v6/' + name)
for f in glob.glob(L + '/themes/*.pointer.md') + glob.glob(L + '/themes/*.ids.txt'): put(f, R + '/review/later-work-v6/themes/' + os.path.basename(f))
for f in ('LW-READ-BRIEF.md', 'LW-WRITE-BRIEF.md', 'LW-VERIFY-BRIEF.md', 'LW-MAIN-BRIEF.md', 'LW-CROSS-BRIEF.md'): put(L + '/' + f, R + '/briefs/' + f)
for f in glob.glob(L + '/tools/*.py'): put(f, R + '/tools/' + os.path.basename(f))
for t in ('t_apply6.py', 't_assemble6.py', 't_publish6.py', 'thread_math_check.py', 't_cited.py', 'bw_check.py', 'e_show.py', 't_add.py'): put(S + '/tools/' + t, R + '/tools/' + t)
for t in ('t_build.py', 't_dots.py'): put(S + '/tools/' + t, R + '/tools/' + t, blank_rx=True)
for f in glob.glob(S + '/bw/t/v5/[ABC]*.md'):
    b = os.path.basename(f)
    if re.fullmatch(r'[ABC]\d[a-c]?\.md', b): put(f, R + '/review/thread-parts/v6/' + b)
for f in ('THREAD-A.md', 'THREAD-B.md', 'THREAD-C.md'): put(S + '/bw/t/' + f, R + '/review/thread-parts/' + f)
# the check of the other session's reader records: one row per record
Rr = json.load(open(L + '/records.json'))
dst = R + '/review/later-work-v6/RECORDS-CHECKED.tsv'; os.makedirs(os.path.dirname(dst), exist_ok=True)
with open(dst, 'w', newline='', encoding='utf8') as fh:
    w = csv.writer(fh, delimiter='\t', lineterminator='\n'); w.writerow(['record of the first session', 'id here', 'result of the check here', 'commit', 'path', 'line'])
    for i, r in Rr.items(): w.writerow([i, 'LW-' + i if r['_check'] == 'exact' else '', r['_check'], r.get('_commit', ''), r.get('_path', ''), r.get('_line', '')])
n += 1
# the later-work records that the thread cites, in the form of the index (for a rebuild without the other branch)
E = json.load(open(S + '/bw/d/evidence.json'))
body = open(S + '/bw/t/THREAD-body.md', encoding='utf8').read() if os.path.exists(S + '/bw/t/THREAD-body.md') else ''
cited = sorted(set(re.findall(r'LW-(?:R\d{1,2}|M)-\d{1,3}', body)))
dst = R + '/review/thread-evidence/v6-LW-cited.evidence.jsonl'
with open(dst, 'w', encoding='utf8') as fh:
    for i in cited:
        if i in E and not SL.search(json.dumps(E[i], ensure_ascii=False)): fh.write(json.dumps(dict(E[i], id=i), ensure_ascii=False) + '\n')
n += 1
print('files copied:', n, '| files left out for a slur hit:', len(hits), hits[:5], '| later-work records cited by the thread:', len(cited))
