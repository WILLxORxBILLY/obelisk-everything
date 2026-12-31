"""All permutations, both banks. Use the actual three turns on each lane."""
import sys,json
from pathlib import Path
from itertools import permutations
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
def mask(f,x):return sum(hit(v,x)<<i for i,v in enumerate(f))
def pair(f,x,y):
    # Balanced difference of raw lanes. Omitting the middle turn gives identity there.
    return [[turn(w,turn(x,turn(v,y))) ^ turn(w,turn(v,y)) for w in f] for v in f]
def diag(f,x):
    return pair(f,x,x),echo(f,x,x)
def take(p,A):return xor(row[j]for row,j in zip(A,p))
def run(f):
    echo0=echo(f,16,32)
    T=pair(f,16,32)
    C,H=diag(f,inv[12])
    full=[diag(f,inv[x]) for x in (170,204,240)]
    R=[inv[5],inv[9]]
    assert len({tuple(hit(v,inv[x]) for x in (170,204,240))for v in f})==8
    summary=Counter()
    out=Counter()
    for p in permutations(range(8)):
        w=take(p,T)
        bad=hit(w,64)!=int(f==U)
        delta=take(p,C)^H
        d=xor(f[j]for i,j in enumerate(p) if (12>>j&1) and not (12>>i&1))
        assert delta==d
        accept=not any(hit(z,delta)for z in R)
        assert accept==(delta==0)
        assert not accept or w==echo0
        ok=all(take(p,M)==z for M,z in full)
        assert ok==(p==tuple(range(8)))
        out[w]+=1
        summary.update({'wrong_bit':bad,'passes_pair':accept,'passes_full':ok})
    return dict(summary,outputs=dict(out))
if __name__=='__main__':
    result={}
    for i,j in combinations(range(4),2):
        r=U.copy()
        r[i],r[j]=r[j],r[i]
        assert hit(64,echo(U,16,32,r))==0
        assert hit(U[i],U[j])==int(i+j!=3)
    assert echo(U,16,32,[U[i]for i in (0,1,3,2,4,5,6,7)])==97
    for s in range(16):
        assert any(((s>>i^s>>j)&1)==0 and not ((s>>i)&1 and hit(U[i],U[j]))
                   for i,j in combinations(range(4),2))
    for name,f in zip(['E','U'],[E,U]):
        result[name]=run(f)
    for p,w in [([1,0,2,3,4,5,6,7],109),([2,1,0,4,3,5,6,7],97)]:
        r=[U[i]for i in p]
        assert echo(U,16,32,r)^echo(U,0,32,r)==w
        result[str(p)]=[echo(U,16,32,r),echo(U,0,32,r),w]
    assert mask(U,16)&mask(U,32)==12 and mask(U,16)&mask(U,64)==10
    # Identity and single/double swaps suffice to disprove every one-scalar mask/reader.
    P,T=12,10
    pairs=list(combinations(range(8),2))
    def sw(x,i,j):return x^(((x>>i^x>>j)&1)*((1<<i)|(1<<j)))
    def bad(x):return (x&T).bit_count()%2==0
    survives=[]
    for s in range(256):
        misses={s&~sw(s,*a)for a in pairs if bad(sw(P,*a))}
        if 0 not in misses:survives.append(s)
        misses.update(s&~sw(sw(s,*a),*b)for a,b in product(pairs,repeat=2)if bad(sw(sw(P,*a),*b)))
        assert all(any((r&m).bit_count()%2==0 for m in misses)for r in range(256))
    result['masks_after_transpositions']=survives
    result['launch_readers']=[inv[i]for i in [12,5,9,170,204,240]]
    print(json.dumps(result,indent=2))
