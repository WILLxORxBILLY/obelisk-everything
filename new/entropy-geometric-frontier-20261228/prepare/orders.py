"""Verify the uniform lower certificate and the inductive upper bound."""
import os,runpy,json
from pathlib import Path
from collections import Counter
os.chdir(Path(__file__).resolve().parent)
globals().update({k:v for k,v in runpy.run_path('install.py').items() if not k.startswith('_')})
family=runpy.run_path('../cycle/build.py')
os.chdir(Path(__file__).resolve().parent)
def null(rows):
    B={}
    for i,x in enumerate(rows):
        t=1<<i
        while x:
            j=x.bit_length()
            if j not in B:B[j]=x,t;break
            v,w=B[j];x^=v;t^=w
        if not x:yield t
def span(rows):
    L=[0]
    for x in rows:L.extend([v^x for v in L])
    return L
def windows(t,k):return [int((t+t)[i:i+k][::-1],2) for i in range(1<<k)]
def test8(X):
    m=128
    Z=[sum(int(u%16==j)<<u for u in range(m)) for j in range(16)]
    terms=[a for a in range(1,256) if a.bit_count() in (2,3)]
    L=[sum(((x&a==a)^(y&a==a))<<i for i,(x,y) in enumerate(zip(X,X[m:]))) for a in terms]
    hist=Counter()
    for h in span(list(null(Z+L)))[1:]:
        t=[v for j,v in enumerate(terms,16) if h>>j&1]
        cols=[sum(u^v for u in t if u.bit_count()==3 and u&v==v) for v in terms if v.bit_count()==2]
        top=rank(cols)
        assert top>=3
        if top==3:
            f=[sum(int(x&v==v) for v in t)%2 for x in range(256)]
            z=[u for u in range(256) if all(f[i]^f[i^u]==f[0]^f[u] for i in range(256))]
            ess=8-rank(z)
            assert ess>4
            hist[top,ess]+=1
        else:hist[top,None]+=1
    print('Base eight, cubic support and essential check',dict(sorted(hist.items())))
    A=trans(X,8)
    a,b,c,d,e,f,g=[linear(A,x) for x in [17,34,68,136,160,240,153]]
    p=a&c;q=b&d;r=(a^c)&(b^d)
    even=((e^a^r^q)&(f^c^d^p^q))^r^g
    assert even==sum(1<<i for i in range(0,256,2))
    def split(mask):
        if mask.bit_count()==1:return 0
        B=A+[p,q,r]
        for t in null([(x^(x>>128))&mask for x in B]):
            z=linear(B,t)&mask
            if z and z!=mask:return 1+split(z)+split(z^mask)
        raise AssertionError("unsplit")
    e=even&((1<<128)-1)
    assert 4+split(e)+split(((1<<128)-1)^e)==130
    print('Order 8 upper 130 | lower by projection to order 9')
def proof():
    data=[]
    for k in range(8,18):
        text,meta=family['check'](k)
        X=windows(text,k);m=len(X)//2
        L=meta['L'];reps=family['lift'](k)
        assert rank([v^reps[0] for v in reps])==k
        mate=dict(zip(X,X[m:]+X[:m]))
        assert len(mate)==2*m and rank([x^y for x,y in mate.items()])==k
        for j in range(L):
            assert len({v^mate[v] for v in X[j::L]})==1
        if k==8:test8(X)
        else:
            def drop(x):return (x^x>>1)&(m-1)
            assert all(drop(mate[x])==prior[drop(x)] for x in X)
            assert all((mate[x]^mate[x^(2*m-1)])==2*m-1 for x in X)
            # The new invariant bit separates the two lifted pairs.
            tau=sum(1<<i for i in range(k-1) if i&(k-2)==i)
            labels=set()
            for x,t in mate.items():
                y=drop(x);z=prior[y]
                assert bit(tau&(y^z))
                f=bit(tau&y)&((x^t)&1)
                assert ((x^f)&1)==((t^(bit(tau&z)&((x^t)&1)))&1)
                labels.add((min(y,z),(x^f)&1))
            assert len(labels)==m
        prior=mate
        data.append([k,m+1 if k>9 else m+2,m+2,m-1])
        print('Order',k,'spanning sections',L,'pairs',m,'upper',m+2)
    package('orders',data)
    print('PASS')
if __name__=='__main__':proof()
