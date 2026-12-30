"""Report 18. Run with python3 -B check.py from this directory. B is the native binary."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product
from math import isqrt
from pathlib import Path
import csv, json, sys, tempfile
sys.dont_write_bytecode=True
sys.path.insert(0,'../../frames')
from native import check
if not __debug__: raise RuntimeError("Assertions required")

def write(name,rows):
    with open(name+'.csv','w',newline='') as f:
        csv.writer(f,lineterminator='\n').writerows(rows)

def dot(a,b): return sum(x*y for x,y in zip(a,b,strict=True))

def determinant(A,p=1000003):
    w=[[Q(x).numerator*pow(Q(x).denominator,-1,p)%p for x in row] for row in A]
    d=1
    for i in range(len(w)):
        assert len(w[i])==len(w)
        j=next(j for j in range(i,len(w)) if w[j][i])
        if i!=j:
            d=-d
            w[i],w[j]=w[j],w[i]
        d=d*w[i][i]%p
        u=pow(w[i][i],-1,p)
        for k in range(i+1,len(w)):
            a=w[k][i]*u%p
            w[k]=[(x-a*y)%p for x,y in zip(w[k],w[i],strict=True)]
    assert d
    return d

def params(m):
    D,K=2**m,2*m+1
    z=Q(D+1,2*D)
    L=[Q(2*D//(2**j)-2**j+1,2*D) for j in range(m+1)]
    a=Q((D-2)*(D+K-1),2*D*K*(D-1))
    b=Q((D+2)*(D-K+1),2*D*K*(D+1))
    assert L[0]==1 and L[1]==1-z and min(map(abs,L))>0
    assert a+b==Q(1,K)-Q(1,D*D-1)
    assert (a-b)*D/2==Q(K-1,K)-Q(D*D,2*(D*D-1))
    return D,K,z,L,a,b

def rows(m):
    D,K,z,L,a,b=params(m)
    lg=[Q(0)]*m+[Q(1)]
    J=[];q=[];c=[]
    for t in range(K+2):
        J.append(lg)
        u=a*z**(2*t)
        v=b*(1-z)**(2*t)
        q.append(Q(1,D**2-1)+u+v)
        c.append(Q(D**2,2*(D**2-1))+D*(u-v)/2)
        out=[Q(0)]*(m+1)
        for j,x in enumerate(lg):
            down=1-Q(1,2**j)
            up=(1-down-Q(1,D))/2
            if j:out[j-1]+=x*down
            if j<m:out[j+1]+=x*up
            out[j]+=x*(1-up-down)
        lg=out
    tau=[Q(1)]
    for j in range(1,m+1):tau.append(tau[-1]/(2**j-1))
    return J,q,c,[x/sum(tau) for x in tau]

def verify_ranks():
    data=[['m','cap','interval_intersections','det_spectral_mod_1000003','det_law_mod_1000003','exact_dimension_2m','after_pairs','also_Fplus','also_mean']]
    for m in range(2,17):
        D,K,z,L,a,b=params(m)
        J,q,c,tau=rows(m)
        V=[[l**t for t in range(K+1)] for l in L]
        W=[[l**t*(a*z**(2*t)+b*(1-z)**(2*t)) for t in range(K+1)] for l in L]
        A=[[J[t][j] for t in range(K+1)] for j in range(m+1)]
        M=A+[[x*y for x,y in zip(r,q)] for r in A]
        hits=[]
        if m==2:assert not set(L).intersection(z*z*l for l in L)
        else:
            for j,l in enumerate(L):
                x,y=sorted([l*z*z,l*(1-z)**2])
                hits.extend((j,i) for i,h in enumerate(L) if x<=h<=y)
                assert all(max(h*z*z,h*(1-z)**2)<x for h in L[j+1:])
        assert hits==([(4,3)] if m==4 else [])
        if m==4:
            assert determinant(V+W,101)==3
            print('m=4 direct determinant modulo 101',determinant(V+W,101))
            write('exception',[['mode']+list(range(K+1))]+[[i]+r for i,r in enumerate(V+W)])
        if m<=9:
            base=list(map(Q,json.loads(Path('../../structure/transport/endpoints.json').read_text())[m-2]['bias_max']['p']))
            assert len(base)==K and min(base)>=0 and sum(base)==1
            assert [dot(base,col) for col in zip(*J[:K])]==tau
            assert determinant([v for x,v in zip(base,J) if x])
        r=m-1-(m>=3)
        data.append([m,K,str(hits),determinant(V+W),determinant(M),m,r,max(0,r-1),max(0,r-2)])
    write('ranks',data)
    print('m=2..16 independently full spectral and observation ranks. Positive exact bases m=2..9')

def verify_native():
    with tempfile.TemporaryDirectory() as td:
        v=check(Path('../../frames/Stars.obl'),Path(td))
    cols=[v['c'+str(i)] for i in (2,1,8,4)]
    T={(a,x):sum(2**j*r for j,r in enumerate(bits))
       for a,x,*bits in zip(v['actor'],v['start'],*cols,strict=True)}
    def pair(a,b):return ((((a&5)<<1)^((a&10)>>1))&b).bit_count()%2
    assert len(T)==240 and all(y==(x^a if pair(a,x) else x) for (a,x),y in T.items())
    J,q,c,_=rows(2)
    V=Counter([1,2,7,11,15])
    U=frozenset([1,4,5]); P=Counter([U])
    for t in range(len(J)):
        eq=sum(x*x for x in V.values())
        cmp=sum(pair(i,j)*x*y for i,x in V.items() for j,y in V.items())
        assert Q(eq,sum(V.values())**2)==q[t] and Q(cmp,sum(V.values())**2)==c[t]
        assert [Q(sum(x for Y,x in P.items() if len(Y & U)==2**j-1),sum(P.values())) for j in range(3)]==J[t]
        old,V=V,Counter()
        oldP,P=P,Counter()
        for a in range(16):
            for x,w in old.items():V[T[a,x]]+=w
            for Y,w in oldP.items():P[frozenset(T[a,x] for x in Y)]+=w
    print('240 native actions. Direct axis and intersection pushforwards through six requests')

def perturb(p,v):
    n=len(p)
    r=v+[Q(0)]*(n-len(v))
    k=min(x/(2*abs(y)) for x,y in zip(p,r,strict=True) if y and x)
    out=[x+k*y for x,y in zip(p,r,strict=True)]
    assert sum(out)==1 and min(out)>0
    return out

def polynomial(nodes):
    v=[Q(1)]
    for x in nodes:
        v=[a-x*b for a,b in zip([0]+v,v+[0])]
    return v

def interior(m,cap):
    pack=json.loads(Path('../../structure/transport/endpoints.json').read_text())[m-2]
    p=list(map(Q,pack['bias_max']['p']))+[Q(0)]*(cap-2*m)
    # Add tiny masses at each missing count, compensating on a fixed existing basis.
    _,_,_,L,_,_=params(m)
    supp=[i for i,x in enumerate(p) if x]
    assert len(supp)==len(L)
    missing=[i for i,x in enumerate(p) if not x]
    A=[[l**i for i in supp]+[-sum(l**i for i in missing)] for l in L]
    for i in range(len(L)):
        pivot=A[i][i]
        A[i]=[x/pivot for x in A[i]]
        for j in range(len(L)):
            if i!=j:A[j]=[x-A[j][i]*y for x,y in zip(A[j],A[i])]
    v=[Q(1)]*(cap+1)
    for i,r in zip(supp,A):v[i]=r[-1]
    return perturb(p,v)

def clock(tau,pc):
    d=len(tau)
    G=range(2*d)
    p=[x for t,c in zip(tau,pc) for x in [t-c,c]]
    K=2*d-1
    assert all(0<x<=t/K for t,x in zip(tau,pc))
    U=[[(1-p[i])*(i==j)+p[i]*p[j] for j in G] for i in G]
    U2=[[dot(x,y) for y in U] for x in U]
    assert all(sum(x)==1 for x in U)
    def coarse(V):
        return [[sum(V[i][k] for i in [2*j,2*j+1] for k in [2*l,2*l+1])/2
                 for l in range(d)] for j in range(d)]
    C,A=coarse(U),coarse(U2)
    r=[2*(a[j]-1+t*(1-t)) for j,(a,t) in enumerate(zip(A,tau))]
    total=sum(u/(1-2*t) for u,t in zip(r,tau))/(1+sum(t*t/(1-2*t) for t in tau))
    assert total==dot(p,p)
    data=[]
    for j,t in enumerate(tau):
        h=[2*j,2*j+1]
        assert 0<t<Q(1,2)
        assert all(C[j][l]==(t*u/2 if j!=l else 1-t*(1-t)/2) for l,u in enumerate(tau))
        f=(r[j]-t*t*total)/(1-2*t)
        y=2*f-t*t
        diff=Q(isqrt(y.numerator),isqrt(y.denominator))
        assert diff**2==y and (t-diff)/2==pc[j]
        e=[1-sum(U[i][k] for k in h) for i in h]
        b=dot(e,e)/2
        assert b==(1-t)**2*f/2 and b>(1-C[j][j])**2
        v=[p[i] for i in h]
        rates=[]
        for age in range(1,9):
            rate=dot(v,e)/sum(v)
            assert not rates or rate<rates[-1]
            rates.append(rate)
            v=[dot(v,[U[i][k] for i in h]) for k in h]
        data.append([j,t,pc[j],C[j][j],A[j][j],b,rates[0],rates[1]])
    return C,A,data

def verify_witness():
    out=[['m','law','N','mass']]
    clk=[['m','law','J','tau','mass_hit','lag1_return','lag2_return','both_exit','exit_age1','exit_age2']]
    for m in [2,3,4,5]:
        D,K,z,L,a,b=params(m)
        J,q,c,tau=rows(m)
        p=interior(m,2*m)
        nodes=L+[z*z]+([(1-z)**2] if b else [])+([z] if m>=4 else [])+([1] if m>=5 else [])
        p2=perturb(p,polynomial(nodes))
        def marked(v,h):
            return [sum(x*y*row[j] for x,y,row in zip(v,h,J)) for j in range(m+1)]
        def evalat(p,z):return sum(x*z**i for i,x in enumerate(p))
        assert p!=p2
        assert dot(p,c[:K])==dot(p2,c[:K]) and dot(p,q[:K])==dot(p2,q[:K])
        assert (evalat(p,z)==evalat(p2,z))==(m>=4)
        assert (dot(p,range(K))==dot(p2,range(K)))==(m>=5)
        laws=[]
        for name,v in [('a',p),('b',p2)]:
            assert marked(v,[1]*K)==tau
            out.extend([m,name,i,x] for i,x in enumerate(v))
            C,A,data=clock(tau,marked(v,q))
            laws.append((C,A))
            clk.extend([m,name]+r for r in data)
        assert laws[0][0]==laws[1][0] and laws[0][1]!=laws[1][1]
        # First impossible cap. Null vector via rational row reduction on law rows.
        w=interior(m,K+1)
        A=[[row[j]*h for row,h in zip(J,weights)] for weights in ([1]*len(J),q) for j in range(m+1)]
        for i in range(len(A)):
            j=next(k for k in range(i,len(A)) if A[k][i])
            A[i],A[j]=A[j],A[i]
            A[i]=[x/A[i][i] for x in A[i]]
            for k in range(len(A)):
                if k!=i:A[k]=[x-A[k][i]*y for x,y in zip(A[k],A[i])]
        w2=perturb(w,[-r[-1] for r in A]+[Q(1)])
        assert w!=w2 and marked(w,[1]*len(w))==marked(w2,[1]*len(w))==tau
        assert marked(w,q)==marked(w2,q)
        for label,v in [('cap_a',w),('cap_b',w2)]:out.extend([m,label,i,x] for i,x in enumerate(v))
    write('selectors',out)
    write('clock',clk)
    print('m=2..5 positive paired exact selectors, hidden-clock inversion, age tests and first cap failures')

if __name__=='__main__':
    verify_ranks()
    verify_native()
    verify_witness()
