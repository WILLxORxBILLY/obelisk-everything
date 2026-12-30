"""Direct rank controls for relation recording through r pairs of axes."""
from itertools import combinations_with_replacement
from check import Q, determinant, params, write

def test(m,r):
    D,K,z,L,a,b=params(m)
    e=1+(m>=3)
    nodes=[x*z**(2*i)*(1-z)**(2*j) for x in L for i in range(r+1)
            for j in range((r-i+1) if b else 1)]
    d=len(nodes)
    assert len(set(nodes))==d
    # Pointwise span of (equality, comparison, remainder) for m>=3,
    # (equality, complement) for m=2. Use a fixed order per multiplicity.
    M=[]
    for t in range(d):
        u,v=a*z**(2*t),b*(1-z)**(2*t)
        H=Q(1,D**2-1)+u+v
        C=Q(D**2,2*(D**2-1))+D*(u-v)/2
        h=[H,1-H] if e==1 else [H,C,1-H-C]
        assert min(h)>=0
        prow=[]
        for seq in combinations_with_replacement(h,r):
            prob=Q(1)
            for x in seq:prob*=x
            prow.extend(prob*l**t for l in L)
        M.append(prow)
    return [m,r,d-1,d,determinant(M)]

write('hierarchy',[['m','r','max_cap','observations_rank','minor_mod_1000003']]+
      [test(m,r) for m in range(2,7) for r in range(4)])
print('m=2..6 direct relation probabilities through three paired marks')
