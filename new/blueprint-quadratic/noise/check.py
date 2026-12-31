"""Replay with python3 -B check.py. No generated files or network access."""
from pathlib import Path
import sys
import random
from fractions import Fraction
from itertools import combinations
from math import comb
from rows import code,channel,encode_matrix,decode_matrix,block,bit

sys.path.insert(0,str(Path(__file__).resolve().parent.parent))
from algebra import acquire,axes,dot

rng=random.Random(183681)
def mutate(data,errors):
    out=[list(row) for row in data]
    for x in errors:
        i,j=divmod(x,len(out))
        out[i][j]^=1
    return out

def check_short():
    total=0
    for k in range(1,13):
        c=code(k)
        assert all(m>0 for m in c.masks)
        assert min(sum(c.encode(a)) for a in range(1,1<<k))==3
        for a in range(1<<k):
            v=list(c.encode(a))
            v[a%c.length]^=1
            assert c.decode(v)==a
            total+=1
    c=code(2)
    M=[2,1]
    data=encode_matrix(c,M)
    assert data==[tuple(bit(j&(((i&1)<<1)|(i>>1))) for j in c.masks) for i in c.masks]
    count=0
    for d in range(c.matrix_radius+1):
        for errors in combinations(range(c.length**2),d):
            assert decode_matrix(c,mutate(data,errors))==M
            count+=1
    # Two messages at distance nine. Five substitutions can silently cross.
    N=[3,1]
    alt=encode_matrix(c,N)
    gaps=[i*c.length+j for i in range(c.length) for j in range(c.length) if alt[i][j]!=data[i][j]]
    assert len(gaps)==9 and decode_matrix(c,mutate(data,gaps[:5]))==N
    # Indistinguishable valid alternating messages beyond the unrestricted bound.
    a=encode_matrix(c,[0,0])
    b=encode_matrix(c,[2,1])
    assert decode_matrix(c,a)!=decode_matrix(c,b)
    print('Hamming single-error messages',total,'all k=2 matrix corruptions through 4',count,
          'fifth flips can select another general matrix')

def check_long():
    for k in (13,16,17,32,65,129):
        c=code(k)
        q=c.outer
        assert c.length<=16*k and c.distance*10>=c.length
        x=rng.getrandbits(k)
        w=c.encode(x)
        assert all((x&m).bit_count()%2==a for m,a in zip(c.masks,w))
        # Independently encode a polynomial evaluation followed by the inner map.
        poly=[(x>>(i*q.m))&((1<<q.m)-1) for i in range(q.D)]
        assert w==tuple(bit(m&q.F.evaluate(poly,j)) for j in range(q.N) for m in q.inner)
        for pos in (range(c.radius),rng.sample(range(c.length),c.radius)):
            v=list(w)
            for j in pos: v[j]^=1
            assert c.decode(v)==x
        print('RS',k,'dimension',q.D,'m',q.m,'N',c.length,'d>=',c.distance,'row radius',c.radius)
    for k,pad in ((2,21),(6,17),(13,0)):
        c=code(k,pad)
        M=[rng.getrandbits(k) for _ in range(k)]
        data=encode_matrix(c,M)
        for pos in (range(c.matrix_radius),rng.sample(range(c.length**2),c.matrix_radius)):
            assert decode_matrix(c,mutate(data,pos))==M
        print('Full product',k,'N',c.length**2,'matrix radius',c.matrix_radius,'concentrated and scattered passed')

def check_channel():
    p=Fraction(1,20)
    delta=Fraction(1,100)
    for k in (2,4,6,12,13,65):
        c,R=channel(k,k+2,p,delta)
        N=c.length**2
        t=c.matrix_radius+1
        q=sum(comb(R,j)*p**j*(1-p)**(R-j) for j in range(R//2+1,R+1))
        if N<=4096:
            assert comb(N,t)*q**t<=delta/(k+2)**2
        else:
            assert 16*N*q<=c.distance**2 and (1<<t)*delta>=(k+2)**2
        print('p=1/20 delta=1/100',k,'copies',R,'reads',R*N)
    for r in (4,6,8):
        queries=corruptions=0
        def ask(x,y,z):
            nonlocal queries,corruptions
            queries+=1
            b=int(rng.randrange(20)==0)
            corruptions+=b
            return b^sum(dot(f,x)*dot(f,y)*dot(f,z) for f in frame)%2
        for _ in range(64):
            frame=axes(r)
            for _ in range(15):
                t=rng.randrange(1<<r)
                if bit(t)==0:
                    frame=[f^t if dot(f,t) else f for f in frame]
            got=acquire(r,ask,lambda s:rng.randrange(1,(1<<s)-1),block=block(r,p,delta))
            assert got==sorted(frame)
        print('Scalar response model',r,'64 traversals',queries,'reads',corruptions,'flips')

if __name__=='__main__':
    assert __debug__
    check_short()
    check_long()
    check_channel()

def check_certified():
    import certified
    r=6
    F=[14,13,11,7,16,32]
    p=Fraction(1,20)
    delta=Fraction(1,1<<24)
    h,N,R=certified.plan(p,delta)
    def answer(x,y,z):
        return sum(dot(f,x)&dot(f,y)&dot(f,z) for f in F)&1
    queries=0
    def ask(x,y,z):
        nonlocal queries
        queries+=1
        return answer(x,y,z)^int(rng.randrange(20)==0)
    ok,d=certified.check(r,axes(r),ask,rng,N,R)
    assert not ok
    print('Wrong frame validation',d,'mismatches in',N,'triples')
    log=[]
    for i in range(4):
        assert certified.recover(r,ask,rng,p,delta,log)==sorted(F)
    print('Capped restart p=1/20 delta=2^-24 h,N,R',h,N,R,'all attempts',len(log),
          'including preliminary rejection total reads',queries)
    # A clean installation answering as a whole different frame is undetectable.
    def replacement(x,y,z):
        return bit(x&y&z)
    assert certified.recover(r,replacement,rng,p,delta)==axes(r)
    print('Source substitution control accepts the replacement as expected')

if __name__=='__main__':
    check_certified()
