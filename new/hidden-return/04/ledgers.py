"""One permutation, either or both directions callable. Synchronized atom obligations."""
from controls import write,save
from itertools import combinations,product
from fractions import Fraction as F
from collections import defaultdict,deque
def subsets(items):
    for r in range(len(items)+1):yield from combinations(items,r)
def check(spec,weights):
    # item (q,S) requests all futures from the conditional mixture on atoms in S.
    # For a single action the exact balanced-flow test is a directed cycle.
    k=len(weights)
    start=('r',tuple(range(k)))
    def opts(item,letter,colors):
        q,S=item
        if (q,letter) not in spec:return set()
        law=spec[q,letter]
        Z=sum(weights[i] for i in S)
        ans=set()
        for y in range(2):
            J=tuple(i for i in S if colors[i]==y)
            if sum(weights[i] for i in J)!=Z*law.get(y,(0,''))[0]:return None
            if J:ans.add((law[y][1],J))
        return ans
    maps=list(product(range(2),repeat=k))
    items={start}
    while True:
        nxt=items|{w for v in items for a in 'ab' for m in maps for w in opts(v,a,m) or ()}
        if nxt==items:break
        items=nxt
    valid=[]
    for P in subsets(sorted(items)):
        need={}
        for a in 'ab':
            need[a]=[]
            for m in maps:
                post=[opts(v,a,m) for v in P]
                if None not in post:need[a].append((m,set().union(*post)))
        if all(need.values()):valid.append((set(P),need))
    def arrow(i,j):
        return next((m for m,J in valid[i][1]['a'] if J<=valid[j][0]),None)
    def reverse(i,j):
        return next((m for m,J in valid[j][1]['b'] if J<=valid[i][0]),None)
    V=range(len(valid))
    G={(i,j):(arrow(i,j),reverse(i,j)) for i in V for j in V}
    G={e:labels for e,labels in G.items() if None not in labels}
    best=[]
    for r in V:
        if start not in valid[r][0]:continue
        Q=deque([[r]]);seen={r}
        while Q:
            path=Q.popleft()
            if (path[-1],r) in G:
                if not best or len(best)>len(path):best=path
                break
            for j in V:
                if j not in seen and (path[-1],j) in G:
                    Q.append(path+[j]);seen.add(j)
    cert=[]
    if best:
        for i,j in zip(best,best[1:]+best[:1]):
            cert.append(dict(P=sorted(valid[i][0]),a=G[i,j][0],back_at_next=G[i,j][1]))
    return dict(items=len(items),vertices=len(valid),arrows=len(G),cycle=len(best),cert=cert)
def run():
    both={0:(F(1,2),'x'),1:(F(1,2),'y')}
    def pure(y,q):return {y:(1,q)}
    examples={
        'hold':({('r','a'):both,('x','a'):pure(0,'x'),('y','a'):pure(1,'y')},1),
        'alternating':({('r','a'):both,('x','a'):pure(1,'y'),('y','a'):pure(0,'x')},2),
        'overwrite':({('r','a'):both,('x','a'):pure(0,'x'),('y','a'):pure(0,'x')},0),
        'undo-consistent':({('r','a'):both,('x','b'):pure(0,'u'),('y','b'):pure(0,'v'),
                            ('u','a'):pure(0,'x'),('v','a'):pure(1,'y')},1),
        'undo-opposite':({('r','a'):both,('x','b'):pure(0,'u'),('y','b'):pure(0,'v'),
                          ('u','a'):pure(1,'y'),('v','a'):pure(0,'x')},0),
        'redraw':({('r','a'):{0:(F(1,2),'r'),1:(F(1,2),'r')}},0)}
    out={}
    for name,(graph,length) in examples.items():
        r=check(graph,[F(1,2)]*2)
        assert r['cycle']==length,(name,r)
        out[name]=r
    save('ledgers',out)
    print('synchronized ledger cycles', {s:r['cycle'] for s,r in out.items()})
if __name__=='__main__':run()
