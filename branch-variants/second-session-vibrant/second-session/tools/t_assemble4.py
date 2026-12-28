"""Assemble version 4 of the thread from its parts and check the new evidence of the correcting agents.
usage: python3 -I t_assemble4.py   (then run t_build.py)"""
import json, os, subprocess, sys, shutil
S = '/tmp/claude-0/s/359679107335/scratchpad'; V = S + '/bw/t/v4'; T = S + '/bw/t'
ORDER = {'THREAD-A.md': ['A1', 'A2a', 'A2b', 'A2c'], 'THREAD-B.md': ['B1', 'B2', 'B3', 'B4', 'B5'], 'THREAD-C.md': ['C1', 'C2', 'C2b', 'C3', 'C4']}
missing = [p for ps in ORDER.values() for p in ps if not os.path.exists(f'{V}/{p}.md')]
if missing: print('missing parts:', missing); sys.exit(1)
ev = sorted(f for f in os.listdir(V) if f.endswith('.evidence.jsonl') and os.path.getsize(f'{V}/{f}') > 0)
bad = 0; n = 0
for f in ev:
    out = subprocess.run([sys.executable, '-I', S + '/tools/bw_check.py', f'{V}/{f}', '--field', 'quote', '--show', '0'], capture_output=True, text=True).stdout.strip().split('\n')[-1]
    recs = [json.loads(l) for l in open(f'{V}/{f}', encoding='utf8') if l.strip()]
    n += len(recs)
    if 'missing' in out or 'no-such-file' in out or 'bad-record' in out or 'loose' in out: bad += 1
    print(f'{f:28s} {len(recs):3d} records | {out}')
print('evidence files', len(ev), 'records', n, '| files with a quote that is not exact:', bad)
if ev:
    print(subprocess.run([sys.executable, '-I', S + '/tools/t_add.py', 'correcting agent of version 4, 2026-12-23'] + [f'{V}/{f}' for f in ev], capture_output=True, text=True).stdout.strip().split('\n')[-1])
for name, parts in ORDER.items():
    if os.path.exists(f'{T}/{name}') and not os.path.exists(f'{T}/v3-{name}'): shutil.copyfile(f'{T}/{name}', f'{T}/v3-{name}')
    text = '\n'.join(open(f'{V}/{p}.md', encoding='utf8').read().strip('\n') + '\n' for p in parts)
    open(f'{T}/{name}', 'w', encoding='utf8').write(text)
    print(name, len(text.split()), 'words')
