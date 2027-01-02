"""Recover the two-sided vulnerable axis and price its perturbation through the actual permutation."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from fractions import Fraction as Q
from math import isqrt
route=json.loads(Path('sharp/data/routes.json').read_text())['transient']
assert sorted(route)==list(range(256))
assert all((u<16)==(i%16==15) for i,u in enumerate(route))
for chart in 'EU':
    src=Path('sharp/data/Boundary'+chart+'.obl').read_text()+'''
read alt = other(first,other(seam,joiner))
read diff = other(left,alt)
read ralt = other(second,joiner)
read rdiff = other(right,ralt)
prove covers(diff,rdiff)
prove covers(diff,seam)
prove covers(seam,diff)
prove force(diff,1,left,"free")
refute covers([diff,active],left)
'''
    t=test('Flip'+chart,src)
    def address(k,p):return sum(t[k+str(j)][p]<<j for j in range(4))
    change=set()
    for p,q in enumerate(t['diff']):
        i,a=address('v',p),address('s',p)
        assert q==t['rdiff'][p]==t['seam'][p]
        if q:change.add(a)
        if t['active'][p]:
            assert (route[16*i+a]%16)//6==t['right'][p]
            assert (route[16*(i^8)+a]%16)//6==t['ralt'][p]
    assert len(change)==1
    y,=change
    assert y==10
    print(chart,'active address with changed route',y)
save('flip',receipts)
# Actual supports and capacities of the original machine, including unused levels.
def rows(e,a,j):
    c=2-6*e
    p,q=(a,c) if j==0 else (c,a)
    return [[(6-p)/5]*5+[Q(0)]*5+[p]+[Q(0)]*5,
            [Q(0)]*5+[(6-q)/5]*5+[q]+[Q(0)]*5,
            [Q(0)]*10+[5*e-1]+[1-e]*5]
def root(x,high=False):
    s=10**55
    a=isqrt(x.numerator*s*s//x.denominator)
    return Q(a+int(high and Q(a*a,s*s)!=x),s)
def check(e,a):
    z=2-6*e
    family=[rows(e,a,j) for j in (0,1)]
    for arm in family:
        assert [sum(r) for r in arm]==[6,6,4]
        assert all(min(col)>=0 and abs(sum(col)-1)<=e for col in zip(*arm))
    for s in (0,1):
        # First program is assigned to low-half labels, which send y to Q.
        out=[Q(0)]*3
        for idx,u in enumerate(route):
            i,b=divmod(idx,16)
            out[min(2,(u%16)//6)]+=family[i//8][s][b]/96
        assert out[s]==1-a/12 and out[1-s]==a/12 and out[2]==0
        def F(upper):return sum(root(r*t,upper) for r,t in zip(family[0][s],family[1][s]))/6
        if a:
            lo=F(False)-root(1-z/6,True)
            hi=F(True)-root(1-z/6)
            assert hi>=lo>0
            assert 1-Q(1,1000)<a*z/(36*hi**2)<=a*z/(36*lo**2)<1+Q(1,1000)
        else:
            assert F(False)<=root(1-z/6,True) and F(True)>=root(1-z/6)
for e in [Q(1,5),Q(21,100),Q(23,100),Q(24999,100000)]:
    for a in [Q(0),Q(1,10**8),Q(1,10**16),Q(1,10**40)]:check(e,a)
    print(e,'both sector flips a/12, bias, normalized gap within 1/1000 of one PASS')
# All forward and backward rank sums compatible with the coarse growth rules.
def follow(k,l):
    for p in range(1,16):
        for q in range(1,17-p):
            if p<min(6,k+1) or q<min(6,l+1):continue
            if k+l>=13 and p+q<=k+l and (k+l!=16 or (p,q)!=(8,8)):continue
            yield p,q
pairs={(i,j) for i in range(1,16) for j in range(1,17-i)}
def advance(R,n):
    for _ in range(n):R={v for k,l in R for v in follow(k,l)}
    return R
mature=advance(pairs,5)
assert min(min(v) for v in mature)==6
assert [(k,l) for k,l in sorted(mature) if (6,6) in set(follow(k,l))]==[(6,6)]
assert advance({(k,l) for k,l in mature if k+l>12},4)=={(8,8)}
assert set(follow(8,8))=={(8,8)}
print('all coarse rank paths force the matching alternatives PASS')
