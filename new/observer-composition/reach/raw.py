"""Shortest unfiltered algebraic routes from an opening pair to distance six."""
from search import *
def bare():
    canon=[]
    for v in range(len(V)):
        canon.append({p:min(pair(move(a,p)) for a in A[v])for p in pairs})
    q=[(v,p) for v in range(len(V))for p in set(canon[v].values())if dist(V[v],p)==6]
    d={u:0 for u in q}
    def hops(v,mark):
        for e,k in P[v].items():
            t,p=idx(change(V[v],*e))
            yield k,(t,canon[t][pair(move(p,mark))])
    for a in q:
        for k,t in hops(*a):
            if t not in d:q.append(t);d[t]=d[a]+1
    print('markers',len(q),flush=True)
    def paths(g,h):
        v,p=idx(gram(g));n=(v,canon[v][pair(move(p,h[0]))])
        if not d[n]:yield h;return
        for e in positive(gram(g)):
            x=hit(g,*e)
            u,s=idx(gram(x))
            if d[u,canon[u][pair(move(s,h[0]))]]==d[n]-1:
                yield from paths(x,h+(e,))
    goods=set(good);traces=[]
    for g,e in [(E,(0,1)),(U,(0,1)),(U,(0,7))]:
        stats=Counter();arc=Counter();c=Counter();look={}
        for w in paths(hit(g,*e),(e,)):
            v=g;init=idx(gram(g))[0];T=[init];L=[];marks=opening=trace=True
            for a in w:
                p=idx(gram(v))[1]
                k=P[T[-1]][move(p,a)];L.append(k)
                v=hit(v,*a)
                t,p=idx(gram(v));T.append(t)
                marks=marks and all(pair(move(s,move(p,e)))==pair(move(p,e)) for s in A[t])
                opening=opening and all(move(s,move(p,e))==move(p,e) for s in A[t])
                trace=trace and k in goods
            names=(len(w),T[-1],int(marks),int(opening),int(trace),int(len(T)==len(set(T))))
            c[names]+=1
            arc[tuple(L)]+=1
            look[names]=fmt(w)
            traces.append((g,w,tuple(L)))
            if arc[tuple(L)]==1:print("representative",fmt(w),T,[len(A[t]) for t in T], [i+1 for i,k in enumerate(L)if k not in goods])
        print('raw',g[0],e,'word count per first hit',sum(c.values()),'arc lists',len(arc))
        for n in sorted(c):print(n,c[n],look[n])
    return traces
if __name__=='__main__':bare()
