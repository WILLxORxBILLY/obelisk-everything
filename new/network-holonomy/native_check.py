"""Fail closed on source, judgment, arithmetic or compiler mismatches."""
from pathlib import Path
from itertools import combinations
import hashlib,json,re,sys,subprocess

assert __debug__
B=Path(sys.argv[1]).resolve()
def run(src):
    for verb in ('check','run'):
        o=subprocess.run([B,verb,src],capture_output=True,text=True,timeout=45)
        assert o.returncode==0,(src,o.stderr)
        r=json.loads(o.stdout)['payload']
        assert r['input']['source_sha256']==hashlib.sha256(src.read_bytes()).hexdigest()
    s=src.read_text()
    j=r['result']['judgments']
    assert r['result']['all_satisfied'] and all(a['satisfied'] for a in j)
    assert [a['mode'] for a in j]==re.findall(r'^(prove|refute) ',s,re.M)
    if src.stem in ('Cut','Book','Dual'):
        coords={n:(int(x),int(y)) for n,x,y in re.findall(r'(\w+)=\[(-?\d+),(-?\d+)\]',s)}
        lines={name:(p,q) for name,p,q in re.findall(r'line (\w+) = line\((\w+),(\w+)\)',s)}
        def det(p,q):
            a,b=coords[p]
            c,d=coords[q]
            return a*d-b*c
        tests=re.findall(r'witness\((\w+),(\w+),(\w+)\)',s)
        omegas=[int(a['evidence']['omega']) for a in j if a['head']=='witness']
        assert len(omegas)==len(tests)>0
        for test,w in zip(tests,omegas):
            C,A,D=[set(lines[n]) for n in test]
            assert all(len(i&k)==1 for i,k in combinations([A,C,D],2))
            names=C|A|D
            # Triangle identity on genuine integer representatives.
            expected=0
            if len(names)==3:
                expected=64
                for p,q in (C,A,D): expected*=det(p,q)**2
            assert w*w==expected,(test,w,expected)
    print(src,len(j),'judgments,',sum(a['mode']=='refute' for a in j),'refutations')
    return len(j)

for folder in ('native','controls'):
    print(folder,'total',sum(run(s) for s in sorted(Path(folder).glob('*.obl'))))
for src in sorted(Path('native').glob('*.reject')):
    r=subprocess.run([B,'run',src],capture_output=True,text=True,timeout=45)
    msg='NoIdleState' if src.name.startswith('Zero') else 'compile requires total enabled endogenous transforms'
    assert r.returncode==2 and msg in r.stderr
    print(src.name,'rejected, exit 2,',msg)
