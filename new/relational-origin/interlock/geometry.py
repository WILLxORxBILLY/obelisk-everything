"""Rebuild the joint 10-case atlas in grade coordinates and test every cut."""
from core import *
from collections import deque
import hashlib
def transform(A,G):return tuple(sorted(G[a] for a in A))
def operator(word):
    g=list(range(256))
    for a in word:g=[v^a if B[v][a]else v for v in g]
    return g
def chartspace():
    src=[24,205,242,132,96,144,72,88,152,219]
    dual=[sum(b<<j for j,b in enumerate(B[i][p] for p in ROSTER['E']))for i in range(256)]
    seed=tuple(sorted(dual.index(i) for i in src))
    for a in range(256):
        assert sum(B[a][i]for i in seed)%4==2*C[a][a]
        assert all(sum(B[a][i]*B[b][i]for i in seed)%2==B[a][b] for b in ROSTER['E'])
    gens=[operator([i])for i in ROSTER['E']]
    charts={seed};todo=deque(charts)
    while todo:
        s=todo.popleft()
        for p in gens:
            r=transform(s,p)
            if r not in charts:charts.add(r);todo.append(r)
    assert len(charts)==12096
    data='\n'.join(','.join(map(str,r))for r in sorted(transform(s,dual)for s in charts))+'\n'
    digest=hashlib.sha256(data.encode()).hexdigest()
    assert digest=='2e33e85d7ba2e12a3db925b921e36bc6ad78b0670cf62ef3d734997f2fb37fe2'
    print('12,096 sorted covector charts, canonical SHA-256',digest)
    return charts,dual
def orbits(space,gens):
    left=set(space);hist=Counter()
    while left:
        todo=[left.pop()]
        for v in todo:
            for g in gens:
                u=transform(v,g)
                if u in left:left.remove(u);todo.append(u)
        hist[len(todo)]+=1
    return sorted(hist.items())
def check(t,d,space,dual):
    A=[abs(x)for x in d['actors']]
    byR={};byS={};witness={};hist=Counter();R=d['ring'];rel=[]
    for n,c in enumerate(d['cuts']):
        cuts=d['cuts'][n:]+d['cuts'][:n]
        x,y=abs(c['x']),abs(c['y'])
        def ret(e):
            w=[A[u['k']]for u in cuts if u['owner']==e]
            g=operator(w)
            k=(c['r'],c['s'])[e]
            D=(byR,byS)[e]
            assert D.setdefault(k,g)==g
            a=(x,y)[e];assert g[a]==a
            return g
        F,G=ret(0),ret(1)
        if c['s'] not in witness:
            fixed=[s for s in space if transform(s,G)==s]
            assert len(fixed)==1
            witness[c['s']]=fixed[0]
        W=witness[c['s']]
        p=next(a for a in range(1,256)if operator([a])==F)
        assert all(B[p][a]==B[x][a] for a in A)
        assert sum(B[p][a] for a in W)==(6 if c['owner']else 2)
        assert (transform(W,F)==W)==bool(B[x][y])==bool(1-c['owner'])
        assert transform(W,G)==W
        rel.append({'z':p,'cases':list(W),'cols':transform(W,dual),'image':transform(W,F)})
        if c['d'] in (0,1,2) and c['d'] not in hist:
            print(t,'d',c['d'],'<F,G> orbits',orbits(space,[F,G]))
        hist[c['d']]+=1
    assert len(set(witness.values()))==7
    for n,c in enumerate(d['cuts']):
        v=witness[c['s']];u=witness[d['cuts'][(n+1)%49]['s']]
        if c['owner']:
            assert transform(v,operator([A[c['k']]]))==u and len(set(v)&set(u))==4
        else:assert u==v
    allhist=orbits(space,list(byR.values()))
    assert allhist==orbits(space,[operator([a])for a in A])
    print(t,'all origins',allhist)
    return rel
if __name__=='__main__':
    S,D=chartspace()
    save('geometry.json',json.dumps({k:check(k,d,S,D)for k,d in json.load(open('pair.json')).items()},separators=(',',':'))+'\n')
