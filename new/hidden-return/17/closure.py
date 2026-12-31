"""Classify regular cuts followed by stable deterministic partial queries.
JSON input has 'rows' with fields lang, want, read (question to delivered symbol),
optional 'reset' NFA and optional nonnegative 'budget'. Missing reads are illegal.
Letters in NFAs are single lowercase generators, uppercase inverses and '' silence.
"""
from itertools import product, permutations, combinations
from functools import lru_cache
from collections import deque
import json,sys
from pathlib import Path

def nfa(w):
    return (len(w)+1,0,[len(w)],[(i,c,i+1) for i,c in enumerate(w)])
def plus(w):
    n,s,f,e=nfa(w)
    return n,s,f,e+[(n-1,'',s)]
def left(R,L):
    # Fresh reset hub and two separate copies of an arbitrary, possibly untrimmed R.
    n,s,f,e=R;m,t,g,u=L;d=2*n+1
    edges=[(0,'',t+d)]
    for i,c,j in e:edges.extend([(1+i,c,1+j),(1+n+j,c.swapcase(),1+n+i)])
    edges.extend([(0,'',1+s),(1+n+s,'',0)])
    for v in f:edges.extend([(1+v,'',0),(0,'',1+n+v)])
    return d+m,0,[d+i for i in g],edges+[(d+i,c,d+j) for i,c,j in u]
def reach(n,edges):
    W=[{i} for i in range(n)]
    for i,j in edges:W[i].add(j)
    for k in range(n):
        for r in W:
            if k in r:r.update(W[k])
    return W
def reduced(G,invert=True):
    n,s,F,L=G
    assert all(not c or (len(c)==1 and c.isascii() and c.isalpha()) for _,c,_ in L)
    W=reach(n,[(i,j) for i,c,j in L])
    if invert:L=L+[(j,c.swapcase(),i) for i,c,j in L if i in W[j]]
    V=reach(n,[(i,j) for i,c,j in L if not c])
    while True:
        add=[(i,l) for i,c,j in L if c for k,b,l in L if c==b.swapcase() and k in V[j] and l not in V[i]]
        if not add:break
        V=reach(n,add+[(i,j) for i,row in enumerate(V) for j in row])
    # epsilon elimination. Immediate inverse letters are forbidden in the product search.
    D=[{} for _ in range(n)]
    for i in range(n):
        for u,c,j in L:
            if u in V[i] and c:D[i].setdefault(c,set()).update(V[j])
    return s,{i for i in range(n) if V[i].intersection(F)},D
def simultaneous(automata):
    s,F,M=zip(*automata)
    todo=deque([(s,'')]);seen={(s,'')}
    while todo:
        u,w=todo.popleft()
        if all(i in f for i,f in zip(u,F)):return w
        ds=[m[i] for m,i in zip(M,u)]
        for c in sorted(set.intersection(*(set(d) for d in ds))):
            if w and w[-1].swapcase()==c:continue
            for v in product(*(sorted(d[c]) for d in ds)):
                if (v,c) not in seen:
                    seen.add((v,c));todo.append((v,w+c))
    return None

def game(rows):
    @lru_cache(None)
    def opt(S):
        labels={rows[i]['want'] for i in S}
        if len(labels)==1:return 0,dict(stop=next(iter(labels)))
        moves=set.intersection(*(set(rows[i]['read']) for i in S))
        best=None
        for q in sorted(moves):
            parts={}
            for i in S:parts.setdefault(rows[i]['read'][q],[]).append(i)
            if len(parts)<=1:continue
            trees={};d=0
            for a,v in parts.items():
                sub=opt(tuple(v))
                if sub is None:break
                price,t=sub
                trees[a]=t;d=max(d,price+1)
            else:
                if best is None or d<best[0]:best=d,dict(ask=q,child=trees)
        return best
    return opt

def endpoints(G,T):
    n,s,F,L=G
    seen={(s,0)};queue=list(seen)
    for v,x in queue:
        for i,c,j in L:
            if v!=i:continue
            p=(j,T[c][x] if c else x)
            if p not in seen:seen.add(p);queue.append(p)
    return {x for v,x in seen if v in F}
