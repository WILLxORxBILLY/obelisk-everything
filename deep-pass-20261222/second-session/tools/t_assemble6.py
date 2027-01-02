"""Assemble version 6 of the thread (version 5 plus the later work, step 3.19) from its parts and add the evidence of the Drive round to the index.
usage: python3 -I t_assemble5.py   (then run t_build.py)"""
import json, os, subprocess, sys, shutil, glob
S = '/tmp/claude-0/s/359679107335/scratchpad'; V = S + '/bw/t/v5'; T = S + '/bw/t'
ORDER = {'THREAD-A.md': ['A1', 'A2a', 'A2b', 'A2c'], 'THREAD-B.md': ['B1', 'B2', 'B3', 'B4', 'B5', 'B6', 'B7', 'B8'], 'THREAD-C.md': ['C1', 'C2', 'C2b', 'C3', 'C4']}
missing = [p for ps in ORDER.values() for p in ps if not os.path.exists(f'{V}/{p}.md')]
if missing: print('missing parts:', missing); sys.exit(1)
groups = [('reader of programs, Drive round, 2026-12-23', sorted(glob.glob(S + '/bw/dr/cards/*.evidence.jsonl'))),
          ('writer of the Drive round, 2026-12-23', sorted(glob.glob(S + '/bw/dr/out/*.evidence.jsonl'))),
          ('first-hand record of the second session, 2026-12-23 (Drive round)', sorted(glob.glob(V + '/*.evidence.jsonl')) + [f for f in (T + '/T-evidence-24.jsonl', T + '/T-evidence-25.jsonl', T + '/T-evidence-26.jsonl', T + '/T-evidence-27.jsonl', T + '/T-evidence-28.jsonl', T + '/T-evidence-29.jsonl') if os.path.exists(f)]),
          ('reader of the later work, second session, 2027-01-02', sorted(glob.glob(S + '/lw/cards/*.evidence.jsonl'))),
          ('writer of the later-work round, 2027-01-02', sorted(glob.glob(S + '/lw/out/DN-*.evidence.jsonl')))]
bad = 0; n = 0; nf = 0
for label, files in groups:
    files = [f for f in files if os.path.getsize(f) > 0]
    for f in files:
        out = subprocess.run([sys.executable, '-I', S + '/tools/bw_check.py', f, '--field', 'quote', '--show', '0'], capture_output=True, text=True).stdout.strip().split('\n')[-1]
        k = sum(1 for l in open(f, encoding='utf8') if l.strip()); n += k; nf += 1
        if 'missing' in out or 'no-such-file' in out or 'bad-record' in out or 'loose' in out: bad += 1; print('NOT EXACT', os.path.basename(f), out)
    if files: print(label, '|', subprocess.run([sys.executable, '-I', S + '/tools/t_add.py', label] + files, capture_output=True, text=True).stdout.strip().split('\n')[-1])
print('evidence files', nf, 'records', n, '| files with a quote that is not exact:', bad)
for name, parts in ORDER.items():
    if os.path.exists(f'{T}/{name}') and not os.path.exists(f'{T}/v4-{name}'): shutil.copyfile(f'{T}/{name}', f'{T}/v4-{name}')
    text = '\n'.join(open(f'{V}/{p}.md', encoding='utf8').read().strip('\n') + '\n' for p in parts)
    open(f'{T}/{name}', 'w', encoding='utf8').write(text)
    print(name, len(text.split()), 'words')
