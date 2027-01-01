"""Construct actual seven-factor trace words in the growing path family."""
from data import *
from collections import deque
E=[0,4,1,2,5,3];core=sum(1<<i for i in E)
def indices(v):
    while v:
        x=v&-v;v-=x;yield x.bit_length()-1
def make(L):
    assert L%4==0
    G=[16,28,98,2,3,68,36]+[0]*L
    for j in range(7,len(G)):
        i=3 if j==7 else j-1
        G[i]|=1<<j;G[j]|=1<<i
    r=108+sum(1<<j for j in range(8,len(G),2))
    assert not mul(G,r) and len(basis(G))==len(G)-1
    def contact(h):return reduce(xor,(G[i]for i in indices(h)),0)
    def corepath(h,goal):
        q=[(0,[])];seen={0}
        for x,W in q:
            if goal(x):return W
            for i in indices((h^contact(x))&core):
                y=x^(1<<i)
                if y not in seen:seen.add(y);q.append((y,W+[i]))
        raise ValueError(h)
    def shortest(i,A,target):
        q=[(i,[])];seen=1<<i
        for j,W in q:
            if (target>>j)&1:return W+[j]
            for k in indices(G[j]&A&~seen):
                seen|=1<<k;q.append((k,W+[j]))
        raise ValueError(i)
    def root(x):
        h=contact(x);W=[];A=(1<<len(G))-1
        def fire(B):
            nonlocal h,x
            for j in B:
                assert (h>>j)&1
                h^=G[j];x^=1<<j;W.append(j)
        for i in range(len(G)-1,5,-1):
            if x>>i&1:fire(shortest(i,A,h)[::-1])
            if not(h&A&~(1<<i)):
                assert (h>>i)&1
                p=shortest(i,A,core)[:-1];fire(p)
                a=h&core;fire(corepath(a,lambda z:z and not bit(a&z)))
                fire(p[::-1])
            A^=1<<i;assert not(x&~A) and h&A
        fire(corepath(h,lambda z:(z^x).bit_count()==1))
        return W+[x.bit_length()-1]+W[::-1]
    x,y,z=1,8,32
    pieces=[root(v) for v in [x,y,z,x^y^r,x^z^r,y^z^r,x^y^z]]
    w=sum(pieces,[]);X=[0]*len(G);mask=phi=0
    for i in w:
        X[i]^=(1<<i)^reduce(xor,(X[j] for j in indices(G[i])),0)
        if (i==3)^bit(mask&G[i]):
            mask^=1<<i
            if i>=7 or i==3:
                j=0 if i==3 else i-6
                a=(mask>>(3 if j==0 else i))&1
                c=(mask>>(j+7))&1
                phi+=1 if a^c else -1
    assert X==[r*((r>>i)&1)for i in range(len(G))]
    assert mask==r and phi==(L+1)*(L+2)//2
    return dict(d=L+8,g=G,cost=len(w),bound=phi,parts=list(map(len,pieces)),w=w)
if __name__=='__main__':
    data=[]
    for L in [*range(0,65,4),96,128,192,256,384,512]:
        a=make(L)
        if L>64:del a['w'],a['g']
        data.append(a)
    print(json.dumps(data,separators=(',',':')))
