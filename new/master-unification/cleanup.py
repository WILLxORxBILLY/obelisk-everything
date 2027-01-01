"""Evaluate the appended module inside the unmodified grade interpreter."""
from pathlib import Path
import json, subprocess, sys, tempfile
from collections import Counter
from itertools import product

with tempfile.TemporaryDirectory() as tmp:
    path=Path(tmp)/'Clean.obl'
    path.write_text(Path("branches/Gate.obl").read_text()+"\n"+Path("Cleanup.obl.inc").read_text())
    r=json.loads(subprocess.check_output([sys.argv[1],'run',str(path)],text=True))
    out=r['payload']['result']
    assert out['all_satisfied'] and len(out['judgments'])==49
    print("Clean native receipt",r['sha256'])
    print([(v['verdict'],v['evidence'].get('collision')) for v in out['judgments'][40:]])
    print(list(out))
    vals=out.get('values',out.get('variables',{}))
    if not vals: vals=next(v for v in out.values() if isinstance(v,dict) and "h1" in v)
    def tag(*cols):return list(zip(*(vals[v] for v in cols)))
    panel=tag('h1','h2','h3','uc')
    clean=tag('h1','h2','safeD','parity')
    raw=tag('z0','z1','z2','z3','z4')
    assert len(set(clean))==7 and len(set(panel))==9
    def orbit(p):
        u,w,d,c=p
        return frozenset([p,(u,w,d^w,c^w)])
    assert all((orbit(panel[i])==orbit(panel[j]))==(clean[i]==clean[j]) for i,j in product(range(32),repeat=2))
    safe=[]
    for mask in range(512):
        f=tuple(sum(v*(mask>>j&1) for j,v in enumerate(a+b))%2 for a,b in zip(panel,raw))
        if len(set(zip(clean,f)))==7:safe.append(f)
    assert len(set(zip(*safe)))==5
    print('Old and new fibre sizes', sorted(Counter(panel).values()),sorted(Counter(clean).values()))
    print('Every affine output tested up to a constant, maximum joint separation',len(set(zip(*safe))))
