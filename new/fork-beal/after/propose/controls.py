"""Finite degree-threshold controls and exact source encodings. Standard library."""
import itertools as it
import json,sys

from pathlib import Path
from math import comb
from fractions import Fraction
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'replace'))
from examples import Bank,sizes

def masks(n,k):
    return [sum(1<<i for i in c) for j in range(k+1) for c in it.combinations(range(n),j)]
def mat(rows,n,k):
    ms=masks(n,k)
    basis={}
    for x in rows:
        v=sum(1<<j for j,m in enumerate(ms) if x&m==m)
        while v:
            j=v.bit_length()
            if j not in basis:
                basis[j]=v
                break
            v^=basis[j]
        if len(basis)==len(ms):break
    return len(ms),len(basis)
def source(h):
    n=h+1
    b=Bank(n)
    y=0
    for i in range(1,n):
        y=b.xor(y,i)
    en=b.gate(y)
    cases=[(x,sum(x)%2==0) for x in it.product([0,1],repeat=n)]
    z=b.encode(en,cases)
    assert sum(bool(c['model']) for c in z['cases'])==2**h
    assert z['A']==3*h and z['T']==4*h+1
    return z
def msg(v,h,d):
    if d==1:return v
    x=0
    for _ in range(d):
        active=v%(1<<(d-1))==(1<<(d-1))-1
        v>>=d-1
        if active:x^=v%(1<<h)
        v>>=h
    return x
def params(h,d,t):
    D=t-1 if d==1 else t*d
    g=(t-1).bit_length()
    width=h if d==1 else d*(d-1+h)
    block=width*(t-(d==1))
    return D,g,width,block,block+(2*D-1)*g
def proposal(v,h,d,t):
    D,g,width,block,N=params(h,d,t)
    assert v < 1<<N
    part=v>>block
    a=0
    for j in range(g):
        a|=int((part%(1<<(2*D-1))).bit_count()>=D)<<j
        part>>=2*D-1
    i=min(t-1,a)
    if d==1 and i==t-1:return 0
    return msg((v>>(i*width))%(1<<width),h,d)
def controls(h,d,t):
    D,g,width,block,N=params(h,d,t)
    fibres=[[] for _ in range(2**h)]
    for j in range(1<<N):fibres[proposal(j,h,d,t)].append(j)
    lam=Fraction(2**g-t+1,2**g) if d==1 else (1-Fraction(1,2**(d-1)))**d
    for x,row in enumerate(fibres):
        assert Fraction(len(row),1<<N)==(1-lam)/2**h+(x==0)*lam
    tests=[]
    for x,row in enumerate(fibres):
        # For affine maps the last branch is constant, so message 0 can stay full at D.
        col,rank=mat(row,N,D-1)
        assert col==rank
        nextcol,nextrank=mat(row,N,D)
        if x!=0 or d>1:assert nextrank<nextcol
        tests.append(dict(x=x,count=len(row),columns=col,rank=rank,
                          nextcols=nextcol,nextrank=nextrank))
    print('h d t N D',h,d,t,N,D,'ranks',[(z['rank'],z['nextrank']) for z in tests])
    return dict(h=h,d=d,t=t,N=N,D=D,tests=tests)
def chart(h,d,t):
    D,g,w,l,N=params(h,d,t)
    z=sizes(h+1,3*h,4*h+1)
    cost=(0 if d==1 else t*d*(d-2+h))+g*D*(2*D-1)+h*((1<<g)-1)
    return dict(h=h,d=d,t=t,N=N,D=D,H=z['H'],L=z['L'],clauses=z['c'],
                features=str(sum(comb(N,j) for j in range(D+1))),cost=cost)
def main():
    checks=[controls(*p) for p in [(3,1,2),(2,1,3),(2,1,4),
                                    (3,2,1),(1,2,2),(1,3,1)]]
    sources={h:source(h) for h in (1,2,3,4,6)}
    for h,z in sources.items():print('h circuit clauses CNF',h,z['H'],z['c'],z['L'])
    scale=[chart(h,d,t) for h in [1,2,3,4,6,8,12,16,24,32,64,128,256,512,1024]
           for d in range(1,5) for t in range(2,7)]
    for row in scale:
        if row['h'] in sources:
            z=sources[row['h']]
            assert (row['H'],row['L'],row['clauses'])==(z['H'],z['L'],z['c'])
    print('PASS',len(checks),'rank controls',len(scale),'symbolic layouts')
    file=root/'controls.json'
    data=json.dumps(dict(checks=checks,sources=sources,scale=scale),separators=(',',':'))+'\n'
    if '--write' in sys.argv:file.write_text(data)
    assert file.read_text()==data
if __name__=='__main__':main()
