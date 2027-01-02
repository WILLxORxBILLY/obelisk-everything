"""Every unresolved first-gauge list gets a second exact obstruction."""
from bridge import write
from pathlib import Path
from itertools import combinations, permutations
import sys,subprocess,hashlib
def rank(x):
    a={0}
    for v in x:a|={z^v for z in a}
    return len(a).bit_length()-1
def form(o):
    pairs=list(combinations(range(5),2))
    def polar(u,v):
        return sum(((u>>i&1)*(v>>j&1)^(u>>j&1)*(v>>i&1))*(o>>k&1) for k,(i,j) in enumerate(pairs))%2
    return polar
def endpoint(x,b):
    for i,u in enumerate(x):
        if rank(x[:i]+x[i+1:])==5:continue
        if all(not b(u,z) for z in x[:i]) or all(not b(u,z) for z in x[i+1:]):return i
def alternate(x,b):
    for i,j in combinations(range(8),2):
        if x[i]!=x[j]:continue
        t=[k for k in range(i+1,j) if b(x[k],x[i])]
        if len(t)!=1:continue
        k=t[0]
        for r,s in permutations([x[i],x[k],x[i]^x[k]],2):
            assert b(r,s)
            for g in [r,r^s]:
                p=x[:i]+x[i+1:k]+[r,s,g]+x[k+1:j]+x[j+1:]
                assert len(p)==8 and rank(p)==5
                yield p,[i,k,j]
def stage(cases,exe):
    hits=0;plan=[];queries=[]
    for x in cases:
        o=x[-1];x=x[:-1];b=form(o)
        assert rank(x)==5
        if endpoint(x,b)!=None:hits+=1;continue
        alts=list(alternate(x,b));assert alts,(x,o)
        plan.append((x,o,alts))
        queries.extend(' '.join(map(str,p+[o]))+'\n'for p,t in alts)
    a=subprocess.check_output([exe],input=''.join(queries),text=True)
    flags=list(map(int,a.split()))
    assert len(flags)==len(queries) and set(flags)=={0,1}
    j=0;sealed=[]
    for x,o,alts in plan:
        choices=flags[j:j+len(alts)]
        assert 0 in choices,(x,o)
        p,t=alts[choices.index(0)]
        sealed.append([x,o,t,p]);j+=len(alts)
    assert len(sealed)+hits==len(cases)
    from paths import check
    check(sealed)
    return dict(endpoint=hits,euler=len(sealed),tested=len(flags),openAlternatives=sum(flags),
                witnesses=sealed[:8],digest=hashlib.sha256(str(sealed).encode()).hexdigest())
if __name__=='__main__':
    files=[f for f in sys.argv[2:] if f!="--write"];tot=[0]*10;cases=[]
    for f in files:
        rows=Path(f).read_text().splitlines()
        assert rows[-1].startswith('counts ')
        d=list(map(int,rows[-1].split()[1:]));assert len(d)==10 and d[9]==len(rows)-1
        tot=[u+v for u,v in zip(tot,d)]
        cases.extend(list(map(int,t.split())) for t in rows[:-1])
    cases.sort()
    assert len(set(map(tuple,cases)))==len(cases)
    # Independent count by rank in the first-appearance basis.
    a=[1]+[0]*5
    for _ in range(8):a=[a[j]*(2**j-1)+(a[j-1] if j else 0) for j in range(6)]
    assert tot[0]==a[5]*1024 and tot[0]==tot[1]+tot[2]
    assert tot[4]>=tot[5]>=tot[6] and tot[6]==sum(tot[7:])
    v=stage(cases,sys.argv[1])
    print('cascade',tot)
    print('second pass',v['endpoint'],v['euler'],v['tested'],v['openAlternatives'])
    write('circuit',dict(counts=tot,**v))
