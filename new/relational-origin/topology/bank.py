"""The rank-eight interface. Bits 0..3 and 4..7 are paired across halves."""
from tours import parent,physical,board,arm,cycles,service,edge
from itertools import product
from collections import Counter

def Q(x):return ((x&15)&(x>>4)).bit_count()&1
def B(x,y):return Q(x)^Q(y)^Q(x^y)
def turn(a,x):return x^(a if B(a,x) else 0)
def mul(a,b):
    v=0
    while b:
        if b&1:v^=a
        b>>=1
        a<<=1
        if a&64:a^=67
    return v
def receipt(i,a):
    y=a>>4
    return y^(mul(i,y)<<4)
def alternatives():
    lookup={0:0}
    actors=[a for a in range(256) if Q(a)]
    for i in range(1,64):
        for a in actors:
            r=receipt(i,a)
            assert 0<r<1024 and lookup.setdefault(r,i)==i
    return lookup
abc=(17,35,50)
def who(v,b,n=6):
    S=physical(v,n)
    return abc[S[arm(v,b,n)]]
def site(v,b):
    k=max(v,b)
    return k if parent(k)==min(v,b) else 0
def start():
    return [abc[physical(k,6)[arm(k,parent(k),6)+1]] for k in range(1,64)]
def contact(s,v,b):
    k=site(v,b)
    t=s[:]
    if k:t[k-1]=turn(who(v,b),s[k-1])
    D=[u^w for u,w in zip(s,t)]
    R=0
    for i,a in enumerate(D):R^=receipt(i+1,a)
    assert sum(map(bool,D))==bool(k)
    return t,R
def gauge():
    # Isometry to the adjacent-pair chart in Blueprint, with its charge Q6+s+st.
    # There (e+f, f) is hyperbolic (both singular). Send the last x,y to it.
    def phi(x):
        return sum((((x>>k)&1)+2*((x>>(4+k))&1))<<(2*k) for k in range(3)) ^ \
               (192 if x&8 else 0) ^ (128 if x&128 else 0)
    def q(u):return ((u & (u>>1)&85).bit_count() ^ (u>>6))&1
    assert len({phi(u) for u in range(256)})==256
    for x in range(256):
        assert q(phi(x))==Q(x)
        for y in range(256):assert phi(x^y)==phi(x)^phi(y)
    print('Blueprint geometry chart | 256 charges and 65536 additive pairs')
def complement(n):
    R=board(n)
    comp=2**n-1
    mismatches=sum(R[v^comp,a^comp]!=(t^comp) for (v,a),t in R.items())
    assert mismatches>0
    for i in range(1<<n):
        X=physical(i,n)
        # First bit from anchor color 2. Consecutive bits agree iff ends differ.
        h=int(X[1]!=2)
        for j in range(n-1):
            h=(h<<1)|((h&1)^int(X[j]==X[j+2]))
        assert h==i
        assert physical(comp^i,n)==[(-v)%3 for v in X]
    print('n',n,'calibration mismatches in table',mismatches)
def run():
    assert not any(B(a,a) for a in abc)
    assert all(Q(a) and B(a,b)==(a!=b) and (a==b or a^b in abc) for a in abc for b in abc)
    gauge()
    lookup=alternatives()
    assert len(lookup)==946
    assert all(len({mul(x,a) for x in range(64)})==64 for a in range(1,64))
    actors=[a for a in range(256) if Q(a)]
    planes=[(a,b) for a,b in product(actors,repeat=2) if B(a,b)]
    for i in range(3):
        assert {t[i] for a,b in planes for t in [(a,b,a^b)]}==set(actors)
    assert len(planes)==6720
    assert all(any(Q(a^h) for a in actors) for h in range(1,256))
    print('120 actors | 6720 ordered embeddings | all 7560 site-actor inputs | 945 successes plus zero')
    print('Each nonzero image has multiplicity 8. All 255 nonzero shifts collide on actor data.')
    for n in range(3,9):complement(n)
    M=board(6)
    s=start();z=s[:];hits=Counter();fold=0
    [orbit]=cycles(service(M))
    for a,v in orbit:
        b=M[v,a]
        t,r=contact(s,v,b)
        k=site(v,b)
        assert lookup[r]==k
        if k:
            assert who(v,b)==who(b,v)
            assert turn(who(v,b),t[k-1])==s[k-1]
        assert contact(t,b,v)==(s,r)
        hits[k]+=1
        fold^=r;s=t
    assert fold==0 and s==z and hits[0]==98 and all(hits[i]==2 for i in range(1,64))
    print('224 moves | 126 effective contacts, 98 silent windows | each site twice | total XOR zero')
    # Every step has a known actor at a fixed named site in this instance.
    # Per-site one chosen y bit times the site label suffices in that restricted population.
    for i in range(1,64):
        a=who(i,parent(i))
        assert Q(a)
        pivot=(a>>4)&-(a>>4)
        assert (i if (a>>4)&pivot else 0)==i
    assert receipt(1,17)==receipt(1,19)!=0 and Q(19)
    # A two-site input can alias a singleton without zero corruption.
    assert receipt(1,17)^receipt(2,35)==receipt(3,50)
    print('Collision | (1,17) and (1,19) share one code | (1,17) XOR (2,35) imitates (3,50)')
if __name__=='__main__':run()
