"""Cross-pattern counts, exact sign tensors and identical birth traces."""
from itertools import product
from csv import DictReader
from collections import Counter
from pathlib import Path
from hashlib import sha256
import json
def bit(u,v):
    return (u&v).bit_count()%2
def signed(m):
    # p q r s, same four distinct grades in the two products.
    M=[(m>>i)&1 for i in (3,2,1,0)]
    for a,b,c,d in product([-1,1],repeat=4):
        uv=[a*c,a*d,b*c,b*d]
        vu=[x*(-1)**e for x,e in zip(uv,M)]
        assert (uv==vu)==(m==0) and (uv==[-v for v in vu])==(m==15)
        assert sum((v-u)**2 for v,u in zip(uv,vu))==4*m.bit_count()
    return M[0]*M[3]^M[1]*M[2]
def run(b,w,L):
    q=1<<len(b)
    V=range(1,q)
    row=[sum(bit(v,x)<<i for i,v in enumerate(b)) for x in range(q)]
    def B(i,j):return bit(row[i],j)
    assert row[w]==51 and len(set(row))==q and bit(L,w)
    edges=[(i,j) for i in V for j in V if B(i,j)]
    def matrix(i,j,u,v):
        return B(i,u)*8+B(i,v)*4+B(j,u)*2+B(j,v)
    active={int(x['X'+str(len(b))]) for x in DictReader(open('../marked/packet.csv')) if x['name']=='286'}-{0}
    orig=len(active)
    while True:
        after=active|{a^b for a,b in edges if a in active and b in active}
        if active==after:break
        active=after
    assert active==set(V)
    print('packet taps',orig,'nonzero, positive closure',len(after))
    (i,j)=edges[0]
    def independent(u,v):return u not in (i,j,i^j) and v not in (i,j,i^j) and u^v not in (i,j,i^j)
    observed=Counter(matrix(i,j,u,v) for u,v in edges if independent(u,v))
    T=q//8
    counts=[(2*T-1)*(T-2*signed(m)) for m in range(16)]
    assert counts==[observed[m] for m in range(16)]
    # All possible first and second ordered parents at fixed total.
    Y=[x for x in V if x!=w and not B(w,x)]
    groups={y:[a for a in V if B(a,w) and B(a,y)] for y in Y}
    ok={(a,a^y) for y in Y for a in groups[y]}
    assert len(ok)==(q//2-2)*(q//4)
    fixed=[e for e in edges if e not in ok]
    assert all((B(w,u)==B(w,v)==1 and w!=u^v)==((u,v) in ok) for u,v in edges)
    witness=[]
    for y in Y:
        t=y^w
        choices={p:[r for r in groups[t] if not B(p,r)] for p in groups[y]}
        assert set(map(len,choices.values()))=={T}
        assert set(Counter(r for v in choices.values() for r in v).values())=={T}
        matched={}
        def augment(p,seen):
            for r in choices[p]:
                if r in seen:continue
                seen.add(r)
                if r not in matched or augment(matched[r],seen):
                    matched[r]=p
                    return True
            return False
        assert all(augment(p,set()) for p in groups[y])
        # Complementary pairs in each right fibre admit independent switches.
        assert len({min(r,r^y) for r in matched})==q//8
        assert all((r^y) in matched and matched[r^y]!=p for r,p in matched.items())
        for r,p in sorted(matched.items()):
            z=(p,p^y,r,r^t)
            z1=(p,p^y,r^y,r^t^y)
            assert matrix(*z)==0 and matrix(*z1)==15
            witness.append((y,*z))
    def period(mode):
        unused=fixed*2
        a=[]
        for y,i,j,u,v in witness:
            f=(mode>>(y-1))&1
            if f:u,v=u^y,v^y
            a.extend([(i,j),(u,v),unused.pop()])
        a+=unused
        assert len(a)==len(edges)*2 and Counter(a)==Counter({e:2 for e in edges})
        tags=Counter()
        for k,(i,j) in enumerate(a):
            u,v=a[(k+1)%len(a)]
            if i^j^u^v==w and matrix(i,j,u,v) in (0,15):
                y=i^j
                assert k%3==0 and k//3<len(witness)
                assert y in Y and matrix(i,j,u,v)==15*((mode>>(y-1))&1)
                tags[bit(L,y),matrix(i,j,u,v)//15]+=1
        assert sum(tags.values())==len(ok)
        return bytes(i^j for i,j in a),tags
    trace,z=period(0)
    other,o=period((1<<q)-1)
    third,d=period(sum(1<<(y-1) for y in Y if bit(L,y)))
    assert trace==other==third and Counter(trace)==Counter({y:q for y in V})
    assert all(t==Counter({(0,a):len(ok)//2,(1,b):len(ok)//2}) for t,a,b in [(z,0,0),(o,1,1),(d,0,1)])
    digest=sha256(trace).hexdigest()
    print('rank',len(b),'all cross per edge',counts,'volume completions',T)
    print('eligible',len(ok),'contacts',len(trace),'label and sign',z,o,d)
    print('same XOR trace',digest)
    assert all(len(groups[y])==q//4 for y in Y)
    return dict(count=counts,labels=Y,L=L,w=w,positiveContacts=len(edges),sha=digest,
                # Short extract. The complete ordered matching regenerates deterministically.
                sample=[next(z for z in witness if z[0]==y) for y in Y])
assert __debug__
data={6:run([36,20,11,4,2,1],51,1),8:run([22,41,73,134,97,146,148,104],204,4)}
Path('charge.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
