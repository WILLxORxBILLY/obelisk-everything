"""Check complete F18 words on all distinct labels, independent of the hidden law."""
from pathlib import Path
import itertools as it
import json,hashlib
from collections import Counter
from switch import binary,tiny,probe
def wiring(n,mode):
    U=['u'+str(i) for i in range(n)]
    V=['v'+str(i) for i in range(n)]
    H={i:'h'+str(i) for i in range(1,1<<n)}
    G={i:'g'+str(i) for i in range(1,1<<n)}
    W=['t'+str(i) for i in range(n-1)]
    P=['left','right','reply','p1','p2','p3','p5','p8',W]
    initial={**{i:1 for i in [*U,*V,*W,'left','right','reply']},
             **{'p'+str(i):i for i in [1,2,3,5,8]},
             **{h:16*i+1 for i,h in H.items()}}
    if mode=='double':
        initial.update({h:16*i+9 for i,h in G.items()})
        ops=binary(U,V,H,G,*P)
    elif mode=='direct':
        initial['p4']=4
        ops=tiny(U,V,H,*P,'p4')
    else:
        assert mode=='inverse'
        ops=tiny(U,V,H,*P)
    return U,V,initial,ops

def cardinality(cols,mask):
    cells=[mask]
    for c in cols:
        if c and c!=mask:
            cells=[p for x in cells for p in (x&c,x&~c) if p]
    return len(cells)

def audit(n,mode):
    U,V,initial,ops=wiring(n,mode)
    assert len(ops)==4*(58*((1<<n)-1)-80)+80*n+{'double':12,'direct':20,'inverse':10}[mode]
    d=(1<<n)-1
    rows=[(u,v,h) for u,v in it.permutations(range(1,d+1),2) for h in [0,1]]
    size=len(rows);full=(1<<size)-1
    def prep(x):return tuple(full if x>>i&1 else 0 for i in range(4+n))
    def col(k,j):return int(''.join(str((row[k]>>j)&1) for row in rows[::-1]),2)
    A={s:prep(x) for s,x in initial.items()}
    for k,L in enumerate([U,V]):
        for j,s in enumerate(L):
            x=col(k,j);A[s]=(full^x,x)+prep(0)[2:]
    expect=A.copy();b=col(2,0)
    expect['reply']=(full^b,b)+prep(0)[2:]
    contact=[];ticks=[];counts=Counter();distances=0
    ranks={s:i for i,s in enumerate(A)}
    def undeclared(a,y):
        for i,j in it.combinations(range(4,4+n),2):
            if a[i]&y[j]!=a[j]&y[i]:return True
        return False
    for i,(actor,rec) in enumerate(ops,1):
        assert actor!=rec
        a=A[actor];y=A[rec]
        distances+=abs(ranks[actor]-ranks[rec])-1
        hit=(a[0]&y[1])^(a[1]&y[0])^(a[2]&y[3])^(a[3]&y[2])
        if undeclared(a,y):
            assert (actor,rec)==('left','right')
            for j in range(n):assert a[j+4]==col(0,j) and y[j+4]==col(1,j)
            assert hit==(full if mode=='inverse' else 0)
            contact.append(i)
            hit^=b
        z=A[rec]=tuple(t^(c&hit) for c,t in zip(a,y))
        counts[rec]=max(counts[rec],cardinality(z,full))
        k=0
        while hit:
            if k==len(ticks):ticks.append(0)
            ticks[k],hit=ticks[k]^hit,ticks[k]&hit
            k+=1
    assert len(contact)==1 and A==expect
    assert max(counts.values())==counts['right']==2*d
    assert counts['left']==d
    assert all(z<=3 for s,z in counts.items() if s not in ('left','right','reply'))
    hist=Counter(sum(((x>>i)&1)<<j for j,x in enumerate(ticks)) for i in range(size))
    sha=hashlib.sha256(json.dumps(ops,separators=(',',':')).encode()).hexdigest()
    print(n,mode,'trials',size,'turns',len(ops),'contact',contact,'peak',max(counts.values()),
          'silent',len(ops)-max(hist),len(ops)-min(hist),flush=True)
    return dict(rank=n,mode=mode,trials=size,turns=len(ops),contact=contact[0],slots=len(A),profileBits=n+4,
        scratch=n-1,issuedAddressBits=2*((len(A)-1).bit_length())*len(ops),
        idleMin=len(ops)-max(hist),idleMax=len(ops)-min(hist),peaks=counts,
        interveningSlots=distances,naiveRoundTripAdjacentSwaps=2*distances,
        scheduleSHA256=sha,hits=dict(sorted(hist.items())))
if __name__=='__main__':
    z=[audit(n,mode) for n in [4,6] for mode in ['double','direct','inverse']]
    Path('ranges.json').write_text(json.dumps(z,indent=2)+'\n')
