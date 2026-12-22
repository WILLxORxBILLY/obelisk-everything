"""tracker #96 review probe (starscream): no call, no write. Checks Amendment v4.0's pins at 608a049 against git:
the v3.0 section of 8cef71a (lines, sha256) and A4.5 item 7 on 608a049's text; the in-force lines; the six stopped-run
files' sha256 (committed or in the worktree); BUILTIN_OFF in the committed reader_call.py against A4.1 (a)'s string;
the token-budget line in R1's and the kept Sonnet template; and whether the COMMITTED v3.0 guard (inforce.py at
608a049) would accept --word 608a049 on its text checks (A4.0's claim that it refuses every word)."""
import hashlib, json, os, subprocess, sys, tempfile, shutil, importlib.util
REPO = subprocess.run(['git', 'rev-parse', '--show-toplevel'], capture_output=True, text=True,
                      cwd=os.path.dirname(os.path.abspath(__file__))).stdout.strip()
P = 'records/runs/20261028-first-real-check/PROTOCOL.md'
R2 = 'records/runs/20261028-second-reader-run'
def show(c, rel):
    r = subprocess.run(['git', '-C', REPO, 'show', f'{c}:{rel}'], capture_output=True)
    return r.stdout if r.returncode == 0 else None
def sec(raw, head):
    L = raw.split(b'\n'); i = next(k for k, x in enumerate(L) if x.startswith(head)); return L[i:]
v3 = sec(show('8cef71a', P), b'## Amendment v3.0')
print('v3.0 section at 8cef71a: lines', len(v3), 'sha256', hashlib.sha256(b'\n'.join(v3)).hexdigest())
new = show('608a049', P).split(b'\n')
i3 = next(k for k, x in enumerate(new) if x.startswith(b'## Amendment v3.0'))
i4 = next(k for k, x in enumerate(new) if x.startswith(b'## Amendment v4.0'))
mid = new[i3:i4]
print('item 7 at 608a049: lines', len(mid), 'equal to 8cef71a section:', mid == v3)
for line in (b'AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)', b'AMENDMENT v3.0 STATUS: IN FORCE (tracker #94)'):
    print('on a line of its own at 608a049:', line.decode(), sum(1 for x in new if x == line))
v4 = new[i4:]
print('v4.0 candidate first block line:', v4[3][:60].decode())
files = {'gate_log.jsonl': '3201f1c56e16a0cb121c247852849350c56c908f00647724df18c0fd971f2ded',
         'stops.jsonl': '6594194bac7e1c7d053ea912c479deff41a25a3ad0f9aeadb6763998019212ee',
         'gate-stdout.txt': '4bde065a', 'gate-run-start.txt': '3dc4e894',
         'gate_report.txt': '811686b6', 'gate_result.json': '978fce14'}
for f, want in files.items():
    c = show('608a049', f'{R2}/{f}')
    w = os.path.join(REPO, R2, f)
    wt = open(w, 'rb').read() if os.path.exists(w) else None
    s_c = hashlib.sha256(c).hexdigest() if c is not None else None
    s_w = hashlib.sha256(wt).hexdigest() if wt is not None else None
    print(f'{f}: committed {"yes" if c is not None else "no"}; sha matches pin: '
          f'{(s_c or s_w or "").startswith(want)}; worktree == committed: {c == wt if c is not None else "n/a"}')
rc = show('608a049', f'{R2}/reader_call.py').decode()
b = [l for l in rc.splitlines() if l.startswith('BUILTIN_OFF')]
print('BUILTIN_OFF (committed):', b)
for c, rel in (('608a049', 'records/runs/20261028-direction-check-run/preamble.json'), ('608a049', f'{R2}/preamble-claude-sonnet-5-5.json')):
    t = json.loads(show(c, rel)); print(rel.split('/')[-1], 'token line present:', '<total_tokens>15000000 tokens left</total_tokens>' in t['normalised']['system_message_0'])
# the committed v3.0 guard on --word 608a049, text checks only (repo-parameterised functions)
tmp = tempfile.mkdtemp()
try:
    for f in ('inforce.py', 'inputs.py'):
        open(os.path.join(tmp, f), 'wb').write(show('608a049', f'{R2}/{f}'))
    sys.path.insert(0, tmp)
    import inforce as INF
    w = INF.word_reasons('608a049', repo=REPO)
    print('committed v3.0 guard, word_reasons(--word 608a049):', w or 'NO REASON (accepts on its text checks)')
    print('committed v3.0 guard, word_reasons(--word 6056d7b):', [x[:90] for x in INF.word_reasons('6056d7b', repo=REPO)])
finally:
    shutil.rmtree(tmp)
