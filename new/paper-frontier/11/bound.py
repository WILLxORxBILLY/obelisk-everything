"""Rational primal and dual bounds. No conic solver or floating point needed."""
from fractions import Fraction as R
from itertools import product
import json
e=R(1,5)
def bounds(lo,hi):
    l=int(lo*10**13); h=int(hi*10**13)+1
    assert isinstance(lo,R) and isinstance(hi,R)
    assert lo<=hi and h-l<=2
    return [l,h]
def delayed():
    f,d,t,h,a,b=map(R,'.759283123602485002 .018204182069787785 .446798468274093619 4.35728550156394886 .738297746495495458 .794142809390805309'.split())
    w=(1-f-d)/2
    assert min(f,d,w,a,b)>0
    y=n=0;U=[]
    for l,s in [(f,t),(d,h)]:
        # X<=diag(l,w) has rank one, as does its complement.
        v=l*s/w
        x=l/(1+s*v)
        assert (l-x)*(w-x*s*s)==(x*s)**2 and l>=x and w>=x*s*s
        y+=x*(1+s)**2
        n+=x*(1-s/2)**2
        z=(a-b+(a+b/2)*s)/(1+s*v)
        pad=R(1,10**15)
        L,M,N=z+pad,z*v,z*v*v+pad
        def psd(l,m,n):assert l>=0 and n>=0 and l*n>=m*m
        psd(L,M,N)
        psd(L-a+b,M-a-b/2,N-a+b/4)
        U.append([L,M,N])
    # with remaining probability make a perfect copy
    mix=min(R(1),e/max(1-y,n))
    lo=mix*f+(1-mix)/6
    hi=max(1+U[0][0],U[1][0],(U[0][2]+U[1][2])/2)-a*(1-e)+b*e
    return bounds(lo,hi)
truth=[tuple(int(i==k or 3+j==k) for i,j in product(range(3),repeat=2)) for k in range(6)]
union=tuple(int(i==0 or j==0) for i,j in product(range(3),repeat=2))
def cost(y):
    return [(R(sum(t and not a for a,t in zip(y,row)),3),
             R(sum(a and not t for a,t in zip(y,row)),6)) for row in truth]
def joint(legal):
    if legal:
        z,a,b=R('.388000450219855028'),R('1.38117011044228509'),R(0)
        orbits=[(R(1),truth[0])]
    else:
        z,a,b=map(R,'.399220449118510259 1.02028585378616583 .613572958753746842'.split())
        orbits=[(R(7,10),truth[0]),(R(3,10),union)]
    z+=R(1,10**15)
    assert z>0 and min(a,b)>=0
    def amps(c):return [1/(z+a*i+b*j) for i,j in c]
    for y in truth if legal else product(range(2),repeat=9):
        assert sum(amps(cost(y)))<=6
    F=fn=fp=0
    for weight,y in orbits:
        c=cost(y);u=amps(c);s=sum(x*x for x in u)
        F+=weight*sum(u)**2/(6*s)
        fn+=weight*sum(x*x*i for x,(i,j) in zip(u,c))/s
        fp+=weight*sum(x*x*j for x,(i,j) in zip(u,c))/s
    p=min(R(1),e/max(fn,fp))
    return bounds(p*F+(1-p)/6,z+(a+b)*e)
def audit():
    P=json.load(open("native.json"))['payload']['result']['values']
    # Last six cases are actual lexicographic permutations. Reorder into two parity classes.
    M=[tuple(P[letter+str(i)][h] for i in range(3) for letter in "xyw") for h in [3,6,7,4,5,8]]
    assert sorted(zip(*M))==sorted(zip(*truth))
    assert all(P['pair'+str(i)+'x'+str(j)][3:]==[0]*6 for i in range(3) for j in range(3))
    chart=json.load(open('charts.json'))['truth']
    assert sorted(chart)==list(range(1,7))
    for f in range(8):
        pairs=[]
        for w in chart:
            minority=w if w.bit_count()==1 else w^7
            pairs.append(((minority&(w^f)).bit_count(),((7^minority)&(w^f)).bit_count()))
        assert sorted(pairs)==sorted([(0,0),(1,2),(1,1),(1,1),(0,1),(0,1)] if 0<f<7 else [(1,0),(0,2)]*3)
    assert all(sorted((x^y).bit_count() for y in chart)==[0,1,1,2,2,3] for x in chart)
    assert all(sorted(sum(i!=j for i,j in zip(x,y)) for y in M)==[0,4,4,4,6,6] for x in M)
    assert sum(R(4,5)**d for d in [0,1,1,2,2,3])/6==R(732,1000)
    print(json.dumps(dict(scale=10**13,delayed=delayed(),arbitrary=joint(False),legal=joint(True),
          sequential=bounds((6+18*R(4,5)**4+12*R(4,5)**6)/36,(6+18*R(4,5)**4+12*R(4,5)**6)/36),
          charts=[chart_delay(),chart_joint(False),chart_joint(True)],table=M),indent=1))

def chart_delay():
    a,b,c,d,t,l,h=map(R,'.87559374484478556964 .21350781343940756889 .20722673252310931137 .3805352663246908394 .63782991356724475287 .16150420845898703322 .60679710750169239102'.split())
    x=(1-t*t)/(1+t*t);y=2*t/(1+t*t)
    assert x*x+y*y==1 and min(a,b,c,d,l,h)>0
    norm=a*a+b*b+c*c+d*d
    u=2*(-a*c*x+(a*d+b*c)*y+b*d*x)/norm
    v=2*(a*c*x+(a*d+b*c)*y/2-b*d*x/4+3*b*d/4)/norm
    mix=min(R(1),e/((1-min(u,v))/2))
    lo=mix*a*a/norm+(1-mix)/6
    i,j,k=l-h,l+h/2,l-h/4
    f,g,r=(-i*c*x+j*d*y)/a,(i*c*y+j*d*x)/b,(j*c*y+k*d*x)/b
    det=f*r-g*g
    assert min(det,f)>0
    def V(i,j):return (r*i*i+f*j*j-2*g*i*j)/det
    z=max(1+f,r+3*h*d/(4*b),V(i,j),V(j,k)+3*h*b/(4*d))
    return bounds(lo,z-(1-2*e)*(l+h))
def chart_joint(legal):
    if legal:z,a,b,p=R('.44738722926910296829'),R(0),R('1.5551332183958942085'),R(1)
    else:z,a,b,p=map(R,'.44983380688427734892 .24760995211264501658 1.3163495420859823267 .95525860570413162864'.split())
    z+=R(1,10**16)
    assert min(z,a,b,1-p,p)>=0 and z>0
    F=X=Y=0
    for w,T in [(p,[(0,0),(1,2),(1,1),(1,1),(0,1),(0,1)]),(1-p,[(1,0),(0,2)]*3)]:
        if not w:continue
        u=[1/(z+a*i+b*j/2) for i,j in T]
        assert sum(u)<=6
        s=sum(x*x for x in u)
        F+=w*sum(u)**2/(6*s)
        X+=w*sum(x*x*i for x,(i,j) in zip(u,T))/s
        Y+=w*sum(x*x*j/2 for x,(i,j) in zip(u,T))/s
    m=min(R(1),e/max(X,Y))
    return bounds(m*F+(1-m)/6,z+(a+b)*e)
if __name__=="__main__":audit()
