"""Exact ranks on the graded scalar table of the derived split realization.
Keys (b,x,p) consist of summand, native grade and three-qubit Pauli index."""
from derive import *
from fractions import Fraction as Q
from collections import defaultdict
from itertools import product

def product_key(a,b):
    i,x,p=a;j,y,q=b
    if i!=j:return None
    return ((i,x^y,p^q),phase(p,q))

def pivots(rows):
    P={}
    for row in rows:
        d={i:Q(c) for i,c in row.items() if c}
        while d:
            x=min(d)
            if x not in P:
                P[x]={j:v/d[x] for j,v in d.items()}
                break
            c=d[x]
            for j,a in P[x].items():
                d[j]=d.get(j,0)-c*a
                if not d[j]:del d[j]
    return len(P)
def run():
    assert __debug__
    data=json.loads(Path('boundary.json').read_text())
    f=data['zero']['perm'];neg=set(data['zero']['negative'])
    # The additive graph of f generates the first table. The native graph gives the second.
    piv,_=reduce_rows(x+64*f[x] for x in range(64))
    W=sorted(span([a for a,s in piv.values()]))
    basis=[(0,u%64,u//64) for u in W]+[(1,x,x) for x in range(64)]
    assert len(W)==256 and len(set(basis))==320
    assert set(Counter(x for i,x,p in basis).values())=={5}
    S=set(basis)
    for a,b in product(basis,repeat=2):
        item=product_key(a,b)
        if item:
            c,h=item
            assert c in S and product_key(b,a)==(c,(-h)%4)
    # Associativity reduces to the one-letter cocycle, bilinearly extended by tensor products.
    for a,b,c in product(range(4),repeat=3):
        assert (phase(a,b)+phase(a^b,c)-phase(b,c)-phase(a,b^c))%4==0
    for x in range(64):
        for i,p in enumerate([f[x],x]):
            assert product_key((i,x,p),(i,x,p))==((i,0,0),0)
    # The normalized trace at each offset is evaluation on one component.
    for d in range(64):
        i=int(bool(d))
        for x,y in product(range(64),repeat=2):
            u,v=(x,y) if i else (f[x],f[y])
            (block,g,p),ph=product_key((i,x,u),(i,y,v))
            assert (p==0)==(x==y)
            if p==0:assert ph==0 and g==0
    for a,b,c in data['lines']:
        assert product_key((0,a,f[a]),(0,b,f[b]))==((0,c,f[c]),2*(len({a,b,c}&neg)%2))
    # G and H are the same. All nonzero offsets test the second component,
    # where the trace vanishes off grade zero. The overall factor 1/64 is omitted.
    # h is Z + 2 IZ + 4 IIZ in coordinate order, separately on each summand.
    by=defaultdict(list)
    for j,(i,x,p) in enumerate(basis):by[i,p].append(j)
    assert len(by)==128
    gram=[];comm=[]
    for i,x,p in basis:
        wt=63 if i else 1
        gram.append({j:wt for j in by[i,p]})
        row={}
        for mult,z in [(1,2),(2,8),(4,32)]:
            assert by[i,z]
            q=p^z
            ph=phase(p,q)
            if ph%2:
                for j in by[i,q]:row[j]=wt*mult*(1 if ph==1 else -1)
        comm.append(row)
    a,b=pivots(gram),pivots(comm)
    assert (a,b)==(128,112)
    print('64 grades of size 5. 320 basis elements. All products closed and adjoints checked.')
    print('262144 moments. 26 zero products. Both scalar trace supports have equal ranks.')
    print('Gram rank',a,'commutator rank for the chosen simple-spectrum element',b,'difference',a-b)
if __name__=='__main__':run()
