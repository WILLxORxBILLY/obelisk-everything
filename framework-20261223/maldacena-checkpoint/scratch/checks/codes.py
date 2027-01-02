"""Pauli labels as pairs (x,z) of bit masks. B = symplectic form. No repository code is used."""
import itertools, random
def par(n): return bin(n).count("1")&1
def B(a,b): return par(a[0]&b[1])^par(a[1]&b[0])
def add(a,b): return (a[0]^b[0],a[1]^b[1])
def word(s):
    x=z=0
    for i,c in enumerate(s):
        if c in "XY": x|=1<<i
        if c in "ZY": z|=1<<i
    return (x,z)
def show(a,n): return "".join("IXZY"[((a[0]>>i)&1)|(((a[1]>>i)&1)<<1)] for i in range(n))
def supp(a): return a[0]|a[1]
def span(gens):
    out=[(0,0)]
    for g in gens: 
        s=set(out)
        if g in s: continue
        out+= [add(o,g) for o in out]
    return out
def enc(a,n): return a[0]|(a[1]<<n)
def dec(v,n): return (v&((1<<n)-1), v>>n)
def rank(vs):
    basis=[]
    for v in vs:
        for b in basis: v=min(v,v^b)
        if v: basis.append(v)
    return len(basis)
def reduce_basis(vs):
    basis=[]
    for v in vs:
        for b in basis: v=min(v,v^b)
        if v: basis.append(v)
    return basis
def kernel(rows, m):
    """vectors c in F2^len(rows) with sum c_i rows_i = 0"""
    piv=[];out=[]
    for i,r in enumerate(rows):
        c=1<<i
        for (p,cc) in piv:
            if r^p<r: r^=p;c^=cc
        if r: piv.append((r,c)); piv.sort(reverse=True)
        else: out.append(c)
    return out
def supported(gens,A,n):
    """basis of the elements of span(gens) supported on region mask A"""
    comp=((1<<n)-1)&~A
    rows=[ (g[0]&comp)|((g[1]&comp)<<n) for g in gens]
    res=[]
    for c in kernel(rows,2*n):
        v=(0,0)
        for i,g in enumerate(gens):
            if c>>i&1: v=add(v,g)
        res.append(v)
    return res
def S(gens,A,n):
    """entropy (bits) of region A in the stabilizer state (mixed if len(gens)<n)"""
    return bin(A).count("1")-rank([enc(v,n) for v in supported(gens,A,n)])
# ---- codes
def code422(): return 4,[word("XXXX"),word("ZZZZ")],[(word("XXII"),word("ZIZI")),(word("XIXI"),word("ZZII"))]
def code513():
    st=[word(s) for s in("XZZXI","IXZZX","XIXZZ","ZXIXZ")]
    return 5,st,[(word("XXXXX"),word("ZZZZZ"))]
def contract(n1,L1,i,n2,L2,j):
    """glue leg i of state-group L1 with leg j of L2 (Bell contraction, labels only)"""
    gens=[(g[0],g[1]) for g in L1]+[(g[0]<<n1,g[1]<<n1) for g in L2]
    n=n1+n2; p=i; q=n1+j
    rows=[ ((g[0]>>p&1)^(g[0]>>q&1)) | (((g[1]>>p&1)^(g[1]>>q&1))<<1) for g in gens]
    res=[]
    for c in kernel(rows,2):
        v=(0,0)
        for k,g in enumerate(gens):
            if c>>k&1: v=add(v,g)
        res.append(v)
    keep=[k for k in range(n) if k not in(p,q)]
    def drop(m): return sum(((m>>k)&1)<<t for t,k in enumerate(keep))
    vs=[(drop(v[0]),drop(v[1])) for v in res]
    m=n-2
    bas=reduce_basis([enc(v,m) for v in vs])
    return m,[dec(b,m) for b in bas]
def perfect6():
    """six-leg state: legs 0..4 physical, leg 5 the logical (reference) leg"""
    n,st,lg=code513()
    r=1<<5
    return 6,st+[(lg[0][0][0]|r,lg[0][0][1]),(lg[0][1][0],lg[0][1][1]|r)]
def code_from_state(n,L,refs):
    """split a state group on phys+ref legs into a code: stabilizers and logical pairs"""
    phys=[k for k in range(n) if k not in refs]
    def pick(m,ks): return sum(((m>>k)&1)<<t for t,k in enumerate(ks))
    refmask=sum(1<<r for r in refs)
    st=supported(L,((1<<n)-1)&~refmask,n)
    st=[(pick(v[0],phys),pick(v[1],phys)) for v in st]
    lg=[]
    for t,r in enumerate(refs):
        pr=[]
        for want in ((1<<r,0),(0,1<<r)):
            # find element of L with ref part = want
            rows=[ (g[0]&refmask)|((g[1]&refmask)<<n) for g in L]+[want[0]|(want[1]<<n)]
            for c in kernel(rows,2*n):
                if c>>len(L)&1:
                    v=(0,0)
                    for k,g in enumerate(L):
                        if c>>k&1: v=add(v,g)
                    pr.append((pick(v[0],phys),pick(v[1],phys))); break
        lg.append(tuple(pr))
    return len(phys),st,lg
def twotile():
    n1,L1=perfect6(); n2,L2=perfect6()
    # leg order after gluing: tile1 legs 0..3, ref1, tile2 legs 0..3, ref2
    m,L=contract(n1,L1,4,n2,L2,0)
    # remaining: tile1 0,1,2,3,5(ref) -> 0..4 ; tile2 1,2,3,4,5(ref)-> 5..9
    return code_from_state(m,L,[4,9]),(m,L)
def star():
    n,L=perfect6(); refs_center=5
    # centre legs 0..4 each glued to leg 0 of an outer tile
    cur_n,cur=n,L; 
    # keep track of leg names
    names=[("c",i) for i in range(5)]+[("ref","c")]
    for t in range(5):
        n2,L2=perfect6()
        i=names.index(("c",t))
        nm2=[(t,j) for j in range(5)]+[("ref",t)]
        cur_n,cur=contract(cur_n,cur,i,n2,L2,0)
        allnames=names+nm2
        names=[x for k,x in enumerate(allnames) if k not in(i,len(names)+0)]
    refs=[k for k,x in enumerate(names) if x[0]=="ref"]
    phys=[x for x in names if x[0]!="ref"]
    return code_from_state(cur_n,cur,refs),[names[r][1] for r in refs],phys,(cur_n,cur,names)