def solve(obj,build=True):
    rows=obj['rows'];R=obj.get('reset',(1,0,[],[]))
    cap=obj.get('budget',len(rows))
    opt=game(rows);A=[reduced(left(R,r['lang'])) for r in rows]
    blocked=[];price=0;critical=None
    for m in range(1,len(rows)+1):
        for S in combinations(range(len(rows)),m):
            if any(set(T)<=set(S) for T in blocked):continue
            w=simultaneous([A[i] for i in S])
            if w is None:
                blocked.append(S);continue
            res=opt(S)
            if res is None or res[0]>cap:
                return dict(status='no',joint=S,word=w,needed=None if res is None else res[0])
            if price<res[0]:price=res[0];critical=dict(joint=S,word=w,tree=res[1])
    out=dict(status='yes',depth=price,critical=critical,separate=blocked)
    if not build:return out
    # Minimize the cut carrier at the best worst-case depth (no scratch counted here).
    names=sorted({c.lower() for g in [R]+[r['lang'] for r in rows] for i,c,j in g[3] if c})
    m=1
    while True:
        for v in product(permutations(range(m)),repeat=len(names)):
            gates=dict(zip(names,v))
            for a,p in zip(names,v):gates[a.upper()]=tuple(p.index(i) for i in range(m))
            if endpoints(R,gates)-{0}:continue
            reached=[endpoints(r['lang'],gates) for r in rows]
            cells={}
            for i in range(m):
                J=tuple(j for j,V in enumerate(reached) if i in V)
                if not J:continue
                t=opt(J)
                if t is None or t[0]>price:break
                cells[i]=dict(rows=J,policy=t[1])
            else:
                out.update(points=m,gates=gates,cells=cells)
                return out
        m+=1

def samples():
    def sample(*items):return dict(rows=[dict(lang=g,want=y,read=r) for g,y,r in items])
    blank=nfa('');a=plus('a')
    examples={'seen':sample((blank,0,{}),(a,1,{})),
              'live':sample((blank,0,{'contact':0}),(a,1,{'contact':1})),
              'mod3':dict(sample(*[(nfa('a'*i),i,{}) for i in range(3)]),reset=nfa('aaa')),
              'inverse':sample((nfa('aA'),1,{}),(blank,0,{})),
              'noReset':sample((nfa('a'),1,{}),(blank,0,{})),
              'reset':dict(sample((nfa('a'),1,{}),(blank,0,{})),reset=nfa('a')),
              'conjugate':sample((nfa('baB'),0,{}),(nfa(''),1,{})),
              'unused':dict(sample((blank,0,{}),(nfa('a'),1,{})),reset=(3,0,[2],[(0,'a',0),(1,'b',2)]))}
    # A single observable parity may combine comparisons from independent cube modules.
    for m in [4,6,8]:
        words=[1<<i for i in range(m-1)]+[(1<<(m-1))-1]
        g=sample(*[(plus('a'+'b'*i+'c'),int(i==0),
                    {str(q):(q&x).bit_count()%2 for q in range(1,2**(m-1))})
                   for i,x in enumerate(words)])
        examples['circuit'+str(m)]=g
        examples['one'+str(m)]=dict(g,budget=1)
    tests={k:solve(v) for k,v in examples.items()}
    for k,v in tests.items():
        if k.startswith('one'):
            assert len(v['joint'])==int(k[3:]) and v['word']=='' and v['needed']==2
        if k.startswith('circuit'):assert v['points']==1 and v['depth']==2
    assert [tests[k].get('points',0) for k in list(examples)[:8]]==[0,1,3,0,2,0,2,2]
    Path('data/languages.json').write_text(json.dumps(dict(examples=examples,results=tests),sort_keys=True)+'\n')
    print('14 regular games including forced 4, 6 and 8 way collisions, partial reads, resets and minimum cut sizes')
if __name__=='__main__':
    if len(sys.argv)==1:samples()
    else:print(json.dumps(solve(json.loads(Path(sys.argv[1]).read_text()))))
