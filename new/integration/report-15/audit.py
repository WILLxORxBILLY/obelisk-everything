"""Separate, integer-only evaluation of all selector paths and all 63 destinations."""
from panel import *
def apply(mask,actor):
    return turn(actor,mask)^mask
def probe(delta,k):
    z=apply(delta,4**k)
    return z if k==3 else turn(64^(2*4**k),z)^turn(2*4**k,z)
def routed(i,a):
    bits=[probe(a,j) for j in range(4)]
    first=[]
    for x in bits:
        first.append(x^apply(turn(192,reduce(xor,first,0)),x))
    base=reduce(xor,[apply(j,128^(4**k))^turn(192,j) for k,j in enumerate(first)])
    af=turn(192,apply(a,64))
    actual=[apply(s,a^af^128)^turn(192,s)^apply(s,af) for s in (0,64)]
    assert actual==[0,a] and B(base,a)
    v=turn(a,base)
    assert v^base==a and turn(a,v)==base
    w=[probe(v^base,k) for k in range(4)]
    return reduce(xor,[code(i,1<<k) for k,c in enumerate(w) if c],0)
def audit():
    tags=installation()
    for a in range(256):
        assert all(probe(a,k)==64*((a>>(2*k+1))&1) for k in range(4))
    counts=[0]*64
    for i in sites:
        for a in actors:
            counts[i]+=sum(B(a,z) for z in range(256))
            assert routed(i,a)==receipt(i,a)
    assert sum(counts)==967680
    # The monitored letter and its inverse give the same before/after delta.
    assert turn(3,1)==2 and turn(3,2)==1 and receipt(1,3)==receipt(1,7)
    assert code(1,1)^code(2,2)==code(3,3)
    for k in [1,2,4,8,16]:
        assert sum(math.comb(63,j)*math.comb(k,j) for j in range(k+1))==math.comb(63+k,k)
    print('All 256 projected deltas, 7560 gated actors, 967680 effective recipient trials, cancellation and fusion')
def cycles(m):
    # Known phase. A common zero and private ages with five borrowed tail points.
    for i in range(m):
        nodes=[(0,-1)]+[(j,i) for j in range(1,37)]+[(j,(i+1)%m) for j in range(1,6)]
        assert len(set(nodes))==42
        assert all(p%6==j%6 for j,(p,k) in enumerate(nodes))
        assert all(k==i for p,k in nodes[1:37])
    # Unknown phase. Each letter permutes (phase,empty) and (phase,i,1..36).
    assert len({((p+1)%6,(j+1)%37) for p in range(6) for j in range(37)})==6*37
    for exponents in [(0,1,3),(2,4,5,6)]:
        diff=Counter((i-j)%7 for i in exponents for j in exponents)
        assert len(set(diff[j] for j in range(1,7)))==1 and diff[0]-diff[1]==2
    print('63 private-step permutations, six unknown starts, exact 3- and 4-frequency controls')
def table():
    rows=[]
    for t in range(1,65):
        vals=[sum(math.comb(63,k)*a**k for k in range(min(t,63)+1)) for a in (1,15)]
        vals.extend([math.comb(63+t,t),64**t,(64**(t+1)-1)//63])
        rows.append(dict(t=t,counts=list(map(str,vals)),bits=[(x-1).bit_length() for x in vals]))
    assert rows[1]['counts'][:3]==['2017','440371','2080']
    save('history',rows)
if __name__=='__main__':audit();cycles(63);table()

def repeat_endpoint():
    from fractions import Fraction as F
    for t in range(1,37):
        for m in (2,3,64):
            r=F(1,10)**t
            s=(m-1-(m-2)*r)/(m-1+r)
            assert s==1-r+r*(1-s)/(m-1)
            assert s==(m-1)*(1-r)/(m-1+r)+r/(m-1+r)
            seen=set()
            for i in range(1,m):
                chain=[0]+list(range(1+t*(i-1),1+t*i))
                perm=dict(zip(chain,chain[1:]+chain[:1]))
                assert set(perm)==set(perm.values())
                x=0
                for _ in range(t):
                    x=perm[x]
                    assert x not in seen and 1+(x-1)//t==i
                    seen.add(x)
            assert len(seen)==(m-1)*t and 0 not in seen
    for i in range(1,64):
        c=[0]+[v for v in range(1,8) if v!=i][:5]+[i]
        assert len(set(c))==7 and c[6]==i
    assert F(99,100)**6>F(9,10) and 1+6*63==379
    print('108 repeated-contact endpoint controls and 63 common-blank six-step permutations')
if __name__=='__main__':repeat_endpoint()
