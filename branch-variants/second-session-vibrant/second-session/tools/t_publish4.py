"""Copy the review material of version 4 of the thread into the repo folder (no commit here). Scans every copied text for slurs.
usage: python3 -I t_publish4.py"""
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
V = S + '/bw/t/v4'
# the check of version 3
for f in glob.glob(S + '/bw/m/check3/*.md') + glob.glob(S + '/bw/m/check3/*.faults.json'): put(f, R + '/review/thread-check-v3/' + os.path.basename(f))
# the correction of the parts
for f in glob.glob(V + '/*.changes.md') + glob.glob(V + '/*.verify.md'): put(f, R + '/review/thread-fix-v4/' + os.path.basename(f))
put(V + '/journal-results.json', R + '/review/thread-fix-v4/results-of-the-agents.json')
put(V + '/doubts-settled.json', R + '/review/thread-fix-v4/doubts-settled.json')
put(V + '/last-check.json', R + '/review/thread-fix-v4/last-check.json')
put(V + '/manual-patches-final.json', R + '/review/thread-fix-v4/changes-merged-by-hand-final.json')
put(V + '/manual-patches.json', R + '/review/thread-fix-v4/changes-merged-by-hand.json')
for f in glob.glob(S + '/bw/m/check5/*.md') + glob.glob(S + '/bw/m/check5/*.faults.json'): put(f, R + '/review/thread-check-v4/last-check/' + os.path.basename(f))
for f in glob.glob(V + '/in/*.md'): put(f, R + '/review/thread-fix-v4/parts-before/' + os.path.basename(f))
# the check of the rewritten main sections
for f in glob.glob(S + '/bw/m/check4/*.md') + glob.glob(S + '/bw/m/check4/*.faults.json'): put(f, R + '/review/thread-check-v4/' + os.path.basename(f))
# the bodies
for f in glob.glob(S + '/bw/m/bodies/BODY-*.md'): put(f, R + '/review/bodies/' + os.path.basename(f))
for f in glob.glob(S + '/bw/m/bodies/*-chunk-*.md'): put(f, R + '/review/bodies/chunk-reports/' + os.path.basename(f))
for f in glob.glob(V + '/bodies-applied*.json'): put(f, R + '/review/bodies/' + os.path.basename(f))
# the parts of version 4, its evidence, tools and briefs
for f in glob.glob(V + '/[ABC]*.md'):
    b = os.path.basename(f)
    if re.fullmatch(r'[ABC]\d[a-c]?\.md', b): put(f, R + '/review/thread-parts/v4/' + b)
for f in ('THREAD-A.md', 'THREAD-B.md', 'THREAD-C.md'): put(S + '/bw/t/' + f, R + '/review/thread-parts/' + f)
for f in glob.glob(S + '/bw/t/T-evidence-*.jsonl'): put(f, R + '/review/thread-evidence/' + os.path.basename(f))
for f in glob.glob(V + '/*.evidence.jsonl'):
    if os.path.getsize(f) > 0: put(f, R + '/review/thread-evidence/v4-' + os.path.basename(f))
for t in ('thread_math_check.py', 't_assemble4.py', 't_grab.py', 'st_publish.py', 't_publish4.py', 't_apply4.py', 't_cited.py'): put(S + '/tools/' + t, R + '/tools/' + t)
for t in ('t_build.py', 't_dots.py'): put(S + '/tools/' + t, R + '/tools/' + t, blank_rx=True)
for src, name in ((V + '/FIX-BRIEF.md', 'FIX-BRIEF.md'), (V + '/VERIFY-BRIEF.md', 'VERIFY-BRIEF.md'), (V + '/APPLY-BODIES-BRIEF.md', 'APPLY-BODIES-BRIEF.md'), (S + '/bw/m/CHECK3-BRIEF.md', 'CHECK3-BRIEF.md'), (S + '/bw/m/CHECK4-BRIEF.md', 'CHECK4-BRIEF.md'), (S + '/bw/m/BODY-BRIEF.md', 'BODY-BRIEF.md'), (V + '/RESIDUAL-BRIEF.md', 'RESIDUAL-BRIEF.md'), (S + '/bw/m/CHECK5-BRIEF.md', 'CHECK5-BRIEF.md')): put(src, R + '/briefs/' + name)
print('files copied:', n, '| files with a slur hit:', len(hits))
for h in hits: print('   HIT', h[0].replace(R + '/', ''), h[1])
