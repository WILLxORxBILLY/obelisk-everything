"""Independent path sums, Boolean ranks, support and resource checks."""
import json,sys
from itertools import combinations,product
from collections import Counter
from bank import *
from compiler import eliminate,control,ref,simulate
import numpy as np

def rank(arr):
    a=np.array(arr,dtype=np.uint8)
    k=0
    for j in range(a.shape[1]):
        piv=np.flatnonzero(a[k:,j])
        if not len(piv): continue
        i=k+piv[0]
        a[[i,k]]=a[[k,i]]
        a[k+1:]^=a[k+1:,j:j+1]*a[k]
        k+=1
    return k

def features(domain,fun):return [[1]+[(fun(x)>>i)&1 for i in range(37)] for x in domain]
def cert():
    # Only short pullbacks. No use of the closure routine or its basis.
    test=[[eta(a,x)*B(a,x) for x in V] for a in A]
    test+=[[B(a,x) for x in V] for a in A] # sign change after two
    print("first and doubled actions rank",rank(test))
    test+=[[f[T(i,x)] for x in V] for f in test[:120] for i in E]
    assert rank(test)==36
    cv=features(CTRL,control)
    rv=features(range(512),ref)
    assert rank(cv)==rank(rv)==38
    assert rank([u+v for u,v in zip(cv,features([K(x) for x in CTRL],control))])==44
    diff=[[x^y for x,y in zip(rv[i],rv[P(7,P(1,i))])] for i in range(512)]
    assert rank(diff)==13
    # e after a single 7 reveals t modulo x, cf. B(7,x)*B(2,x).
    # j and its pullbacks along grade-only letters span all restricted quadratics.
    # Pull back j and the e change for command 1 by two commands.
    rows=[[1]*120]+[[B(a,x) for x in A] for a in E]
    maps=[[A.index(T(a,x)) for x in A] for a in A]
    for fn in (lambda x:B(1,x)*B(34,x),joint):
        base=[fn(x) for x in A]
        for m in maps:
            f=[base[i] for i in m]
            rows.extend([[f[i] for i in p] for p in maps])
            if rank(rows)==36: break
        if rank(rows)==36: break
    assert rank(rows)==36
    print('independent elimination: 36 reference changes, 36 controller grade functions incl. constant, depth at most two')
    assert all(ctrl(1,ctrl(7,g))==ctrl(7,ctrl(1,g))^512 for g in CTRL)
    assert all(ctrl(a,ctrl(a,g))==g for a in A for g in CTRL)
    old=[g for g in CTRL if not (B(1,g&255) or B(7,g&255)) or not g&256]
    assert len(old)==304 and sum(joint(g)*(g>>8&1) for g in CTRL)==48
    assert all(K(K(g))==g^(joint(g)<<9) for g in CTRL)
    # Ordered reader matrix and loading from the compact promise
    rows=[146,22,118,41,134,97,6,104]
    assert len(eliminate(rows))==32
    assert all(simulate(eliminate(rows),x)==control(x)&255 for x in V)
    # One pair of arbitrary scalar labels cannot witness a spin minus.
    assert all(P(a,P(a,g))==g^(B(a,g&255)<<8) for g in range(512) for a in A)
    words=[sum(B(r,x)<<j for j,x in enumerate(A)) for r in V]
    assert Counter(w.bit_count() for w in words)=={0:1,56:120,64:135}
    w=next(w for w in words if w.bit_count()==56)
    half=sum(1<<i for i in list(bits(w))[:28])
    assert (half^w).bit_count()==half.bit_count()==28

def gate(op,n=4):
    name,*w=op
    M=np.zeros((1<<n,1<<n),dtype=np.int64)
    for x in range(1<<n):
        h=x>>w[0]&1
        if name=='H':
            M[x&~(1<<w[0]),x]=1
            M[x|1<<w[0],x]=1-2*h
        elif name in ('Z','CZ'):
            M[x,x]=(-1)**int(all(x>>i&1 for i in w))
        else: M[simulate([op],x),x]=1
    return M

