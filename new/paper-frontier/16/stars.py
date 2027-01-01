"""Uniform kernel elements on every star, including both parities of N."""
from itertools import combinations
import json
def target(n,p):
    if not 2<=p<=n-2:return None
    if n%4==1 and p%4 in (2,3):return 12 if n==5 else n*(n-1)//2
    if n%4==2 and p%4==3:
        k=n//2
        return k*(k-1)+(6 if k==5 or k%4==3 else 2)
def lift(T):
    n=max(T)+1;v=list(range(n));ix=v[:];K=set();w=[]
    assert T[0]==T[-1]==0
    for i,j in zip(T,T[1:]):
        assert i!=j and v[0]==i
        K^={tuple(sorted((i,j)))}
        a=ix[j];v[0],v[a]=j,i;ix[i],ix[j]=a,0;w.append(a-1)
    assert v==list(range(n))
    return w,K
def patch(m):
    assert m>=3 and m%2
    # Three old labels 4,5,6. Inflate 4. Then place the new quartet last.
    P=[0,6,3,1,2,4,3,5,1,0,2,6,1,4,0,3,2,5,0]
    a=0;out=[]
    for i,x in enumerate(P):
        if x!=4:out.append(x);continue
        for j in range(m-2):
            if j:out.append(P[i+1] if j%2 else P[i-1])
            out.append(6+m-2-j if a else 7+j)
        a+=1
    def rename(x):return x+m if x<4 else x-5
    return [rename(i) for i in out]
def join(w,t):
    i=t.index(w[0])
    return w+t[i+1:]+t[1:i+1]
def extend(w,m,n,shift=0):
    for a in range(m,n,4):
        t=[x+shift for x in patch(a)]
        idx=w.index(shift)
        w=w[:idx]+join(w[idx:idx+1],t)+w[idx+1:]
    return w
def small():
    # Convert the twelve actual spokes ABCABDCBDACD to successive center labels.
    v=list(range(5));T=[0]
    for c in 'ABCABDCBDACD':
        i=ord(c)-64
        v[i],v[0]=v[0],v[i];T.append(v[0])
    return T
def clique(n):
    if n==5:return small()
    return extend([0,1,3,5,1,4,6,7,2,4,3,7,0,8,5,4,0,2,6,5,2,8,3,6,1,8,6,0,3,2,1,7,8,4,7,5,0],9,n)
def construct(n):
    if n%2:return clique(n)
    k=n//2
    if k%4==1:
        a=clique(k)
        return a+[v+k for v in a]+[0]
    T=[x if x<3 else x+k-3 for x in [0,3,5,2,1,4,3,0,2,5,4,1,0]]
    return extend(extend(T,3,k),3,k,k)
def census():
    counts={}
    def visit(v,edges):
        if not edges:
            assert v[0]==0
            h=sum(i!=x for i,x in enumerate(v))
            counts[h]=counts.get(h,0)+1
        for i in range(1,len(v)):
            e=tuple(sorted([v[0],v[i]]))
            if e in edges:
                z=v[:];z[0],z[i]=z[i],z[0]
                visit(z,edges-{e})
    visit(list(range(5)),set(combinations(range(5),2)))
    assert 0 not in counts
    return counts
def main():
    data={}
    for n in range(4,103):
        p=2 if n%2 else 3
        if not target(n,p):continue
        T=construct(n);w,K=lift(T)
        assert len(w)==target(n,p)
        assert K=={(i,j) for i,j in combinations(range(n),2) if n%2 or i//(n//2)==j//(n//2)}
        if n<=14:
            for j in range(1,n):
                assert all(sum(e in K for e in combinations(s,2))%2 for s in combinations(range(n),j))==bool(target(n,j))
        data[n]=dict(length=len(w),edges=len(K),tour=T if n<=26 else [],spokes=w if n<=26 else [])
    print(json.dumps(dict(stars=data,five=census()),separators=(',',':')))
if __name__=='__main__':main()
