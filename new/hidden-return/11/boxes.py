"""All 19 residual step menus. Verify and use the bounded-correlation theorem."""
from pathlib import Path
import json, sys
from math import gcd,lcm
from fractions import Fraction as F
from itertools import combinations
sys.path.insert(0,str(Path('../10').resolve()))
from verify import dual,primitive,move,group,transform,perm,ops,mixture,dot,check_face
from decide import old,unpack

def load(name):return json.loads(Path('data',name+'.json').read_text())
def save(name,v):
    Path('data',name+'.json').write_text(json.dumps(v,sort_keys=True,default=str,separators=(',',':'))+'\n')
def indices(m):return [0,1,2,*map(int,m)]
def coord(x,T):
    d=lcm(*(x[i].denominator for i in T))
    return (d,*[int(x[i]*d) for i in T])
def experiment(w):
    r=mixture(w)
    assert 12%len(w[0][1])==0
    assert all(v==r[0] for v in r[10:])
    return r[:10]
def table(m,card,check=False):
    T=indices(m);V={};G=set();depth=0
    a=F(card['radius'])
    assert 0<a<=1
    for w in card['plans']:
        r=experiment(w)
        for o in group(T):
            x=transform(r,o)
            v=coord(x,T)
            V[v]=(w,o)
    for f,cert in card['cuts']:
        assert len(f)==11 and all(j in T or not h for j,h in enumerate(f[1:]))
        if check:
            depth=max(depth,check_face(f,cert,False)[0])
        for o in group(T):
            h=transform(f[1:],o)
            G.add(primitive([f[0],*[h[i] for i in T]]))
    if check:
        walls={(a.numerator,*(int(i==j)*a.denominator*s for i in T)) for j in T for s in [-1,1]}
        assert dual(walls|G)==set(V)
        assert all(dot(v,f)>=0 for v in V for f in G|walls)
        assert all(0<r[0] for r in V)
    return V,G,depth
def lookup(T,books):
    for m,card in books.items():
        for o in ops:
            if {perm(o)[j] for j in indices(m)}==set(T):return m,card,o
    return None
def solve(c):
    x=unpack(c);act=[j for j,v in enumerate(x) if v is not None]
    T=sorted(set([0,1,2]+act))
    match=lookup(T,load('boxes'))
    if not match:return dict(status='not a residual menu')
    m,card,o=match;radius=F(card['radius'])
    if any(x[i] is not None and abs(x[i])>radius for i in T):
        return dict(status='outside certified box',radius=radius)
    Tu=indices(m);V,G,_=table(m,card)
    col={}
    for v,val in sorted(V.items()):
        u=[F(0)]*10
        for j,i in enumerate(Tu):u[i]=F(v[j+1],v[0])
        y=transform(u,o)
        col[tuple(y[i] for i in act)]=val
    keys=list(col)
    rows=[[1]*len(keys)]+[[1+a for a in row] for row in zip(*keys)]
    w,f=old.simplex(rows,[1]+[1+x[i] for i in act])
    if f:
        if act!=T:return dict(status='no completion within box',dual=f,template=m)
        return dict(status='no',dual=f,template=m)
    plans=[]
    for i,p in w.items():
        words,t=col[keys[i]]
        plans.append([p,[[q,*move(move(abc,t),o)] for q,*abc in words]])
    z=[(p,experiment(w)) for p,w in plans]
    assert all(sum(p*r[i] for p,r in z)==x[i] for i in act)
    return dict(status='yes',template=m,plans=plans,order=lcm(*(len(b[0][1]) for _,b in plans)))
def verify():
    books=load('boxes');stats={};masks={}
    for m,C in books.items():
        V,G,h=table(m,C,True)
        orders=sorted({len(w[0][1]) for w in C['plans']})
        s=dict(vertices=len(V),cuts=len(G),reps=len(C['plans']),radius=C['radius'],lag=h,periods=orders)
        stats[m]=s;print(m,*s.values(),flush=True)
    prev=json.loads(Path('../10/data/summary.json').read_text())['menus']
    for n in range(5,8):
        for mask,cert in prev['0-'+str(n)].items():
            if cert:continue
            m,book,o=lookup(indices(mask),books)
            masks[mask]=dict(template=m,symmetry=o,radius=book['radius'])
            assert F(book['radius'])>=F(1,4)
    assert len(masks)==19
    save('coverage',dict(masks=masks,stats=stats))
    print('All 19 residual masks covered, every box vertex and all inequalities verified')
if __name__=='__main__':
    if len(sys.argv)==1:verify()
    else:print(json.dumps(solve(json.loads(sys.argv[1])),default=str))
