"""Exercise both native echo fixtures and the public route compiler."""
from hashlib import sha256
from pathlib import Path
from subprocess import check_output
from tempfile import TemporaryDirectory
from itertools import combinations
from math import factorial
import json
import sys

root=Path(__file__).resolve().parent
sys.path.insert(0,str(root))
from routing import Board,fixtures,basis,null,dot,X
from emit import installation,Circuit

def sha(data):
    return sha256(data).hexdigest()

def record(name,data):
    if '--record' in sys.argv:
        (root/name).write_bytes(data)
    assert (root/name).read_bytes()==data,name

def jobs(b):
    ok=b.indices
    swap=ok[:]
    swap[2],swap[3]=3,2
    alias=ok[:]
    alias[3]=2
    one=ok[:]
    one[3]=-1
    for F in ('E','U'):
        yield 'Complete',F,ok,ok,False
        yield 'Swap',F,swap,swap,False
        yield 'Alias',F,alias,alias,False
        yield 'Skip one',F,one,one,False
        yield 'Skip all',F,[-1]*b.n,[-1]*b.n,False
        yield 'Copy',F,ok,ok,True
        yield 'Switched',F,ok,swap,False

def trial(binary,b,body,name,frame,p,r,clone):
    F=getattr(b,frame)
    header=installation(b,F,p,r,clone)
    src=(header+body).encode()
    if name=='Complete' and frame=='U':
        record(f'Echo{b.n}.obl',src)
    with TemporaryDirectory() as tmp:
        f=Path(tmp)/'Echo.obl'
        f.write_bytes(src)
        raw=check_output([binary,'run',f.name],cwd=tmp)
    doc=json.loads(raw)['payload']
    assert doc['input']['source_sha256']==sha(src)
    v=doc['result']['values']
    assert all(v[f'b{i}']==[0]*((len(b.launches)+2)*b.n) for i in b.indices)
    profiles=[b.inverse[sum(v[f'q{i}'][j]<<i for i in b.indices)] for j in range(4)]
    raw1=b.echo(F,r,16,32)
    y=raw1^b.correction(16,32)
    u=b.inverse[y]
    again=b.echo(F,r,16,u)^b.correction(16,u)
    assert profiles==[raw1,y,u,again]
    s=int(y==again)
    t=int(p==b.indices)
    bit=b.B(y,1 if b.n==6 else 64)
    verdict=v['verdict']
    assert verdict==[t,t,s,bit,s*t,s*t*bit]
    truth=p==r==b.indices and not clone
    if truth:
        assert y==X(w*b.B(w,16)*b.B(w,32) for w in F)==(0 if frame=='E' else 12)
        assert s and bit==int(frame=='U')
    if name in ('Switched','Swap') and frame=='U':
        assert s and not y
    return dict(name=name,frame=frame,route=p,after=r,truth=truth,profiles=profiles,verdict=verdict,
                input=sha(src),output=sha(raw),bytes=len(src),header=len(header))

def rank4():
    """All 28 invertible alternating forms and both g=I frames. Exhaust subspaces."""
    n=4
    edges=list(combinations(range(n),2))
    axes=[1,2,4,8]
    cases={}
    for a in range(1<<len(edges)):
        rows=[0]*n
        for k,(i,j) in enumerate(edges):
            if a>>k&1:
                rows[i]^=1<<j
                rows[j]^=1<<i
        if len(basis(rows))!=n:
            continue
        b=Board(rows,[])
        for F in (b.E,b.U):
            assert not b.obstruction(F,b.tests)
        t=len(b.tests)
        for s in combinations(range(1,16),t-1):
            assert any(b.obstruction(F,s) for F in (b.E,b.U))
        cases[t]=cases.get(t,0)+1
    assert sum(cases.values())==28
    return cases

def process(binary,b):
    body=Circuit(b).issue()
    ops={s:body.count(s+'(') for s in ('turn','other','compare','covers','change')}
    n=b.n
    assert ops['turn']>=6*n*(len(b.launches)+2)
    e,u=b.check(b.E),b.check(b.U)
    for i,j,k in combinations(b.indices,3):
        assert not all(b.B(b.E[a],b.E[d]) for a,d in combinations([i,j,k],2))
    assert n>2*(1<<(len(b.chosen)-1))-1
    census=b.check_all_frames()
    controls=[trial(binary,b,body,*q) for q in jobs(b)]
    for frame in ('E','U'):
        a,d=[r for r in controls if r['frame']==frame and r['name'] in ('Complete','Copy')]
        assert a['profiles']==d['profiles'] and a['verdict']==d['verdict']
        assert a['input']!=d['input'] and a['output']!=d['output']
        for label in ('fixed','pair'):
            assert e[label]['echo']==u[label]['echo']
    print('Rank',n,'x',b.x,'tests',b.tests,'twins',b.chosen)
    print('Census',census,'permutations per frame per panel',factorial(n))
    print('Body',sha(body.encode()),len(body),'bytes',ops)
    for r in controls:
        print(r['frame'],r['name'],r['profiles'],r['verdict'],r['truth'])
    return dict(n=n,rows=b.rows,x=b.x,u=b.u,plan=b.plan,chosen=b.chosen,E=e,U=u,census=census,
                controls=controls,operations=ops,body=sha(body.encode()),bytes=len(body))

def main():
    binary=Path(sys.argv[1]).resolve()
    digest=sha(binary.read_bytes())
    assert digest=='b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606'
    print('CLI',digest)
    four=rank4()
    print('All invertible alternating rank 4 forms by optimum',four)
    boards=[process(binary,Board(*f)) for f in fixtures]
    gate=json.loads((root/'Gate.json').read_bytes())['payload']
    assert sha((root/'Gate.obl').read_bytes())==gate['input']['source_sha256']
    keys=['rowA','rowD','value','paid','target','onward','back']
    side={k:gate['result']['values'][k] for k in keys}
    assert list(side.values())==[[1,0,1],[0,1,1],[1,1,1,1],[1,0,1,1],[1,0,0,0],[1,0],[1,1]]
    d=dict(binary=digest,boards=boards,four=four,side=side)
    rec=(json.dumps(d,separators=(',',':'))+'\n').encode()
    record('route.json',rec)
    print('PASS',sha(rec))

if __name__=='__main__':
    main()
