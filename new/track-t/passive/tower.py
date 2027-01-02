"""Finite part of the prime power tower argument in TOWER.md."""
from collections import Counter


def isolate(p,a):
    q=p**(a-1)
    e=[pow(i,p**(a-2),q) for i in range(1,p//2+1)]
    counts=[]
    for k in range(1,p):
        D=Counter()
        for i,d in enumerate(e):
            r=k*pow(d,-1,p)%p
            if r%2:r-=p
            z=[r*d%q]
            for j,v in enumerate(e):
                if j!=i:z=[(y+s*p*v)%q for s in (1,-1) for y in z]
            D.update(z)
        counts.append(sum(v==1 for v in D.values()))
    return min(counts)


def residue_rank(p,a):
    # Trace-free differences on the primitive p^a layer.
    n=p**a;h=n//p
    # w^d/(1+w^(2d)), in F2[w]/Phi_n.
    # (1+u) sum_{j odd<n} u^j = sum_{j<n} u^j + 1 at u^n=1.
    def vector(d):
        v=bytearray((n+7)//8)
        for i in range(1,n,2):
            j=d*(2*i+1)%n
            v[j//8]|=1<<(j%8)
        x=int.from_bytes(v,'little')
        hi=x>>(n-h)
        return (x^hi*((2**n-1)//(2**h-1)))
    piv={}
    for d in range(1,h//2+1):
        if d%p==0:continue
        base=vector(d)
        for j in range(1,p):
            u=vector(d+j*h)^base
            while u:
                t=u.bit_length()
                if t not in piv:
                    piv[t]=u
                    break
                u^=piv[t]
    return len(piv)


def verify():
    for p in range(3,60,2):
        if all(p%d for d in range(2,p)):
            assert residue_rank(p,2)==(p-1)**2//2
    print("Layer-two square test passed at odd primes through 59")
    for p,A in [(3,2),(5,3),(7,3),(11,4),(13,4),(17,4),(19,4)]:
        assert pow(2,p-1,p*p)!=1
        witness=isolate(p,A)
        assert witness>0
        ranks=[residue_rank(p,a) for a in range(2,A)]
        assert ranks==[p**(a-2)*(p-1)**2//2 for a in range(2,A)]
        print(p,'from layer',A,'min isolated',witness,'lower layer ranks',ranks,flush=True)


if __name__=='__main__':
    verify()
