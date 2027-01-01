"""Construct deterministic decoders without expanding the 3^h input strings."""
from fractions import Fraction as F
from itertools import product
from math import comb
import csv,json
assert __debug__
def assign(h,sizes):
    # In each weight class, lexicographically consecutive runs of these lengths.
    R=sizes[:];runs=[]
    for k in range(h,-1,-1):
        count=comb(h,k)*2**k;unit=3**k;run=[]
        for i,r in enumerate(R):
            u=min(count,r//unit)
            run.append(u);count-=u;R[i]-=u*unit
        assert count==0 and min(R)>=0
        runs.append(run)
    assert not any(R)
    return runs
def round_bins(n,p):
    assert sum(p)==1
    b=[int(n*x)//3*3 for x in p]
    c=n-sum(b);b[-1]+=c%3
    for i in range(c//3):b[i]+=3
    assert sum(b)==n and all(abs(x-n*y)<=4 for x,y in zip(b,p))
    return b
def dot(x,y):return 2*sum(a*b for a,b in zip(x,y))
def cost(P,Q):
    a=b=0
    for x,p in P:
        for y,q in Q:
            H=1+dot(x,y);D=(dot(x,x)-1)*(dot(y,y)-1)
            assert D>0
            a+=p*q*max(0,H*H-D)/64
            b+=p*q*max(D,H*H)/16
    return a,b
d=[F(-75,67)]*3+[F(0)]*2
V=[[e*int(i==j) for j in range(5)] for i in range(5) for e in [1,-1]]
Y=[e for e in product([1,-1],repeat=5) if sum(e[:3])>0]
S0=F(1,80);B0=9*S0
gam=F(128725,781488)
data=[];example={}
for s in [4,6,8,10,12,16,20]:
 for shift in [0,1]:
    h=3*s;N=7**h;j=7**s;q=F(j,N)
    p=F(j+shift,N);delta=p*9/10;B=B0+delta
    assert j%3==1 and (shift==0 or (j+shift)%3==2)
    A=round_bins(N-j,[F(1,10)-p*dot(x,d)/8 for x in V])
    Z=round_bins(j,[F(121 if sum(x[:3])==3 else 49,1072) for x in Y])
    runs=assign(h,A+Z)
    W=[([x[i]+(p+p*p*dot(x,d)/2)*d[i] for i in range(5)],F(n,N-j)) for n,x in zip(A,V)]
    C=[([F(x[i])+3*p*d[i] for i in range(5)],F(n,j)) for n,x in zip(Z,Y)]
    assert all(dot(a,a)>1 and b>0 for a,b in W+C)
    D=cost(W,W),cost(W,C),cost(C,C)
    def at(u):
        a=(1-u)**2/(1-q);b=u*u/q
        return tuple(a*a*x+2*a*b*y+b*b*z for x,y,z in zip(*D))
    l=q-4*p*p;r=q+F(1,N)+4*p*p
    assert 0<l<r<1 and at(l)[1]<=B<at(r)[1]
    for _ in range(13*s):
        m=(l+r)/2
        if at(m)[1]<=B:l=m
        else:r=m
    S,T=at(l)
    assert 0<=B-T<delta**3
    g=(S-S0+delta/36)/delta**2
    adj=F(9,1280)*(p-q)**2/delta**3
    assert abs(g-gam-adj)<F(40,7**s)
    print('h',h,'offset',shift,'budget slack < delta^3, curvature error <',F(40,7**s))
    data.append([h,shift,p,q,l,delta,S,T,g-gam,adj])
    if s==6:example[str(shift)]=dict(h=h,runs=runs,core=W,exterior=C,traces=[(1-l)/(1-q),l/q],S=S,T=T)
with open('examples.csv','w') as f:
    z=csv.writer(f,lineterminator='\n');z.writerow('h offset target actual firstmoment delta S T excess prediction'.split());z.writerows(data)
with open('decoder.json','w') as f:json.dump(example,f,default=str,indent=1);print(file=f)
assert F(9,1280)*F(10,9)**3==F(25,2592)
for h in range(1,7):
    mask=1
    for k in range(h+1):
        for i in range(comb(h,k)*2**k):mask|=mask<<3**k
    assert mask==3*(8**((7**h+2)//3)-1)//7
print('Exact subset sums h=1..6. All mismatched records and populations distinguished.')
