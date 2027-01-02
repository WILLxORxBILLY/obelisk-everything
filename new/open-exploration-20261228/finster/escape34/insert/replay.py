"""Second reader by derivatives and outward-rounded Arb intervals."""
from flint import arb as R,ctx
from itertools import product
import json
from collections import Counter
assert __debug__
ctx.prec=176
D=10**8
counts=Counter()
data=json.load(open('cells.json'))
assert len(data)==6
queue=[]
ends=[264,265,267,275,300,350,None]
for i,pair in enumerate(data):
    assert len(pair)==2
    for j,tree in enumerate(pair):
        queue.append((tree,[R(3*j),R(0),R(0)],[R(3*j+3),R(7),R(64)],ends[i],ends[i+1]))
while queue:
    tree,lo,hi,k,l=queue.pop()
    a=R(k)/100
    u,g,t=lo;v,h,y=hi
    if tree==1:
        assert (640-256*v*v+384*(1+2*(g+t).sqrt())+64*t-116*h)>941
        counts['P']+=1;continue
    if tree==0:
        assert 140*(1+u*u/5)>941
        counts['H']+=1;continue
    if len(tree)==3:
        i,L,H=tree
        assert i in range(3)
        z=lo.copy();w=hi.copy();z[i]=w[i]=(lo[i]+hi[i])/2
        queue.extend([(L,lo,w,k,l),(H,z,hi,k,l)])
        continue
    n,row=tree
    assert len(row)==41+3*(n+1) and n>0 and all(type(j) is int for j in row)
    def f(x):
        f1=R(1)+x.sqrt()
        if 100*f1<k:return a+a/(a-1)*x
        if l and 100*f1>l:return (R(l)/100+R(l)*x/(l-100))
        return f1**2
    top=f(h+y);bot=f(g+t)
    x=g/(2*(g+y))
    w=4*(1-x)/(((9-x)*(1-x)).sqrt()+(444*x-44)/100)
    c=2/(2+72*w/100);e=1/(1+86*w/100)
    scale=R(9999999)/10000000
    assert row[2]>=row[3]>=0 and row[4]>=0
    c0,c1,r,p=[R(m)*scale/D for m in row[1:5]]
    c0+=R(3)/D
    assert c0>r/(3*a.sqrt())+p
    if u.is_zero():
        assert row[2]==row[3]
        loss=R(0)
    else:loss=(c1-r)*a*((1+(h+y)/(a-1)).sqrt()-1)/(10*u*(a-1))
    W=[]
    for i in range(n+1):
        assert min(row[41+i*3:44+i*3])>=0
        b,d,z=[scale*R(q)/D for q in row[41+i*3:44+i*3]]
        z+=R(8)/D
        m=R(2*i)/n-1
        assert b+d+z<1 and c*d+z>c0+c1*m
        W.append((m,e*b+c*d+z,c*d/2+86*z/100))
    for i,((B,J),G,T) in enumerate(product([(u,u*u),((u+v)/2,u*v),(v,v*v)],(g,h),(t,y))):
        l1,l2,l3=[R(j)/D for j in row[5+3*i:8+3*i]]
        L=((G+T-g-t)*top+(h+y-G-T)*bot)/(h+y-g-t)
        off=(14*G+60*p*(L-J))/100-loss*T+l2/5
        def node(m,b,q):
            U=1+2*m*B+J*m*m-G
            val=off+b*U-q*T-m*(l1+m*(l2+m*l3))
            der=b*(2*B+2*J*m)-l1-2*m*l2-3*m*m*l3
            return val,der,U,b,q
        V=[node(*x) for x in W]
        for x in V:assert x[0]*100000>94001
        for j in range(n):
            L,Rt=V[j],V[j+1]
            db=Rt[3]-L[3];dq=Rt[4]-L[4]
            for (Q,t1,r1,_,_),direction in [(L,1),(Rt,-1)]:
                assert (Q+direction*(2*t1/n+db*r1-dq*T)/3)*100000>94001
        counts['polars']+=3*n+1
    counts['LP']+=1
print('Independent Arb replay',sorted(counts.items()))
