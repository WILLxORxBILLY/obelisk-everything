import itertools, numpy as np, agree as A
# exact, depth at most 2, counted for each place of the net: things as nested pairs of places
nb=lambda p:[tuple(a+s*(i==j) for j,a in enumerate(p)) for i in range(3) for s in (1,-1)]
def mean(z): return frozenset([z[1]]) if z[0]=='p' else mean(z[1])^mean(z[2])
def om(S,T): return sum(q in T for p in S for q in nb(p))&1
def past(z,n,seen):
    if z in seen: return
    seen.add(z)
    if z[0]!='p': n.setdefault(z[1],set()).add(z); past(z[1],n,seen); past(z[2],n,seen)
def agrees(z): n={}; past(z,n,set()); return all(len(v)==1 for v in n.values())
def move(z,t): return ('p',tuple(a+b for a,b in zip(z[1],t))) if z[0]=='p' else ('a',move(z[1],t),move(z[2],t))
o=('p',(0,0,0)); T1=[o]+[('a',o,('p',q)) for q in nb((0,0,0))]; box=list(itertools.product(range(-4,5),repeat=3))
al=ag=1
for x in T1:
    for y in T1:
        for t in box:
            z=move(y,t)
            if om(mean(x),mean(z)): w=('a',x,z); al+=1; ag+=agrees(w)
print('exact, depth at most 2, for each place: all',al,', that agree',ag,'; log10 %.3f %.3f'%(np.log10(al),np.log10(ag)))
