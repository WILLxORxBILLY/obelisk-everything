"""Exact finite controls for additive and nonadditive entropy Hessians."""
from itertools import product,combinations
from sympy import Matrix, Integer, I, eye, zeros, kronecker_product as kron, trace

P=(eye(2),Matrix([[0,1],[1,0]]),Matrix([[0,-I],[I,0]]),Matrix.diag(1,-1))


def law(n,terms):
    d=2**n
    # Independent calculation using an amplitude matrix and its reduced density tangent.
    B=zeros(d)
    for string,h in terms.items():
        assert len(string)==n
        B+=h*kron(*(P[j] for j in string))
    assert (trace(B)+trace(B.H))==0
    drho=(B+B.H)/d
    bits=list(product((0,1),repeat=n))
    rate={}
    for m in range(1,n+1):
        for sel in combinations(range(n),m):
            z=zeros(2**m)
            def proj(x):
                return sum(x[j]<<(m-1-i) for i,j in enumerate(sel))
            for a,x in enumerate(bits):
                for b,y in enumerate(bits):
                    if all(x[j]==y[j] for j in range(n) if j not in sel):
                        z[proj(x),proj(y)]+=drho[a,b]
            rate[sel]=(2**m*trace(z*z)).expand()
            forecast=4*sum(Integer(h.as_real_imag()[0])**2 for w,h in terms.items()
                           if all(j in sel or not w[j] for j in range(n)))
            assert rate[sel]==forecast
    return rate


def main():
    z=law(2,{(3,3):Integer(1)})
    assert z=={(0,):0,(1,):0,(0,1):4}
    print("Two-cell joint control: singleton losses 0 and 0, joint loss 4")
    z=law(2,{(3,0):Integer(1),(0,3):Integer(1)})
    assert z=={(0,):4,(1,):4,(0,1):8}
    print("Two-cell independent control: singleton losses 4 and 4, total 8")
    z=law(2,{(3,3):I})
    assert not any(z.values())
    print("Phase-only control: no entropy Hessian")
    for n in (2,3,4):
        terms={w:Integer((i*17)%11-5)+I*((i*7)%5-2)
               for i,w in enumerate(product(range(4),repeat=n)) if i}
        data=law(n,terms)
        delta=data[tuple(range(n))]-sum(data[(i,)] for i in range(n))
        assert delta==4*sum(h.as_real_imag()[0]**2 for w,h in terms.items()
                            if sum(int(x!=0) for x in w)>1)
        print(n,"cells,",len(terms),"Pauli strings,",len(data),"subsets, joint excess",delta)


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("Use Python with assertions enabled")
    main()
