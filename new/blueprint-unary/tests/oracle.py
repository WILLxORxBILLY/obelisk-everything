"""Bounded tests only. Use the pre-existing Blueprint 27 solver for actual padded totals."""
import sys,json,subprocess as sp
from itertools import combinations
from pathlib import Path
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'compiler'))
from reduce import *
def small(rows,p,q):
    r,B,*v=rows
    assert prime(p) and p>max(r,5) and sum(q)==r*(p+2)
    for t in combinations(range(len(q)),3):
        good=len({j//r for j in t})==3 and sum(v[j] for j in t)==B
        assert good==(sum(q[j] for j in t)==p+2)
    w=0
    for n,v in enumerate(sorted(q,reverse=True),1):
        w+=v;u=(w-n+1)//p
        if u:assert 2*u<n-1 or (u==1 and n==3)
    return p,q
def run(exe,dest):
    data=json.loads((root/'visual/samples.json').read_text())
    sets=[(2,4,1,2,1,1,1,2),(2,5,1,2,1,2,1,3),(2,6,1,2,1,2,1,5)]
    pts=[[(23,[5,7,11,11,7,9]),(29,[5,7,11,11,13,15])],[(19,[5,7,5,7,7,11])],[(29,[7,9,9,11,9,17])]]
    plans=[]
    for w,k in zip(sets,pts):
        default=construct(unary(w))
        for p,q in default[0]:small(w,p,q)
        for s in emit(default):assert target(untarget(s))==s
        print('Full plan',list(w),'primes',[p for p,q in default[0]],'wire lengths',list(map(len,emit(default))))
        plans.append(([small(w,p,q) for p,q in k],*default[1:]))
    qq=[data[k]['q'] for k in ('yes','no')]
    seq=[next(samples(q,19))[3] for q in qq]+[u for t in plans for u in emit(t)]
    raw=''.join(' '.join(map(str,untarget(s)))+'\n' for s in seq)
    out=[json.loads(t) for t in sp.check_output([exe],text=True,input=raw).splitlines()]
    assert len(out)==len(seq) and all(x['even']==x['odd'] and int(x['total'])>0 for x in out)
    totals=[int(x['total']) for x in out]
    for k,n in zip(('yes','no'),totals):
        c=int(data[k]['C'][38])
        assert n==c*factorial(14)*factorial(20)
        print('Residue collision',k,'T mod 19',n%19,'next digit',n//19%19,'C mod 19',c%19)
    j=2
    for t,expected in zip(plans,[1,1,0]):
        replies=totals[j:j+len(t[0])]
        j+=len(replies)
        assert finish(t,replies)==expected
        print('Small end-to-end',t[0],'scale',t[1],'answer',expected)
    assert j==len(out)
    assert finish(construct('010'),[])==1 and finish(construct(''),[])==0
    for bad in [[0]*5,[1,1],[]]:
        try:finish(plans[0],bad)
        except ValueError:continue
        raise AssertionError(bad)
    dest.mkdir(parents=True,exist_ok=True)
    (dest/'oracle.json').write_text(json.dumps(dict(inputs=seq,outputs=out),sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':run(sys.argv[1],Path(sys.argv[2]))

