"""Finite reversible classifier with prescribed blank returns for regular promises.
A machine is (number of nodes, initial, finals, [(source,letter,destination)]).
Lowercase letters generate permutations, uppercase means inverse. Empty is silence.
"""
from residual import *
from itertools import permutations
empty=(1,0,[],[])
def word(s):
    return len(s)+1,0,[len(s)],[(j,x,j+1) for j,x in enumerate(s)]
def reverse(G):
    n,i,F,E=G
    return n+1,n,[i],[(v,a.swapcase(),u) for u,a,v in E]+[(n,'',v) for v in F]
def append(G,H):
    n,i,F,E=G;m,j,Z,Q=H
    return n+m,i,[n+x for x in Z],E+[(x,'',n+j) for x in F]+[(n+u,a,n+v) for u,a,v in Q]
def returns(G):
    # Spell (R union R^-1)* literally, so even an untrimmed input is safe.
    L=[]
    n=1
    for m,i,K,E in [G,reverse(G)]:
        L.extend([(0,'',i+n)]+[(f+n,'',0) for f in K]+[(a+n,b,c+n) for a,b,c in E])
        n+=m
    return n,0,[0],L
def close(n,U):
    W=[{i} for i in range(n)]
    for i,j in U:W[i].add(j)
    for k in range(n):
        for j in range(n):
            if k in W[j]:W[j]|=W[k]
    return W
def obstruction(G,augment=True):
    n,s,F,L=G
    W=close(n,[(i,j) for i,a,j in L])
    if augment:L=L+[(j,a.swapcase(),i) for i,a,j in L if i in W[j]]
    V=close(n,[(i,j) for i,a,j in L if not a])
    while True:
        more=[(i,l) for i,a,j in L if a for k,b,l in L if a==b.swapcase() and k in V[j] and l not in V[i]]
        if not more:return any(v in V[s] for v in F)
        V=close(n,more+[(j,k) for j,Z in enumerate(V) for k in Z])

def endpoints(G,gate):
    n,i,K,L=G
    seen={(i,0)};q=list(seen)
    for v,x in q:
        for u,b,w in L:
            if u!=v:continue
            y=gate[b][x] if b else x
            if (w,y) not in seen:seen.add((w,y));q.append((w,y))
    return {x for v,x in seen if v in K}
def solve(labels,R=empty):
    for (a,G),(b,H) in combinations(labels.items(),2):
        D=append(append(returns(R),G),reverse(H))
        if obstruction(D):
            return dict(status='impossible',pair=[a,b],direct=obstruction(D,False))
    names=sorted({a.lower() for G in [R,*labels.values()] for _,a,_ in G[3] if a})
    n=1
    while True:
        for r in product(permutations(range(n)),repeat=len(names)):
            f=dict(zip(names,r))
            for a,w in zip(names,r):f[a.upper()]=tuple(w.index(j) for j in range(n))
            if endpoints(R,f)-{0}:continue
            sets={k:sorted(endpoints(G,f)) for k,G in labels.items()}
            if all(not set(u)&set(v) for u,v in combinations(sets.values(),2)):
                return dict(status='yes',size=n,permutations=f,answers=sets)
        n+=1
def tests():
    odd=(2,0,[1],[(0,'a',1),(1,'a',0)])
    even=(2,0,[0],odd[-1])
    pos=(2,0,[1],[(0,'a',1),(1,'a',1)])
    loop=(2,0,[1],[(0,'a',0),(0,'b',1)])
    cases={
      'start':(dict(pending=word(''),done=pos),empty),
      'parity':(dict(even=even,odd=odd),even),
      'evenReset':(dict(even=even,odd=odd),word('a')),
      'cancel':(dict(real=word('abB'),fake=word('a')),empty),
      'copy':(dict(real=word('ab'),fake=word('ab')),empty),
      'live':(dict(real=word('ab'),fake=word('ac')),word('abBA')),
      'loop':(dict(early=word('Ab'),late=loop),empty),
      'cycle':(dict(origin=word(''),one=word('a'),two=word('aa')),word('aaa'))}
    out={k:solve(*v) for k,v in cases.items()}
    assert [v.get('size',0) for v in out.values()]==[0,2,0,0,0,2,0,3]
    assert not out['loop']['direct'] and not out['start']['direct']
    save('receiver',dict(inputs=cases,results=out))
    print('Eight regular services with silence, cancellation, loops, receipt substitution and reset tests')
if __name__=='__main__':
    if len(sys.argv)==1:tests()
    else:
        obj=json.loads(Path(sys.argv[1]).read_text())
        print(json.dumps(solve(obj['labels'],obj.get('reset',empty))))
