"""Replay and negate each accepted judgment separately. Use pinned B from the parent."""
import os, sys, json, tempfile, subprocess, hashlib
from pathlib import Path
def verdict(f,code):
    p=subprocess.run([os.environ["B"],'run',str(f)],text=True,capture_output=True)
    assert p.returncode==code,(f,p.stderr)
    j=json.loads(p.stdout)['payload']
    assert j['input']['source_sha256']==hashlib.sha256(f.read_bytes()).hexdigest()
    return j['result']['judgments']
for name in sys.argv[1:]:
    path=Path(name)
    v=verdict(path,0)
    assert v and all(j['satisfied'] for j in v)
    lines=path.read_text().splitlines()
    positions=[k for k,l in enumerate(lines) if l.startswith(('prove ','refute '))]
    assert len(positions)==len(v)
    with tempfile.TemporaryDirectory(dir='.') as td:
        for i,k in enumerate(positions):
            a=Path(td)/name
            text=lines[:]
            op,query=text[k].split(' ',1)
            text[k]=('refute' if op=='prove' else 'prove')+' '+query
            a.write_text('\n'.join(text)+'\n')
            w=verdict(a,2)
            assert len(v)==len(w) and [j['index'] for j in w if not j['satisfied']]==[i]
    print(path,len(v),'judgments exit 0, each reversed alone exit 2 with only its own index rejected')
