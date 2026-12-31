import sys,random
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from dense import *
from sketch import code,thin
from math import comb

def mmv(a,b,c):return [combine(a,x) for x in b]==c
def equivalent(w,r):
    U=axes(r)
    # Truth control independent of the compiler. Idempotent diagonal
    # and associativity on basis triples imply a Boolean product.
    if gram(trans(w,r))!=U:return False
    M=[[mul(w,x,y) for y in U] for x in U]
    return all(combine(M[i],M[j][k])==combine(M[k],M[i][j])
        for i,j,k in product(range(r),repeat=3))
def audit(r,w,good):
    try:f=compile_table(r,w,gram(w))
    except Reject:assert not good
    else:
        assert good and gram(f)==axes(r)
        assert all(mul(w,x,y)==mul(f,x,y) for x,y in product(axes(r),repeat=2))
    if len(w)>=r:
        try:p=compile_words(r,w,mmv=mmv)
        except Reject:assert not good
        else:assert good and p==f
        if gram(trans(w,r))==axes(r):
            try:q=compile_words(r,w,calibrated=True)
            except Reject:assert not good
            else:assert good and q==f
def rotate(r,rng):
    a=axes(r)
    for _ in range(3*r):
        u=rng.getrandbits(r);u^=u.bit_count()%2
        a=[v^dot(u,v)*u for v in a]
    return a
def main():
    rng=random.Random(8008)
    for r in (2,3,4):
        n=yes=0
        for s in range(1<<(2**r-1)):
            w=list(i+1 for i in bits(s))
            good=equivalent(w,r);n+=1;yes+=good
            audit(r,w,good)
        print('simple lists',r,n,'frames',yes)
    for w in product(range(4),repeat=5):audit(2,list(w),equivalent(w,2))
    print('ordered lists incl zero and repeats r2 m5',4**5)
    for k in range(3,8):
        r=k+2;odd={v for v in range(1<<r) if v.bit_count()%2}
        H=(1<<(r//2))-1
        A={v for v in odd if not dot(v,H)}^set(axes(r))
        B=odd-A
        assert max(len(A),len(B))-r==2**k-r+k%2
        assert all(gram(trans(list(w),r))==axes(r) for w in (A,B))
        assert all(not xor((u&q)==q for u in odd) for q in range(1,1<<r) if q.bit_count()<=k)
        assert xor((u&((1<<(k+1))-1))==(1<<(k+1))-1 for u in odd)
        print('moment order',k,'rank',r,'calibrated sizes',len(A),len(B),'first common cap',max(len(A),len(B))-r)
    for m,b in [(16,2),(27,3)]:
        H,d=code(m,b)
        for k in range(b+1):
            for s in combinations(range(m),k):assert d(xor(H[i] for i in s))==s
        print('decoded subsets',m,b,sum(comb(m,i) for i in range(b+1)))
    for r in (6,16,32,64,128):
        F=rotate(r,rng)
        for t in (0,2,6):
            if t==6:
                w=F[5:]+[combine(F,x) for x in range(32) if x.bit_count() in (3,5)]
            elif t==2:
                w=F+[rng.getrandbits(r)]*2
            else:w=F[:]
            rng.shuffle(w);log={}
            f=compile_table(r,w,gram(w),log)
            assert sorted(f)==sorted(F)
            assert compile_words(r,w,mmv=mmv)==f==compile_words(r,w,calibrated=True)
            print('dense',r,'excess',t,'cover failures kept core',*log.values())
        invalid=[combine(F,x) for x in [1,2,8,11,31,47,52,59]]+F[6:]
        audit(r,invalid,False)
        for _ in range(5):
            w=F.copy();w[0]^=1<<rng.randrange(r)
            audit(r,w,False)
    for n in (1,2):
        yes=0
        for v in range(1<<(3*n*n)):
            A,B,C=[[v>>(n*(a*n+i))&((1<<n)-1) for i in range(n)] for a in range(3)]
            w=orthogonal_instance(A,B,C)
            assert all(x.bit_count()%2 for x in w) and len(basis(w))==9*n
            assert xor(w)==(1<<(9*n))-1
            assert (gram(w)==axes(9*n))==mmv(A,B,C)
            yes+=mmv(A,B,C)
        print('MMV reduction n',n,'cases',v+1,'true',yes)
    # All odd, unit-preserving 4 by 4 inputs, with and without invertibility.
    r=4;U=axes(r);c=15;bad=[[],[]]
    for w in product([x for x in range(16) if x.bit_count()%2],repeat=4):
        if xor(w)!=c:continue
        d=[u^v for u,v in zip(U,gram(w))]
        if any(d):
            bad[0].append(d)
            if len(basis(w))==4:bad[1].append(d)
    for inv,rows in enumerate(bad):
        for l in range(4):
            if any(all(any(combine(d,x) for x in menu) for d in rows)
                   for menu in combinations(range(1,15),l)):break
        assert l==r-2-inv
        print('probe floor',r,'invertible',inv,'rivals',len(rows),'minimum',l)
    # Reproduce the 57 two-return comparison.
    for J in ([36,20,11,4,2,1],[22,41,73,134,97,146,148,104]):
        r=len(J);U=axes(r)
        B=lambda x,y:dot(combine(J,x),y)
        for w in (U,[14,13,11,7]+U[4:]):
            S=xor(v for v in w if B(v,7))
            C=xor(v for v in w if B(v,7)*B(v,39))
            assert B(S,C)==int(w==U)
            print('twin',r,'edges',sum(B(x,y) for x,y in combinations(w,2)),'S C b',S,C,B(S,C))
if __name__=='__main__':main()

def local_cases():
    rng=random.Random(8908)
    for h in (1,3,10,24):
        r=5*h;f=rotate(r,rng)
        w=[combine(f,v<<(5*j)) for j in range(h) for v in range(32) if v.bit_count() in (3,5)]
        w.extend(x for u in [rng.getrandbits(r) for _ in range(h)] for x in (u,u))
        rng.shuffle(w);g=gram(w)
        assert sorted(compile_blocks(r,w,g,6))==sorted(f)
        try:compile_blocks(r,w,g,5)
        except Reject as e:assert str(e)=='local excess'
        else:raise AssertionError()
        print('local budget 6, rank',r,'physical slots',len(w),'cap 5 refused')
    for w in ([3,5],[7,3,1],[1,2,3,4],[1,2,4,7,7]):
        try:f=compile_blocks(3,w,gram(w),6)
        except Reject:assert not equivalent(w,3)
        else:assert equivalent(w,3)
if __name__=='__main__':local_cases()
