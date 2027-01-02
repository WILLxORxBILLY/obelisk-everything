"""Synthesize one physical address word for two possible comparison charts."""
import pathlib,sys,heapq
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from flow import *
P=(0,1,2,3,6,7,4,5)
def tables(g):
    O=[x for x in range(256)if charge(x,g)]
    return O,{a:{x:T(a,x,g)for x in O}for a in O}
A,e=tables(E);D,u=tables(U)
def bake(X):
    cost={(X[0],X[0]):0};maps=[]
    for i,x in enumerate(X[1:],1):
        seed=(x,x);dist={seed:0};link={};Q=[(0,seed)]
        # Use cheap calls plus cheapest witness of each new local grade.
        seen=set();acts=[]
        for a,b in sorted(cost,key=lambda k:(cost[k],k)):
            if len(acts)<18 or (0,a)not in seen or (1,b)not in seen:
                acts.append((a,b,2*cost[a,b]+1))
                seen.update([(0,a),(1,b)])
        while Q:
            r,h=heapq.heappop(Q)
            if r!=dist[h]:continue
            y,z=h
            for a,b,w in acts:
                k=e[a][y],u[b][z]
                if r+w<dist.get(k,10**30):
                    link[k]=(h,(a,b));dist[k]=r+w;heapq.heappush(Q,(r+w,k))
        maps.append(link);cost=dist
    def seek(i,v):
        seq=[]
        while v!=(X[i],X[i]):
            v,b=maps[i-1][v];seq.append(b)
        for a in reversed(seq):
            p=list(seek(i-1,a));yield from p;yield i;yield from reversed(p)
    return cost,seek,maps
if __name__=='__main__':
    for k in range(8):
        X=[1<<i for i in (P*3)[k:k+10]]
        cost,f,m=bake(X)
        print(k,len(cost),max(cost.values()),[len(t)+1 for t in m],flush=True)
        assert len(cost)==14400
        # Independent verification of every compressed derivation by induction.
        last={(X[0],X[0]):0}
        for j,link in enumerate(m,1):
            seed=(X[j],X[j]);new={seed:0}
            assert seed not in link
            for v in link:
                z=v;path=[]
                while z not in new:
                    w,a=link[z]
                    assert a in last and z==(T(a[0],w[0],E),T(a[1],w[1],U)) and len(path)<len(link)
                    path.append((z,a));z=w
                c=new[z]
                for z,a in reversed(path):
                    c+=1+2*last[a];new[z]=c
            if j==8 and k==0:print('isolated nine',len(new),max(new.values()));assert len(new)==14400
            last=new
        assert cost==last
        for a in [max(cost,key=cost.get),(1,1),(71,139)if (71,139) in cost else (1,2)]:
            w=list(f(9,a));assert len(w)==cost[a]
            for g,z in zip([E,U],a):
                s=X[:]
                for i in w:s[i]=T(s[i-1],s[i],g)
                assert s==X[:-1]+[z]
                for i in w[::-1]:s[i]=T(s[i-1],s[i],g)
                assert s==X