def data(circuits):
    I=np.eye(16,dtype=np.int64)
    # Derive generators from printed port data independently of the compiler.
    ports=[(12,8),(8,12),(9,12),(14,8),(8,14),(12,9),(10,9),(13,6)]
    U={}
    for i,(x,z) in zip(E,ports):
        a=np.zeros_like(I)
        for y in range(16): a[x^y,y]=(-1)**parity(y&z)
        U[i]=a
    for x in V:
        if x not in E: U[x]=I if not x else U[x&-x]@U[x^(x&-x)]
    for i,j in product(V,repeat=2):
        assert np.array_equal(U[i]@U[j],(-1)**eta(i,j)*U[i^j])
    R={}
    costs={}
    for a in A:
        v=I
        ops=circuits[str(a)]['data']
        for op in ops:v=gate(op)@v
        assert np.array_equal(v,I+U[a]) and np.array_equal(v.T@v,2*I)
        R[a]=v
        assert np.array_equal(v@v@v@v,-4*I)
        for x in V:
            assert np.array_equal(v@U[x]@v.T,2*(-1)**(eta(a,x)*B(a,x))*U[T(a,x)])
        costs[a]=sum(map(len,circuits[str(a)].values()))
    assert np.array_equal(R[1]@R[7],R[7]@R[1])
    # Original involutory H lifts, distinct from spin rotations
    def pauli(x,z):
        M=0*I
        for y in range(16):M[y^x,y]=(-1)**parity(y&z)
        return M
    H0={a:pauli(xz(a)[0],0)+pauli(0,xz(a)[1]) for a in A}
    S=pauli(1,0)
    assert np.array_equal(H0[1]@H0[7]@H0[1]@H0[7],4*S)
    assert sum(np.array_equal(h@S,S@h) for h in H0.values())==56
    assert [x for x in E if not np.array_equal(H0[x]@S,S@H0[x])]==[32,64]
    u=I
    for op in [('H',0),('CZ',0,3),('CX',0,3),('CX',0,2),('H',0)]:u=gate(op)@u
    assert np.array_equal(u,R[7]@R[1])
    # Include joint flag and clean work, checking *every* input column.
    W=np.eye(64,dtype=np.int64)
    for op in circuits['K']['body']:
        W=gate(op,6)@W
    assert np.array_equal(W[:32,:32],np.block([[2*I,0*I],[0*I,u]])) and not W[32:,:32].any()
    def span(g):
        return {xor_subset(g,m) for m in range(1<<len(g))}
    def xor_subset(g,m):
        x=0
        for i in bits(m):x^=g[i]
        return x
    left,right=map(span,[(1,2,6,33),(9,18,97,134)])
    assert all(not B(x,y) for x in left for y in right)
    local={x^y for x in left for y in right if not q(x) and not q(y)}
    assert len(local)==36
    seen=set(local)
    for row in LOOPS:
        u=I
        for a in row: u=R[a]@u
        assert np.array_equal(u,8*I)
        for f,domain in [(P,range(512)),(ctrl,CTRL)]:
            for g in domain:
                x=g
                for a in row:x=f(a,x)
                assert x==g
        for g in local:
            for a in row[3:]:g=T(a,g)
            seen.add(g)
    assert seen=={x for x in V if not q(x)}
    # Classically selected helper pair gives an exact forward-only inverse.
    for a in A:
        b=next(b for b in A if B(b,a) and eta(a^b,b))
        c=a^b
        assert np.array_equal(U[c]@U[b]@U[a],I) and np.array_equal(U[b]@U[c]@U[a],-I)
    print('65536 signed products; 30720 conjugations; 120 inverses and wrong orders; 5 loops +I, 136 observables')
    return costs

def code():
    H=[85,102,120]
    C={0}
    for r in H:C|={v^r for v in C}
    rows=[sum((w>>i&1)<<j for j,w in enumerate([127,*H,1,2,8])) for i in range(7)]
    enc=eliminate(rows)
    assert len(enc)==30
    assert all({simulate(enc,2*y+b) for y in range(8)}=={x^(127*b) for x in C} for b in (0,1))
    def syndrome(v):return sum(parity(v&r)<<i for i,r in enumerate(H))
    synd=[syndrome(x)|(syndrome(z)<<3) for x in range(128) for z in range(128) if (x|z).bit_count()<=1]
    assert len(set(synd))==22 and {x^y for x in synd for y in synd}==set(range(64))
    pure=[x for x in range(128) if not syndrome(x) and x not in C]
    assert min(x.bit_count() for x in pure)==3
    lines=[v for v in pure if v.bit_count()==3]
    assert len(lines)==7 and {x&y for x,y in combinations(lines,2)}==set(E[:7])
    assert all((x|z).bit_count()>=3 for x,z in product(range(128),repeat=2)
               if not syndrome(x) and not syndrome(z) and (x not in C or z not in C))
    # Exact Walsh amplitudes for H and phase-free X,CX on cosets.
    for b,y in product((0,1),range(128)):
        assert sum((-1)**parity((x^(127*b))&y) for x in C)==(8*(-1)**(parity(y)*b) if not syndrome(y) else 0)
    # A bare same-meter X check: X fault on the meter for X check propagates last two X.
    i,j=list(bits(H[0]))[-2:]
    assert ((1<<i)^(1<<j)^(1<<((i+1^j+1)-1))) in lines
    # All eight CCZ-injection outcomes, exact Boolean branch signs.
    for a,b,c,i,j,k in product(range(2),repeat=6):
        assert ((a^i)*(b^j)*(c^k))^(i*b*c^j*a*c^k*a*b^i*j*c^i*k*b^j*k*a^i*j*k)==a*b*c
    print('Steane encoder 3 H + 30 CX; 22 syndromes, all 63 nonzero differences, distance 3; CCZ branches 64')
if __name__=='__main__':
    cert()
    costs=data(json.load(open(sys.argv[1])))
    code()
    if len(sys.argv)>2:
        with open(sys.argv[2],'w') as f: json.dump(costs,f)
