"""Finite released-outcome scripts. Exact minimum by root plans and reversible colorings."""
from fractions import Fraction as F
from itertools import combinations,product
from collections import defaultdict
import json
from pathlib import Path

def normalize(word,inverse):
    st=[]
    for a in word:
        if st and inverse.get(st[-1])==a:st.pop()
        else:st.append(a)
    return tuple(st)
def base(edge,inverse):
    a,x,y=edge
    if a in inverse and inverse[a]<a:return inverse[a],y,x
    return edge

def color(tags,edges,inverse=None,roots=(),bound=None):
    """Each vertex has partial deterministic read demands. Find minimum shared code.
    roots must be assigned distinct colors (an optional support constraint)."""
    inverse=inverse or {}
    arcs=[]
    for e in edges:
        a,x,y=base(e,inverse)
        arcs.append((a,x,y))
        if inverse.get(a)==a:arcs.append((a,y,x))
    n=len(tags)
    degree=[sum(i in (u,v) for a,u,v in arcs) for i in range(n)]
    order=list(roots)+sorted((i for i in range(n) if i not in roots),
                    key=lambda i:(-len(tags[i]),-degree[i]))
    def solve(k):
        c=[-1]*n
        def rec(j,m):
            if j==n:return c[:]
            r=order[j]
            for h in ([j] if j<len(roots) else range(min(k,m+1))):
                if any(c[u]==h and any(t in tags[u] and tags[u][t]!=v for t,v in tags[r].items()) for u in order[:j]):continue
                c[r]=h;f={};g={};ok=True
                for a,x,y in arcs:
                    i,l=c[x],c[y]
                    if min(i,l)<0:continue
                    if f.setdefault((a,i),l)!=l or g.setdefault((a,l),i)!=i:
                        ok=False;break
                if ok:
                    answer=rec(j+1,max(m,h+1))
                    if answer is not None:return answer
                c[r]=-1
            return None
        return rec(0,0)
    for k in range(max(1,len(roots)),min(n,bound or n)+1):
        c=solve(k)
        if c is None:continue
        perms={}
        for a in sorted({a for a,x,y in arcs}):
            f={c[x]:c[y] for b,x,y in arcs if a==b}
            free=sorted(set(range(k))-set(f))
            images=sorted(set(range(k))-set(f.values()))
            f.update(zip(free,images))
            perm=[f[i] for i in range(k)]
            assert sorted(perm)==list(range(k))
            perms[a]=perm
            if a in inverse:perms[inverse[a]]=[perm.index(i) for i in range(k)]
        assert all(perms[a][c[x]]==c[y] for a,x,y in edges)
        merged=[{} for _ in range(k)]
        for i,t in enumerate(tags):merged[c[i]].update(t)
        return dict(n=k,code=c,perms=perms,tags=merged)
    return None

def weights(columns,b):
    # Full column rank only. Every vertex of a probability polytope has independent support.
    k=len(columns)
    A=[[F(x) for x in row] for row in zip(*columns,b)]
    for j in range(k):
        i=next((i for i in range(j,len(A)) if A[i][j]),None)
        if i is None:return
        A[j],A[i]=A[i],A[j]
        A[j]=[v/A[j][j] for v in A[j]]
        for i,row in enumerate(A):
            if i!=j and row[j]:A[i]=[v-row[j]*u for v,u in zip(row,A[j])]
    if any(row[-1] for row in A[k:]):return
    r=[row[-1] for row in A[:k]]
    if min(r)>0:return r

def minimum(scripts,inverse=None):
    """One root. A script gives exact joint probabilities on a full action word.
    Intermediate silent letters emit the fixed symbol '-'. Names are single characters.
    A prefix that depends on released outcomes can instead be specified by cylinder rows.
    This implementation accepts open scripts, a subset of the manuscript interface."""
    inverse=inverse or {}
    assert all(inverse[v]==k for k,v in inverse.items())
    assert all(sum(table.values())==1 and all(len(w)==len(script) for w in table)
               for script,table in scripts.items())
    # Deterministic plans are glued only across equal reduced input prefixes.
    plans=[{}];rows=[];b=[]
    for script,table in scripts.items():
        row=[(normalize(script[:j],inverse),letter) for j,letter in enumerate(script)]
        new=[]
        for p in plans:
            for o,m in table.items():
                q=p.copy()
                if m and all(q.setdefault(key,x)==x for key,x in zip(row,o)):new.append(q)
        rows.extend((row,o) for o in table)
        b.extend(table.values());plans=new
    cols=[[int(all(p[key]==x for key,x in zip(row,o))) for row,o in rows] for p in plans]
    best=None;best_atoms=None;tested=0
    for k in range(1,min(len(b),len(plans))+1):
        if best and k>=best['n']:break
        for sub in combinations(range(len(plans)),k):
            w=weights([cols[j] for j in sub],b)
            if w is None:continue
            tested+=1
            if best_atoms is None:best_atoms=k
            tags=[];idx={};arcs=[];roots=[]
            def node(i,v):
                if (i,v) not in idx:idx[i,v]=len(tags);tags.append({})
                return idx[i,v]
            for i in sub:
                roots.append(node(i,()))
                for (v,a),o in plans[i].items():
                    s=node(i,v);t=node(i,normalize(v+(a,),inverse))
                    tags[s][a]=o
                    arcs.append((a,s,t))
            machine=color(tags,arcs,inverse,roots,best['n']-1 if best else None)
            if machine:
                best=machine
                best.update(weights=list(map(str,w)),roots=[machine['code'][r] for r in roots])
                for word,target in scripts.items():
                    obs=defaultdict(F)
                    for start,weight in zip(best['roots'],w):
                        v=start;answer=''
                        for letter in word:
                            answer+=best['tags'][v][letter]
                            v=best['perms'][letter][v]
                        obs[answer]+=weight
                    assert dict(obs)=={o:m for o,m in target.items() if m}
    return dict(plans=len(plans),min_atoms=best_atoms,impossible=not bool(best),witness=best)
def triangle(p):
    return {x+x.lower()+y:{u+'-'+v:((1-p) if u!=v else p)/2 for u,v in product('01',repeat=2)}
        for x,y in zip('ABC','BCA')}
inv=dict(zip('ABCabc','abcABC'))
def cases():
    out={}
    for name,p,rev,k in [('free',F(0),{},2),('bound',F(0),inv,None),
                    ('tight',F(1,3),inv,6),('independent',F(1,2),inv,4),
                    ('reuse',F(1),inv,2)]:
        res=minimum(triangle(p),rev)
        assert (res['witness'] or {}).get('n')==k
        out[name]=res
    # Same visible demand, different inverse convention. Inverse emissions are silent.
    for name,p,r in [('independent_return',F(1,2),None),('same_return',F(1),2)]:
        laws={'AaA':{u+'-'+v:(p if u==v else 1-p)/2 for u,v in product('01',repeat=2)}}
        res=minimum(laws,inv)
        assert (res['witness'] or {}).get('n')==r
        out[name]=res
    # Two fair independent reads after one or two silent steps.
    for n in [1,2,3]:
        laws={'Aa'+'W'*d+'A':{u+'-'*(d+1)+v:F(1,4) for u,v in product('01',repeat=2)} for d in range(1,n+1)}
        out['delay'+str(n)]=minimum(laws,inv)
        assert out['delay'+str(n)]['witness']['n']==[4,4,6][n-1]
    Path('data/plans.json').write_text(json.dumps(out,sort_keys=True,indent=1)+'\n')
    print('exact plan minima', {s:(v['witness'] or {}).get('n') for s,v in out.items()})
if __name__=='__main__':cases()
