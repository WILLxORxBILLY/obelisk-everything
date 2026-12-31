"""Direct evidence for the two independent obstructions, and hidden mixers."""
from itertools import combinations,product,permutations
from collections import Counter
from functools import reduce
from operator import xor
import json
from pathlib import Path
from price import P

def mix(m):
    # Number of distinct irredundant families in complementary (absence) coordinates.
    def ok(F):
        for s in F:
            u=0
            for a in F:
                if a!=s and a&s==a:u|=a
            if u==s:return False
        return True
    out=[]
    for i in range(1,1<<m):
        z=sum(ok(F) for F in combinations(range(1,1<<m),i))
        if not z:break
        out.append(z)
    return out
def central():
    # Independent exhaustive commuting permutation test in dimension 3.
    bits=range(8)
    seen=set()
    for f in permutations(bits):
        if f==tuple(bits):continue
        seen.add(sum(1<<x for x in bits if all(f[x&y]==x&f[y] for y in bits)))
    for masks in range(256):
        signatures=[sum(1<<x for x in bits if masks>>x&1 and x>>j&1) for j in range(3)]
        free=True
        for j,s in enumerate(signatures):
            cap=masks
            for k,t in enumerate(signatures):
                if k!=j and t&s==s:cap&=t
            free &= cap!=s
        assert free==all(masks&c!=masks for c in seen)
    return [mix(m) for m in range(1,5)]
def issue():
    axes=[1<<i for i in range(6)];S=axes+[63]
    pairs=list(combinations(axes,2))
    N=range(64)
    rows=json.loads(Path('scalar/prices.json').read_text())['cases']
    assert len(rows)==52
    def prod(d,x,y):
        # Add the four-block changes to ordinary AND in the ambient chart.
        z=x&y
        for k,I in enumerate(combinations(axes[:5],3)):
            if not d>>k&1:continue
            for a,b,c in permutations(I+(32,),3):
                if x&a and y&b:z^=c
        return z
    records={}
    for case in rows:
        d=case['d']; y=3
        def q(x):
            a=prod(d,x,y)
            return P((prod(d,x,a)^a)&12)
        w=[q(x) for x in N]
        e=[i for i,(a,b) in enumerate(pairs) if w[a+b]]
        assert w==[sum(int(x&pairs[i][0]!=0 and x&pairs[i][1]!=0) for i in e)%2 for x in N]
        assert all(w[i]==0 for i in S)
        assert (not any(w))==(case['frame'] is not None)
        assert bool(w[7] or w[21])==any(w)
        records[d]=dict(face=case['side'],terms=[pairs[i] for i in e],weights=sum(w),panel=[w[7],w[21]])
    # Count contractions by the induced colour partition of the six axes.
    cuts=[a for a in N if a.bit_count()==3]
    good=[]
    for y,z in product(N,repeat=2):
        x=[(int(y&i>0),int(z&i>0)) for i in axes]
        def on(a):
            # Are there two linearly independent differences, one on each triple?
            def dif(a):
                w=[t+2*u for i,(t,u) in zip(axes,x) if a&i]
                return {p^q for p,q in combinations(w,2)}-{0}
            v,r=dif(a),dif(63^a)
            return v and r and len(v|r)>1
        flag=all(on(a) for a in cuts)
        assert flag==(sorted(Counter(x).values())==[2,2,2])
        if flag:good.append([y,z])
    assert len(good)==360
    b={sum(P(h&v)<<i for i,v in enumerate(S)) for h in N}
    assert b=={s for s in range(128) if P(s)==0}
    for i in range(7):
        assert len({w&~(1<<i) for w in b})==64
    return records
if __name__=='__main__':
    c=central();d=issue()
    W=Counter(x['weights'] for x in d.values())
    print('Contraction 3,12. False weights and frame zeros',W,'360 separating readers. All 128 patch words.')
    print('Signature families by rows and number of coordinates',c)
    assert list(map(len,c))==[1,2,4,7]
    Path('joint.json').write_text(json.dumps(dict(mix=c,phase=d),separators=(',',':'))+'\n')
