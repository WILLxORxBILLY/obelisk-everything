"""Nine-site active window. Costs are exact only within recursive restoration."""
import heapq,sys,pathlib
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from flow import *
def cycles(g):
    return [(0,)+p for p in it.permutations(range(1,8))
            if all(B(1<<a,1<<b,g)for a,b in zip([0,*p],[*p,0]))]
def build(X,t):
    maps=[];cost={X[0]:0}
    for j,x in enumerate(X[1:],1):
        dist={x:0};parent={};Q=[(0,x)]
        while Q:
            r,u=heapq.heappop(Q)
            if r!=dist[u]:continue
            for a,w in cost.items():
                v=t[a][u];c=r+2*w+1
                if c<dist.get(v,10**40):
                    parent[v]=(u,a);dist[v]=c;heapq.heappush(Q,(c,v))
        maps.append(parent);cost=dist
    assert len(cost)==120
    def seek(i,y):
        seq=[]
        while y!=X[i]:
            y,b=maps[i-1][y];seq.append(b)
        for a in reversed(seq):
            p=list(seek(i-1,a))
            yield from p;yield i;yield from reversed(p)
    return cost,seek
def main():
    assert not set(cycles(E))&set(cycles(U))
    for g in E,U:
        C=cycles(g);O=[a for a in range(256)if charge(a,g)]
        t={a:{x:T(a,x,g)for x in O}for a in O}
        H=[]
        for p in C:
            tab=[]
            for i in range(8):
                X=[1<<j for j in (p+p)[i:i+9]]
                cost,_=build(X,t)
                tab.append((max(cost.values()),sum(cost.values())))
            H.append((max(a for a,b in tab),sum(b for a,b in tab),p,tab))
        m,total,p,tab=min(H)
        print('opening',g[0],'cycles',len(C),'optimum',m,total,p,'range',m,max(h[0] for h in H))
        print('by start (max,total)',tab)
        for i in range(8):
            X=[1<<j for j in (p+p)[i:i+9]]
            cost,f=build(X,t)
            for a in O:
                seq=list(f(8,a));assert len(seq)==cost[a]
                s=X[:]
                for j in seq:
                    u=t[s[j-1]][s[j]];assert u!=s[j];s[j]=u
                assert s==X[:-1]+[a]
                for j in reversed(seq):s[j]=t[s[j-1]][s[j]]
                assert s==X
        print('passed 960 forward and reverse')
if __name__=='__main__':main()
