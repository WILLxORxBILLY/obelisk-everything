"""A census by triple incidence and binary elimination, independent of the packet determinant code."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import sys,json

def add(it):
    s=0
    for x in it:s^=x
    return s
def dot(x,y):return (x&y).bit_count()%2
def apply(M,x):return add(v for i,v in enumerate(M) if x>>i&1)
def rank(M):
    piv={}
    for x in M:
        while x:
            if (i:=x.bit_length()) not in piv:piv[i]=x;break
            x^=piv[i]
    return len(piv)
def fail(M):return rank([apply(M,y)^y for y in M])
def product(W,x,y):return add(v for v in W if dot(v,x) and dot(v,y))
E=[1,2,4,8,16,32]
B=[36,20,11,4,2,1]
def polar(v,w):return dot(apply(B,v),w)
def charge(v):return (v.bit_count()+sum((h&v&(i-1)).bit_count() for i,h in zip(E,B) if v&i))%2
P={v for v in range(64) if charge(v)}
def close(A):
    X=set(A)
    while True:
        Y=X|{x^y for x,y in combinations(X,2) if polar(x,y)}
        if X==Y:return X
        X=Y
def cube(d):
    # Triples not involving axis five are free. Complete each pair by the unit equation.
    A=[[v if i==j else 0 for i,v in enumerate(E)] for j in range(6)]
    for bit,T in enumerate(combinations(range(5),3)):
        if d>>bit&1:
            for s in combinations((*T,5),3):
                for k in s:
                    i,j=sorted(set(s)-{k})
                    A[i][j]^=1<<k;A[j][i]^=1<<k
    return A
def mul(A,x):return [apply(row,x) for row in A]
def termset(A):return [sum(s)for s in combinations(E,3) if apply(mul(A,s[0]),s[1])&s[2]]
def synth(n,H):
    full=(1<<n)-1;K=full^H
    return [1<<i for i in range(n) if K>>i&1]+[K,H]+[full^(1<<i) for i in range(n) if H>>i&1]
moments=[s for k in (1,2,3) for s in combinations(E,k)]
def column(v):return add(1<<i for i,t in enumerate(moments) if v&sum(t)==sum(t))
def target(A):
    return add(1<<i for i,t in enumerate(moments) if apply(mul(A,t[0]),t[1] if len(t)>1 else t[0])&t[-1])
def system():
    piv={};kernel=[]
    for v in sorted(P):
        t=column(v);w=1<<v
        while t:
            h=t.bit_length()
            if h not in piv:piv[h]=(t,w);break
            u,m=piv[h];w^=m;t^=u
        else:kernel.append(w)
    assert len(P)==36 and len(piv)==35 and kernel==[sum(1<<i for i in P)]
    return piv
def solve(piv,t):
    w=0
    while t:
        if t.bit_length() not in piv:return []
        u,m=piv[t.bit_length()];w^=m;t^=u
    return sorted([sorted(v for v in P if (w>>v&1)==k) for k in (0,1)],key=len)
def orthogonal(pool,F=()):
    if len(F)==6:yield F;return
    for j,x in enumerate(pool):
        yield from orthogonal([y for y in pool[j+1:] if not dot(x,y)],F+(x,))
def readword(W):
    return add(1<<i for i,(a,b,c) in enumerate(combinations(E[:5],3)) if dot(product(W,a,b),c))
def main():
    piv=system()
    good={readword(F):F for F in orthogonal([v for v in range(64) if v.bit_count()%2])}
    assert len(good)==32
    false=[];hist=Counter();real=[];admit=[]
    for d in range(1024):
        A=cube(d);S=solve(piv,target(A))
        for W in S:
            assert add(column(v) for v in W)==target(A)
        if S:admit.append(d)
        assert mul(A,63)==E and all(apply(A[i],v)==v for i,v in enumerate(E))
        defects=[]
        for x in range(64):
            M=mul(A,x);df=fail(M)
            assert df==rank(M)+rank([u^v for u,v in zip(M,E)])-6
            assert df%2==0 and apply(M,x)==x
            hist[df]+=1;defects.append(df)
        assert (max(defects)==0)==(d in good)
        if any(defects[x] for x in E):continue
        if S:
            assert all(close(W)==P for W in S)
            real.append(d)
        if d in good:continue
        hits=[x for x in range(64) if defects[x]]
        matches=[h for h in range(64) if h.bit_count()==3 and
                 all((t in termset(A))==((t&h).bit_count()>=2) for t in map(sum,combinations(E,3)))]
        assert len(matches)==1
        H=matches[0];K=H^63;W=sorted(synth(6,H))
        assert readword(W)==d and add(column(v) for v in W)==target(A)
        assert all(v.bit_count()%2==1 for v in W)
        assert [x for x in range(64) if x&H not in (0,H) and x&K not in (0,K)]==hits
        assert len(hits)==36 and all(defects[x]==2 for x in hits)
        assert all(defects[i^j]==(2 if bool(H&i)!=bool(H&j) else 0) for i,j in combinations(E,2))
        if S:assert S[0]==W and len(S[1])==28
        false.append(dict(id=d,H=H,slots=W,positive=bool(S),bad=hits))
    assert len(admit)==32 and real==[0,75,656,800] and len(false)==20
    pairs=list(map(sum,combinations(E,2)))
    panels=[s for s in combinations(pairs,3) if all(set(s)&set(d['bad']) for d in false)]
    assert len(panels)==255 and not any(all(set(s)&set(d['bad']) for d in false) for s in combinations(pairs,2))
    print('All 65536 slices | rank excess histogram',sorted(hist.items()))
    print('Basis pass 52 | frames 32 | false 20 | every false form has 36 failures of rank two')
    print('Positive moment system rank 35 of 36 | soluble 32 of 1024 | basis pass',real)
    print('Three pair panels',len(panels),'| first',panels[0])
    for row in false:print(row['id'],'H',row['H'],'eight profiles',row['slots'],'positive realization',row['positive'])
    for n in range(6,13,2):
        checks=0
        for h in range(3,n-2,2):
            H=(1<<h)-1;K=((1<<n)-1)^H;W=synth(n,H);F=[1<<i for i in range(n)]
            assert [product(W,e,e) for e in F]==F
            for x in range(1<<n):
                u=(x&H)^(H if dot(H,x) else 0);v=(x&K)^(K if dot(K,x) else 0)
                M=[product(W,x,e) for e in F]
                for e,c in zip(F,M):
                    assert apply(M,c)^c==(u*dot(v,e))^(v*dot(u,e))
                checks+=1
        print('Rank',n,'| ordered block-size and mask cases',checks)
    data=json.dumps(dict(rows=B,positive=sorted(P),real=real,admit=admit,frames=good,false=false,panels=panels),
                    separators=(',',':'))+'\n'
    out=Path('forms.json')
    if '--write' in sys.argv:out.write_text(data)
    assert data==out.read_text()
if __name__=='__main__':main()
