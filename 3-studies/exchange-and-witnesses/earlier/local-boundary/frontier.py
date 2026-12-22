"""Exact next-line floor boundary using one row per relation and an affine span."""
from linear import *
import argparse

def line_mask(t):return sum(1<<x for x in t)
def canonical(t,r):
    a,b,c=sorted(t)
    if not(0<a<b<c<1<<r and a^b==c and not B(a,b)):raise ValueError(t)
    return (a,b,c)
def universe(n):
    return [(a,b,a^b) for a,b in combinations(range(1,4**n),2) if b<a^b and not B(a,b)]
def rows_for(M,r):
    # Reducing an incidence row gives the unique dependency against the current basis.
    basis={};eq=[];dep=[]
    for i,t in enumerate(M):
        row=line_mask(t);src=1<<i
        while row:
            j=row.bit_length()-1
            if j not in basis:
                basis[j]=row,src
                eq.append(wedge(*t[:2]));break
            a,b=basis[j];row^=a;src^=b
        if not row:
            dep.append(src)
            eq.append(charge(M,src))
    return basis,eq,dep
def charge(M,src):
    # Track the parity of each preceding letter, only larger letters cross the new one.
    high=0;c=0
    for j in bits(src):
        for x in M[j]:
            c^=wedge(fold(y for y in bits(high&~((1<<(x+1))-1))),x)
            high^=1<<x
    assert high==0
    return c
def query(M,basis,t):
    row=line_mask(t);src=1<<len(M)
    while row:
        j=row.bit_length()-1
        if j not in basis:return wedge(*t[:2]),'commute'
        a,b=basis[j];row^=a;src^=b
    return charge(M+[t],src),'sign'
def affine(eq,n):
    r=2*n;d=r*(r-1)//2
    free=list(kernel(eq,d))
    lin={};chosen=[]
    trials=0
    for size in range(1,min(n+1,len(free))+1):
        for subset in combinations(free,size):
            trials+=1
            k=fold(subset)
            if rank(matrix(k,r))!=r:continue
            x=(k<<1)|1
            while x:
                j=x.bit_length()-1
                if j not in lin:
                    lin[j]=x;chosen.append(k);break
                x^=lin[j]
            if len(chosen)==len(free)+1:return chosen,trials
    return chosen,trials
def boundary(M,n,probes=None):
    r=2*n
    M=[canonical(t,r) for t in M]
    assert len(set(M))==len(M)
    basis,eq,dep=rows_for(M,r)
    forms,trials=affine(eq,n)
    if probes is None:probes=universe(n)
    available=sorted(set(canonical(t,r) for t in probes)-set(M))
    report={'cells':n,'selected':len(M),'incidence_rank':len(basis),'dependencies':len(dep),'constraint_rank':rank(eq),'tested':trials,'affine_generators':forms,'at_floor':bool(forms),'unselected':len(available),'commute':[],'sign':[]}
    if forms:
        for t in available:
            h,kind=query(M,basis,t)
            if all(parity(h&k) for k in forms):report[kind].append(t)
    return report

if __name__=='__main__':
    assert __debug__
    p=argparse.ArgumentParser(description='List individually fatal additions to a floor-feasible compatible triple set.')
    p.add_argument('n',type=int);p.add_argument('file',type=Path)
    p.add_argument('--omit',type=int,nargs='*',default=[])
    p.add_argument('--within',type=Path)
    args=p.parse_args()
    M=json.loads(args.file.read_text())
    assert all(1<=j<=len(M) for j in args.omit)
    print(json.dumps(boundary([l for i,l in enumerate(M,1) if i not in args.omit],args.n,
                              json.loads(args.within.read_text()) if args.within else None)))
