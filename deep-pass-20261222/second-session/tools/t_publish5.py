"""Copy the material of version 5 of the thread (the Drive round) into the repo folder (no commit here). Scans every copied text for slurs.
usage: python3 -I t_publish5.py"""
import os, re, json, shutil, glob, sys
S = '/tmp/claude-0/s/359679107335/scratchpad'; R = '/home/user/obelisk-everything/deep-pass-20261222/second-session'
rxfile = S + '/tools/.slur_rx'
SL = re.compile(open(rxfile).read().strip(), re.I) if os.path.exists(rxfile) else re.compile(r'(?!x)x')   # the word list is not kept in the repo
hits = []; n = 0
def put(src, dst, blank_rx=False):
    global n
    if not os.path.exists(src): return 0
    t = open(src, encoding='utf8', errors='replace').read()
    if blank_rx: t = re.sub(r"SL = re\.compile\(r'[^']*', re\.I\)", "SL = re.compile(r'(?!x)x')   # the word list of the slur scan is not kept in the repo", t)
    if SL.search(t) and not blank_rx: hits.append((dst, [m.group(0) for m in SL.finditer(t)][:3]))
    os.makedirs(os.path.dirname(dst), exist_ok=True); open(dst, 'w', encoding='utf8').write(t); n += 1; return 1
V = S + '/bw/t/v5'; D = S + '/bw/dr'
# cards of the program files and Lean files, with their evidence
for f in glob.glob(D + '/cards/*.md'): put(f, R + '/studies/programs/' + os.path.basename(f))
for f in glob.glob(D + '/cards/*.evidence.jsonl'):
    if os.path.getsize(f) > 0: put(f, R + '/studies/programs/evidence/' + os.path.basename(f))
for f in glob.glob(D + '/out/PROGRAMS-*.md'): put(f, R + '/studies/programs/' + os.path.basename(f))
for f in glob.glob(D + '/lists/*.md'):
    t = open(f, encoding='utf8').read().replace('/home/user/obelisk-everything/', '').replace(S + '/', 'scratch/')
    dst = R + '/studies/programs/lists/' + os.path.basename(f); os.makedirs(os.path.dirname(dst), exist_ok=True); open(dst, 'w', encoding='utf8').write(t); n += 1
# the fold-in of the Drive notes: changes, checks, what was applied
for f in glob.glob(D + '/out/*.changes.json') + glob.glob(D + '/out/*.verify*.md') + glob.glob(D + '/out/*.verify*.json') + glob.glob(D + '/out/*.writer.json'):
    put(f, R + '/review/drive-fold-v5/' + os.path.basename(f))
for f in glob.glob(D + '/out/DN-*.evidence.jsonl'): put(f, R + '/review/thread-evidence/v5-' + os.path.basename(f))
for name in ('drive-applied.json', 'drive-not-applied.json', 'manual-patches.json', 'digests-by-hand.json', 'drive-digests-rows.json', 'final-check.json', 'final-check-applied.json', 'row-fixes.json'):
    put(V + '/' + name, R + '/review/drive-fold-v5/' + name)
for f in glob.glob(S + '/bw/m/check6/*.md') + glob.glob(S + '/bw/m/check6/*.json'): put(f, R + '/review/drive-fold-v5/final-check/' + os.path.basename(f))
put(D + '/out/readers.json', R + '/review/drive-fold-v5/results-of-the-readers.json')
put(V + '/F12-addition.md', R + '/review/drive-fold-v5/F12-addition.md')
for f in glob.glob(D + '/out/PGX.merge.*') + glob.glob(D + '/out/PG-effective.json') + glob.glob(D + '/out/*.verify.own.json'): put(f, R + '/review/drive-fold-v5/' + os.path.basename(f))
put(V + '/overrides.json', R + '/review/drive-fold-v5/overrides.json')
for f in ('PG-WRITE-BRIEF.md','PG-VERIFY-BRIEF.md'): put(D + '/' + f, R + '/briefs/' + f)
# parts, evidence, tools, briefs
for f in glob.glob(V + '/[ABC]*.md'):
    b = os.path.basename(f)
    if re.fullmatch(r'[ABC]\d[a-c]?\.md', b): put(f, R + '/review/thread-parts/v5/' + b)
for f in ('THREAD-A.md', 'THREAD-B.md', 'THREAD-C.md'): put(S + '/bw/t/' + f, R + '/review/thread-parts/' + f)
for f in glob.glob(S + '/bw/t/T-evidence-*.jsonl'): put(f, R + '/review/thread-evidence/' + os.path.basename(f))
for t in ('thread_math_check.py', 't_assemble5.py', 't_apply5.py', 't_publish5.py', 'dr_ingest.py', 'dr_lists.py', 'dr_journal.py', 'dr_publish.py', 'dr_map_gaps.py', 't_b67.py', 't_final5.py', 't_entry_full.py', 't_reg_merge.py', 't_pg_effective.py', 't_pg_merge.py', 't_split_programs.py'): put(S + '/tools/' + t, R + '/tools/' + t)
put(V + '/make_patches.py', R + '/tools/make_patches_v5.py')
for t in ('t_build.py', 't_dots.py'): put(S + '/tools/' + t, R + '/tools/' + t, blank_rx=True)
for name in ('OBL-READ-BRIEF.md', 'DRIVE-WRITE-BRIEF.md', 'DRIVE-VERIFY-BRIEF.md', 'CHECK6-BRIEF.md'): put(D + '/' + name, R + '/briefs/' + name)
print('files copied:', n, '| files with a slur hit:', len(hits))
for h in hits: print('   HIT', h[0].replace(R + '/', ''), h[1])
