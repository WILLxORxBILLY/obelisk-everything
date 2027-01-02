"""Enumerate the four local relations and compute a triangular basis."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from base25 import *
charge=int('--one' in sys.argv)
linked='--linked' in sys.argv
active=ax.active
if charge:
    E,I,F=graph(1)
    active={i for f in F for i,s in f}
    assert active==set(range(len(E)))
    J=set()
    six=(2,13,19,607,613,1393)
    def actor(i):return parity(E[i])
    def delta(i):return int(ax.kind[actor(i)]==(1,2))
    def beta(f):
        b=sum(s*delta(i)for i,s in f)
        assert b%2==0
        return b//2%2
    def cases(a):
        for t in range(256):
            if not Q(t):continue
            h=[x for x in a if B[t][x]]
            if h:
                u,v=h
                yield t,[(I[edge(x,y)],1 if x<y else -1)for x,y in around([t,t^u,t^v])]
    paths={a:dict(cases(a))for a in triangles}
    X={(a,t)for a in triangles for t in paths[a]if not linked or any(t in paths[b]for b in g[a])}
    def carried(t,u):
        return [a for a in triangles if (a,t)in X and (a,u)in X and (t^u in a or all(edge(i,t^u)in Pset for i in a))]
def cubeRows():
 d={frozenset(i for i,s in f):j for j,f in enumerate(F)}
 for x,y,z in C(U,3):
    if any(edge(u,v)not in Pset for u,v in C([x,y,z],2)):continue
    for t in range(1,256):
        if Q(t)!=charge or not(B[x][t]and B[y][t]and B[z][t])or min(t^p for p in (x,y,z,x^y,x^z,y^z,x^y^z))<t:continue
        yield {d[frozenset(I[edge(a,b)]for a,b in around(square(t^v,r,s)))]for r,s,u in ((x,y,z),(x,z,y),(y,z,x))for v in [0,u]}
geo={frozenset(i for i,s in f):j for j,f in enumerate(F)}
def ix(t,x,y):return geo[frozenset(I[edge(a,b)]for a,b in around(square(t,x,y)))]
tri={tuple(sorted(i for i,s in paths[a][t]))for a,t in X}
V={w:j+len(F)for j,w in enumerate(sorted(tri))}
def pr():
 for w,j in V.items():
    a=[actor(i)for i in w]
    for y in set.intersection(*({x for x in U if edge(u,x)in Pset}for u in a)):
        if not B[E[w[0]][0]][y]:continue
        q=tuple(sorted(I[edge(E[i][0]^y,E[i][1]^y)]for i in w))
        if q in V and j<V[q]:yield {j,V[q]}|{ix(E[i][0],actor(i),y)for i in w}
V0=sorted(set(sum(map(list,E),[])))
ne={t:{u for u in V0 if edge(u,t) in I and I[edge(u,t)]in active}for t in V0}
def tid(a,b,c):return V.get(tuple(sorted(I[edge(x,y)]for x,y in C((a,b,c),2))))
def tet():
 for t in V0:
    for a,b,c in C(sorted(v for v in ne[t]if v>t),3):
        if b not in ne[a] or c not in ne[b] or a not in ne[c]:continue
        q={tid(*v)for v in C((t,a,b,c),3)}
        if None not in q:yield q
def fan():
 for j,f in enumerate(F):
    p=[E[i][int(s<0)]for i,s in f]
    for t in set.intersection(*(ne[x]for x in p)):
        q={j}|{tid(t,x,y)for x,y in around(p)}
        if None not in q:yield q
def ok(l):
 try:return bool(check3(gr(sorted(l))))
 except ValueError:return False
def canon(q):
    p=sorted({x for i in q for x in E[i]})
    return [(I[edge(u,v)],1 if u<v else -1)for u,v in around(p)]
loops=F+[canon(w)for w in sorted(tri)]
def code(x):return sum(1<<i for i in x)
def add(p,v):
    while v and (k:=v.bit_length()-1)in p:v^=p[k]
    if v:p[k]=v
    return int(bool(v))
def automatic():
    valid={j:set(carried(*e))for j,e in enumerate(E)if j not in J}
    rigid=sum(ok(l)for l in valid.values())
    assert rigid==[2510,550][charge]
    print('rigid edges',rigid,len(valid))
    fixed={min(j for j,f in enumerate(F)if i in dict(f))for i in J-dead}
    assert all(len(set(dict(F[j]))&J)==1 for j in fixed)
    known=set()
    for j,f in enumerate(loops):
        if not all(i in valid for i,s in f):continue
        r=set.intersection(*(valid[i]for i,s in f))
        if not ok(r):continue
        assert j<len(F)
        for a in r:
            flip=inv=0
            for i,s in f:
                t,u=E[i]
                if actor(i)in a:inv^=int(dict(paths[a][t])[i]!=dict(paths[a][u])[i])
                else:flip^=1
            assert not (inv or flip)
        known.add(j)
    if not charge:assert len(known)==2200 and len(fixed)==3
    return known,fixed
def plan(rel,initial):
    n=len(loops)
    near=[[]for _ in loops]
    for j,r in enumerate(rel):
        for i in r:near[i].append(j)
    left=list(map(len,rel));free=set(range(n));basis=[];pivots=[];seed=[]
    def fill(level):
        while level:
            i,j=level.pop()
            if i not in free:continue
            free.remove(i)
            if j>=0:pivots.append((i,j))
            else:basis.append(i)
            for k in near[i]:
                left[k]-=1
                if left[k]==1:level.extend((v,k)for v in rel[k]if v in free)
    fill([(i,-1)for i in sorted(initial)])
    for i in [*range(len(F),n),*range(len(F))]:
        if i in free:seed.append(i);fill([(i,-1)])
    assert not free and set(basis)==initial|set(seed)
    return basis,pivots,seed
def relations():
    for fn in (cubeRows,pr,tet,fan):
        yield sorted(tuple(sorted(w)) for w in fn())
def main():
    assert len(X)==3*len(tri)
    known,fixed=automatic()
    print('charge, loops, placements, automatic, fixed',charge,len(loops),len(X),len(known),sorted(fixed))
    rel=[]
    for b in relations():
        rel.extend(b)
        print('relations',len(b))
    A=[code(i for i,s in f)for f in loops]
    B0=[v*2+beta(f)for v,f in zip(A,loops)]
    assert all(parity(B0[i]for i in r)==0 for r in rel)
    assert parity(B0[i]for i in six)==1
    ra=rank(A)
    assert ra==len(active)-len(V0) and rank(B0)==ra+1
    rk=rank(B0[i]for i in known|fixed)
    basis,pivots,seed=plan(rel,known|fixed)
    print('seed, squares in seed, lower',len(seed),sum(j<len(F)for j in seed),ra+1-rk)
    coords={i:1<<k for k,i in enumerate(basis)}
    for i,j in pivots:
        assert i not in coords and i in rel[j]
        coords[i]=parity(coords[u]for u in rel[j]if u!=i)
    p={};extra=[]
    for j,r in enumerate(rel):
        if add(p,parity(coords[u]for u in r)):extra.append(j)
    assert len(basis)-len(p)==ra+1
    print('coordinates, pivots, extras, local rank',len(basis),len(pivots),len(p),len(pivots)+len(p))
    print('boundary, augmented, initial, free',ra,ra+1,rk,len(active)-ra-len(V0)+1)
    print('six beta',list(beta(F[j])for j in six))
    out=dict(fixed=sorted(fixed),known=sorted(known),seed=seed,pivots=pivots,extra=extra)
    data=json.dumps(out,separators=(',',':'))+'\n'
    path=Path('one.json' if charge else 'basis.json')
    if '--write' in sys.argv:path.write_text(data)
    else:assert path.read_text()==data
if __name__=='__main__':main()
