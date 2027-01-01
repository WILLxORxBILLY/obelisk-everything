"""Independent uniform-minus, feature closure, dependence and winding controls."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path.cwd()))
from group import *
from trees import inv as loop,edge
def closure(G,h):
    def feature(x):
        v=2*x+1
        for i,j in combinations(range(len(G)),2):v=v*2+((x>>i)&(x>>j)&1)
        return v
    B={};Q=[0];take(B,feature(0))
    for x in Q:
        for i,g in enumerate(G):
            if (h>>i^(x&g).bit_count())&1:
                y=x^(1<<i)
                if take(B,feature(y)):Q.append(y)
    assert rank(feature(x) for x in generators(G,h)[0])==len(Q)
    return Q
def star5():
    q=[(list(range(5)),0,[])];seen={(tuple(range(5)),0)}
    for a,k,w in q:
        if k==1023 and a==list(range(5)):return w
        for i in range(1,5):
            b=a.copy();b[0],b[i]=b[i],b[0]
            z=k^edge(b[i],b[0]);t=(tuple(b),z)
            if t not in seen:seen.add(t);q.append((b,z,w+[i-1]))
def tour(n,L):
    a=list(range(n));w=[]
    for x in L[1:]:
        j=a.index(x);assert j
        w.append(j-1);a[0],a[j]=a[j],a[0]
    return w
def circle(n):
    # Edge index i joins i to its clockwise successor.
    G=graph(n,[(i,(i+1)%n) for i in range(n)])
    P=[i for i in range(n) if i%2]
    h=sum(((i in P)^((i+1)%n in P))<<i for i in range(n))
    Q,S=generators(G,h)
    W=[]
    for j in range(1,n):
        x=list(range(j));y=list(range(n-1,j-1,-1))
        w=(x+x[-2::-1]+y+y[-2::-1])*2
        assert len(w)==4*n-4
        z=tuple(2*i for i in range(len(Q)))
        for i in w:z=times(z,S[i])
        def occ(t,i):return (i in P)^((t>>i^t>>((i-1)%n))&1)
        assert all(a==2*i+int(occ(t,0)^occ(t,j)) for i,(a,t) in enumerate(zip(z,Q)))
        W.append(sum((a&1)<<i for i,a in enumerate(z)))
    assert rank(W)==n-1
    return [len(Q),len(w),rank(W)]
def main():
    w=star5()
    assert len(w)==12 and loop(w,star(5))==1023
    u=tour(9,[0,1,3,5,1,4,6,7,2,4,3,7,0,8,5,4,0,2,6,5,2,8,3,6,1,8,6,0,3,2,1,7,8,4,7,5,0])
    assert len(u)==36 and loop(u,star(9))==2**36-1
    assertions=0
    for n in range(1,5):
        E=list(combinations(range(n),2))
        for m in range(1<<len(E)):
            G=graph(n,[e for i,e in enumerate(E) if m>>i&1])
            for h in range(1<<n):closure(G,h);assertions+=1
    # Four silent columns. Bit 4 represents a central sign only in dependent charts.
    cases=[]
    for a in (8,7,23):
        V={0}
        for x in (1,2,4,a):V|={x^v for v in V}
        cases.append([len({x&15 for x in V}),len(V)])
    assert cases==[[16,16],[8,8],[8,16]]
    print(json.dumps(dict(uniform5=w,uniform9=u,features=assertions,hidden=cases,
                          ring={n:circle(n) for n in range(3,14,2)}),indent=1))
if __name__=='__main__':main()
