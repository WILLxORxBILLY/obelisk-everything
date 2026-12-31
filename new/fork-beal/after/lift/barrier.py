"""Report 15. Exact finite controls for triangular quadratic unions.
All large-arity sizes are derived from the same printed circuit schedule.
"""
from pathlib import Path
import sys, json, math
from functools import lru_cache
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'packets'))
from quadratic import Bank, evaluate, parse, source
from examples import sizes

def compile_half(h,s):
    assert h>=s and s%2
    B=Bank(h)
    g=B.gate
    # At each position j test all possible remaining budgets j=0..s//2.
    old=[h+1]*(s//2+1)
    for bit in reversed(range(h-s,h)):
        old=[B.either(g(g(bit),u),g(bit,old[j-1] if j else h))
             for j,u in enumerate(old)]
    out=old[-1]
    for bit in range(h-s):
        out=g(out,g(bit))
    return B,out

def ceil_root(s):
    a,b=0,s*s
    while a+1<b:
        mid=(a+b)//2
        if mid**3<s**4:a=mid
        else:b=mid
    return b

def scale(u):
    s=20*u+1
    n=ceil_root(s)
    assert s**4<=n**3<(s+1)**4
    k=s
    h=2*((n-k-2)//2)
    assert h>=s
    V=sum(math.comb(s,i) for i in range(8*u+1))
    lower=((V<<u)+(1<<s)-1)>>s
    assert lower*2*(20*u+1)*(2**27*3**12)**u >= (5**20)**u
    cells=s*(s//2+1)
    a,t=3*cells+h-s,4*cells+h-s
    marker=sizes(h,a,t)
    ext=sizes(n,a+n-h+1,t+n-h)
    return dict(u=u,s=s,n=n,k=k,h=h,A=ext['A'],T=ext['T'],H=ext['H'],
                c=marker['c'],L=marker['L'],V=str(V),lower=lower,
                forceAtLeast=max(2,lower))

def actual(z):
    n,h,s=z['n'],z['h'],z['s']
    B,out=compile_half(h,s)
    xs=[0,(1<<(s//2))-1,(1<<(s//2+1))-1,1<<s,(1<<h)-1]
    fixtures=[(list(map(int,format(x,'0%db'%h))),int(x<1<<s and x.bit_count()<=s//2))
              for x in xs]
    enc=B.encode(out,fixtures)
    src=source(B,out,n-h)
    assert (z['A'],z['T'],z['H'],z['c'],z['L'])==(src['A'],src['T'],src['H'],enc['c'],enc['L'])
    N,ops,(on,w)=parse(src['raw'],False)
    for x,v in fixtures:
        replies=[]
        for bit in (0,1):
            tap=x+[bit]*(n-h)
            assert evaluate(N,ops,on,tap)==1
            replies.append(evaluate(N,ops,w,tap))
        assert replies==[v,0]
    print('G1 source, CNF, mixed and pure blocks',s,n,src['H'],enc['L'])
    return dict(n=n,k=s,h=h,G1=src,marker=enc)

def five():
    # Interpolation words for all 32 cells. Bit m encodes the weight of the
    # m-th coordinate of the unisolvent lower half in the evaluation at x.
    J=[i for i in range(32) if i.bit_count()<=2]
    v=[sum((sum(j&x==j and i&j==i for j in J)%2)<<k for k,i in enumerate(J))
       for x in range(32)]
    assert [v[x] for x in J]==[1<<i for i in range(16)]
    outside=[v[x] for x in range(32) if x not in J]
    feasible=[S for S in range(1<<16) if all(w&~S for w in outside)]
    splits=[S for S in feasible if all(w&S for w in outside)]
    S=next(j for j in splits if j.bit_count()==8)
    cells=[1 if not x&~S else 2 if not x&S else 0 for x in v]
    assert all((m>0)==(x in J) for x,m in enumerate(cells))
    assert len(feasible)==60393 and len(splits)==55250
    largest=max(s.bit_count() for s in feasible)
    assert largest==14
    print('five-bit unmasked quadratic subsets, bipartitions, largest',len(feasible),len(splits),largest)
    return dict(basis=J,rows=v,mask=S,cells=cells,feasible=len(feasible),
                splits=len(splits),largest=largest)

def orbits():
    # Distinct images of a Hamming ball under every binary prefix-tree
    # automorphism. Automorphisms acting only within the ball disappear.
    @lru_cache(None)
    def images(n,t):
        if t<0:return [()]
        if t>=n:return [tuple(range(1<<n))]
        a,b=images(n-1,t),images(n-1,t-1)
        return [l+tuple(x+(1<<(n-1)) for x in r)
                for p,q in ((a,b),(b,a)) for l in p for r in q]
    J=[i for i in range(32) if i.bit_count()<=2]
    rows=[sum((j&x==j)<<k for k,j in enumerate(J)) for x in range(32)]
    def extend(piv,xs):
        for x in xs:
            a=rows[x]
            while a:
                i=a.bit_length()-1
                if not piv[i]:
                    piv[i]=a
                    break
                a^=piv[i]
            assert a
        return piv
    left=images(4,2)
    right=[tuple(x+16 for x in w) for w in images(4,1)]
    assert len(left)==len(right)==512 and len(set(left))==len(set(right))==512
    for l in left:
        piv=extend([0]*16,l)
        for r in right:extend(piv.copy(),r)
    # The opposite first order follows by exchanging halves, an affine
    # involution preserving the degree-two space.
    tested=len(left)*len(right)
    print('five-bit triangular ball images, tested before first-bit symmetry',2*tested,tested)
    return dict(images=2*tested,tested=tested,rank=16)

def predict():
    # Finite existence control. Uses a table of the actual marks only here.
    marks=[65535,61439,58937,53977,53121,52163,41411,38944,36735,
           30763,25651,19233,17535,9124,22]
    assert len(set(marks))==len(marks)<16
    counts={}
    for x in marks:
        for i in range(16):
            step=x>>(15-i)
            counts.setdefault((i,step>>1),[0,0])[step&1]+=1
    def move(x):
        y=0
        for i in range(16):
            step=x>>(15-i)
            a,b=counts.get((i,step>>1),(0,0))
            y=2*y+((step&1)^(a<b))
        return y
    def covered(x):return any((x>>(4*j))%16==0 for j in range(4))
    all_points=list(map(move,range(1<<16)))
    assert len(set(all_points))==1<<16
    ys=[move(x) for x in marks]
    assert max(y.bit_count() for y in ys)==3
    assert all(covered(y) for y in ys)
    volume=sum(map(covered,all_points))
    assert volume==65536-15**4
    fail=sum(not covered(x) for x in marks)
    assert fail>0
    print('oracle count control, pre-mask misses, transformed misses, true volume, linear upper',fail,0,volume,16384)
    return dict(h=16,k=4,q=4,raw=marks,images=ys,misses=fail,union=volume,budget=16384)

def saturated():
    checks=0
    # Three-bit F, three ignored bits, two initial tag bits, slack up to 7.
    for F in range(256):
        positives=sum((F>>x)&1 for x in range(8))
        for slack in range(8):
            for overshoot in range(slack+1):
                assert (8*positives+overshoot)//8==F.bit_count()
                checks+=1
    assert (8*3+8)//8==4
    print('tight-count reconstruction and one-unit boundary reversal',checks)
    return dict(checks=checks,repeat=8,firstAmbiguous=8)

if __name__=='__main__':
    scales=[scale(u) for u in [1,2,4,8,12,16,24,32,48,64,96,128]]
    print('s, exact terms lower',[(z['s'],z['forceAtLeast']) for z in scales])
    doc=dict(scales=scales,example=actual(scales[0]),tiny=five(),orbits=orbits(),
             prediction=predict(),saturated=saturated())
    s=json.dumps(doc,separators=(',',':'))+'\n'
    path=root/'barrier.json'
    if '--write' in sys.argv:path.write_text(s)
    assert s==path.read_text()
    print('PASS',len(s),'bytes')
