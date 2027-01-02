"""Enumerate unlabelled F18 charts by exact isomorphism."""
from pathlib import Path
import sys,os
root=Path(__file__).resolve().parent
sys.path.insert(0,str(root.parent/'encounter'))
from contextlib import chdir
with chdir(root.parent/'encounter'):
    from edge import *
def orbit():
    buckets=defaultdict(list);V=[];A=[]
    def number(M):
        h=shape(M)
        for i in buckets[h]:
            if next(maps(M,V[i]),None)!=None:return i
        i=len(V);V.append(M);buckets[h].append(i);return i
    number(gram(BANKS['E']))
    for M in V:
        A.append({(i,j):number(act(M,i,j)) for i,j in OFFERS if M[i]>>j&1})
    u=number(gram(BANKS['U']))
    assert len(A)==len(V)
    assert len(V)==1242 and len(buckets)==1235 and u==590
    print(len(V),len(buckets),u)
    D=[set(a.values())for a in A]
    def bfs(i):
        q=[i];dist={i:0}
        for z in q:
            for j in D[z]:
                if j not in dist:q.append(j);dist[j]=1+dist[z]
        assert len(dist)==len(V)
        return dist
    C=Counter()
    for i in range(len(V)):
        dist=bfs(i);C[max(dist.values())]+=1
        if i in (0,u): print(i,sorted(Counter(dist.values()).items()))
    print('eccentricities',sorted(C.items()))
    assert C==Counter({5:41,6:637,7:445,8:101,9:18})
    assert all(i in D[j] for i in range(len(V)) for j in D[i])
    dist=[bfs(0),bfs(u)]
    def path(m,t):
        d=bfs(t);w=[];v=m
        while d[number(v)]:
            h=d[number(v)]
            a=next(e for e in OFFERS if d[number(act(v,*e))]==h-1)
            w.append(a);v=act(v,*a)
        assert list(maps(v,V[t]))
        return fmt(w)
    demo=[];assigned={}
    for n,w in words.items():
        M=gram(opening(n));i=number(M)
        rep=[number(gram(apply(opening(n),w[:d])))for d in range(len(w)+1)]
        print(n,[dist[int(n!='E')][v]for v in rep])
        for d,r in enumerate(rep):
            addr=(n if d else ('E'if n=='E'else 'U'))+str(d)
            assert assigned.setdefault(r,addr)==addr
        demo.append(dict(bank=n,ids=rep,shortcuts=[path(M,t)for t in rep]))
    assert len(assigned)==39
    delta={}
    for scope in ['E','U','combined']:
        sel={v:t for v,t in assigned.items()if scope=='combined' or (t[0]=='E')==(scope=='E')}
        def td(a,b):return abs(int(a[1:])-int(b[1:])) if a[0]==b[0] else int(a[1:])+int(b[1:])
        levels={};jump=0
        for j,a in sel.items():
            d=bfs(j)
            for k,b in sel.items():
                if j==k:continue
                val=td(a,b)
                if d[k] not in levels or val>levels[d[k]][0]:
                    levels[d[k]]=[val,a,b,path(V[j],k)]
                jump=max(jump,(val+d[k]-1)//d[k])
        print(scope,'jump',jump,'envelope',sorted(levels.items()))
        delta[scope]=[jump,levels]
    print('edges',sum(map(len,D)),sum(i in s for i,s in enumerate(D)))
    print('distance E U',dist[0][u], 'covering radius',max(map(min,zip(*([d[i] for i in range(len(V))]for d in dist)))))
    # Every directed offer can be recovered from the representative for exploration.
    save('metric',dict(grams=V,edges=[sorted(t) for t in D],service=demo,bounds=delta,
                        E=[dist[0][i] for i in range(len(V))],U=[dist[1][i] for i in range(len(V))]))
if __name__=='__main__':orbit()
