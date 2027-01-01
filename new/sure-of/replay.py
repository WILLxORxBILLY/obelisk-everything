# what can a thing be sure of? One x and one y. Three laws: lawful only; in step (by depth); each thing in its own step (round 46). Exact, with code that shares nothing with the Lean.
import random
from functools import lru_cache
@lru_cache(None)
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
@lru_cache(None)
def depth(a): return 0 if isinstance(a,str) else 1+max(depth(a[0]),depth(a[1]))
other=lambda a,b: kind(a)!=kind(b) and kind(a) and kind(b)
L=[['x','y']]                                   # things by depth
for d in range(1,4):
    old=[a for l in L for a in l]; L.append([(a,b) for a in old for b in old if other(a,b) and depth((a,b))==d])
below=lambda d:[a for l in L[:d] for a in l]
def into(z):
    S=set(); todo=[z]
    while todo:
        a=todo.pop()
        if not isinstance(a,str) and a not in S: S.add(a); todo+=a
    return S
def sure_step(z): return {a for a in below(depth(z)) if not isinstance(a,str)}|into(z)
def sure_own(z):                                 # own step: before (u, v), u has met as first all others less deep than v, and v all others less deep than u. The least set that holds z and is closed under that
    S=set(); todo=[z]
    while todo:
        a=todo.pop()
        if isinstance(a,str) or a in S: continue
        S.add(a); u,v=a; todo+=[u,v]
        todo+=[(u,w) for w in below(depth(v)) if other(u,w)]+[(v,w) for w in below(depth(u)) if other(v,w)]
    return S
def twins(S,z): T=S-{z}; return sum((b,a) in S for a,b in T),len(T)
# brute force: on all lawful records of up to 5 acts (and those that go by depth), what is there whenever z is
def brute(rule,n):
    got={}
    def go(h,left):
        if h:
            z=h[-1]; s=frozenset(h); got[z]=got[z]&s if z in got else s
        if not left: return
        T=['x','y']+list(h)
        for a in T:
            for b in T:
                if other(a,b) and (a,b) not in h and rule(h,(a,b)): go(h+((a,b),),left-1)
    go((),n); return got
def in_step(h,e): return all(a in h for a in below(depth(e)) if not isinstance(a,str))
g=brute(lambda h,e:True,5); ok=[z for z in g if len(into(z))<=5]; assert all(g[z]==into(z) for z in ok); print('lawful only, all records of up to 5 acts:',len(ok),'things, each sure of its own past and no more')
g=brute(in_step,5); ok=[z for z in g if depth(z)<=2]; assert all(g[z]==sure_step(z) for z in ok); print('in step, the same:',len(ok),'things of depth 1 and 2, each sure of all that is less deep and of itself')
random.seed(1)
for d in (2,3):
    Z=L[d]; n=len(Z)
    for name,f in (('lawful only',into),('own step',sure_own),('in step',sure_step)):
        t=[twins(f(z),z) for z in Z]; print(f'depth {d}, {n} things | {name:12s}| sure of {sum(len(f(z)) for z in Z)/n:6.2f} acts on average | of these, its own making apart, {sum(a for a,_ in t)} of {sum(b for _,b in t)} have their twin there')
