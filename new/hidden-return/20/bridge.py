"""The mixed-order controller and actual PairFold writer. Integer units throughout."""
from packet import *
from fractions import Fraction
def periods():
    hist=Counter();ws=[]
    for x in X:
        z=x%64
        period=next(k for k in range(1,9)if travel(6,z,A*k)==z)
        hist[period]+=1
        for l in range(5):
            seen={}
            for w in product('GA',repeat=l):
                m=0;j=0;q=0;u=z
                for c in w:
                    if c=='A':m+=1;q+=1;u=travel(6,u,A)
                    else:j^=m%2;q=1-q;u=travel(6,u,G)
                assert (q-(w.count('G')%2+m-2*j))%4==0
                assert travel(6,z,A*(q%8))==u
                seen.setdefault((u,m),set()).add(j)
            assert any(len(v)>1 for v in seen.values())==(l>=2 and period<=2)
        ws.append(period)
    print('Equal multiset and live transport periods',hist)
    return ws
def coupled():
    ready={(x%64,x%64,x,0,0) for x in X}
    L=sorted(ready)
    for z,y,u,m,j in L:
        for w,r,t in [(G,m^1,j^((m>>1)&1)),(A,m^2,j)]:
            v=(travel(6,z,w),lin(D,y),lin(B[8],u),r,t)
            if v not in ready:L.append(v);ready.add(v)
    grades=Counter(a[:4]for a in L)
    numerical=Counter(a[:3]for a in grades)
    phys=Counter((z,u,m) for z,y,u,m,j in L)
    assert set(grades.values())=={2}
    # A phase toggle compatible with EVERY pair is the same four-step commutator vs four G.
    assert all(travel(6,z,(G+A)*2)==travel(6,z,G*4)==z for z in range(1024))
    print('Frozen directions coupled to transport. Grades and literals',len(grades),len(ready),Counter(numerical.values()),'peak over physical plus grade',max(phys.values()))
    return dict(grade=len(grades),literal=len(ready),maxOverLiveGrade=max(phys.values()))
def writer(n,w):
    # Exact reversal of the indices of two-bank writer 560c721d.
    D=[[(3,1,1),(2,0,1),(2,1,-1),(3,0,-1)],
       [(a,b,s)for s,t in [(1,[0,2,0,1]),(-1,[1,0,2,0])]for a,b in enumerate(t,1)]]
    p=Counter()
    for bit,trade in zip(w,D,strict=True):
        for i,j,s in trade:
            if s==2*bit-1:p[n-1-i,n-1-j]+=1
    assert sum(p.values())==6
    return p
def trace(n,p,K):
    H=[]
    for t in range(K+1):
        assert sum(p.values())==6*4**t
        H.append([Fraction(sum(a for (i,j),a in p.items() if j<k),6*4**t) for k in range(1,n)])
        q=Counter()
        for (i,j),v in p.items():
            for u,w in ((i+1,j),(i-1,j),(i,j+1),(i,j-1)):
                q[tuple(sorted((u,w))) if 0<=u<n and 0<=w<n else (i,j)]+=v
        p=q
    return H
def walkdata(n=6,K=12):
    cases=list(product(range(2),repeat=2))
    T=[trace(n,writer(n,w),K) for w in cases]
    if n==6:
        assert {r[2][2]for r in T}=={Fraction(1,32),Fraction(1,24)}
        assert {r[3][2]for r in T}=={Fraction(7,128),Fraction(3,64)}
    st=[]
    for t in range(K+1):
        curr=Counter(tuple(z[t])for z in T)
        hist=Counter(str(z[:t+1])for z in T)
        st.append([t,len(curr),len(hist),max(curr.values())])
    print('Writer, n bins',n,st[:6])
    return dict(bins=n,cuts=st,values=[[[str(x)for x in y]for y in z]for z in T])
if __name__=='__main__':write('bridge',dict(period=periods(),coupled=coupled(),walk=[walkdata(),walkdata(8)]))
