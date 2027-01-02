"""A corner test on actual hidden locations, with independent projector enumeration."""
from pathlib import Path
exec(Path('native.py').read_text().split('def nest(m)')[0])
from itertools import combinations as P,product
from collections import Counter,defaultdict
from functools import reduce
M=json.loads(Path('data/bank.json').read_text())
Y,A,Q=M['Y'],M['actors'],M['Q']
L,R=sorted(M['cells'])
loc=[x^y for x in [0]+L for y in [0]+R]
def b(x,y):return (Y[x]&Y[y]).bit_count()%2
def turn(a,x):return x^a if b(a,x) else x
assert all([turn(a,x) for x in A]==M['T'][str(a)] for a in A)
def panel(a):return {turn(a,k) for k in loc}
def xor(v):return reduce(int.__xor__,v,0)
def axis(i):
    s=set(range(5))-{i}
    return [[p,tuple(sorted(s-set(p)))] for p in P(sorted(s),2) if p[0]==min(s)]
def grade(H,p):return xor(H[j] for j in p)
def label(t,e,k):return (grade(R,e)^L[k]) if t else (grade(L,e)^R[k])
actors=[label(*a) for a in product(range(2),P(range(5),2),range(5))]
assert len(set(actors))==100 and set(actors)=={a for a in A if Y[a].bit_count()==6}
D=[panel(a)-set(loc) for a in actors]
assert all(len(d)==16 for d in D)
U=[{grade(L,x)^grade(R,y) for x,y in product(s,t)}
   for i,j in product(range(5),repeat=2) for s,t in product(axis(i),axis(j))]
masks=[sum(bool(row&d)<<i for i,row in enumerate(U)) for d in D]
assert {m.bit_count() for m in masks}=={108}
top=(1<<225)-1
pure=[m for m in range(512) if not any(i//3!=j//3 and i%3!=j%3 for i,j in P([k for k in range(9) if not m>>k&1],2))]
def good(m):return all(((m>>(9*i))&511) in pure for i in range(25))
for n in [2,3,4]:
    vals=[reduce(int.__or__,(masks[i] for i in v),masks[0]) for v in P(range(1,100),n-1)]
    allok=vals.count(top)
    pureok=sum(map(good,vals)) if n<4 else 'unused'
    print('fixed corners',n,len(vals),'minimum hidden',225-max(m.bit_count() for m in vals),'all',allok,'pure',pureok)
    if n==2:assert pureok==0
    if n==3:assert allok==0
def testword(w):
    a=[label(*v) for v in w]
    m=reduce(int.__or__,(masks[actors.index(x)] for x in a))
    print('witness',a,'missing',225-m.bit_count(),'pure',good(m))
    return a,m
three,m3=testword([(0,(0,1),0),(0,(0,2),1),(0,(0,3),2)])
four,m4=testword([(0,(0,1),0),(0,(0,2),0),(0,(0,3),1),(1,(0,1),0)])
assert good(m3) and m3!=top and m4==top
# Recover signed projectors by closing a diagonal matching under the eight native rotations.
axes=[1<<i for i in range(8)]
matched=[x^y for x,y in zip(L,R)]
def span(c):
    w=[0]
    for x in c:w+=[x^y for y in w]
    return w
def eta(x,y):
    return ((x&y).bit_count()+sum((r&y&((1<<i)-1)).bit_count() for i,r in enumerate(M['B']) if x>>i&1))%2
seed={0:1}
for x in matched[:4]:
    seed.update({k^x:s*(-1)**eta(k,x) for k,s in seed.items()})
assert len(seed)==16 and not any(Q[x] for x in seed)
def rotate(a,key):
    return tuple(sorted((turn(a,x),s*(-1)**(eta(a,x)*b(a,x))) for x,s in key))
states=[tuple(sorted(seed.items()))];seen=set(states)
for state in states:
    for a in axes:
        t=rotate(a,state)
        if t not in seen:seen.add(t);states.append(t)
assert len(seen)==4320
assert all(all(s*t*(-1)**eta(x,y)==dict(d)[x^y] for x,s in d for y,t in d) for d in states)
assert len({tuple(x for x,t in s) for s in states})==270
def rec(s,p):return tuple(dict(s).get(x,0) for x in p)
def groups(p):
    h=defaultdict(list)
    for s in states:h[rec(s,p)].append(s)
    return h
h=groups(loc)
print('closure',len(states),'panels',sorted(Counter(map(len,h.values())).items()))
assert Counter(map(len,h.values()))=={1:1920,24:100}
def merged(menu):return sorted(set(loc).union(*(panel(a) for a in menu)))
assert len(groups(merged(three)))==len(groups(merged(four)))==4320
for menu in [[8,16,64,128],three,four]:
    print('panel',menu,'records',len(groups(merged(menu))))
# Choose using only the two measured marginal directions.
sizes=Counter();src='model Corner { case 24 }\n';cases=[]
for j,ss in enumerate(s for s in h.values() if len(s)==24):
    i=next(i for i,x in enumerate(L) if x in dict(ss[0]))
    l=next(l for l,x in enumerate(R) if x in dict(ss[0]))
    a=label(0,tuple(sorted((i,(i+1)%5))),(l+1)%5)
    assert all(not set(dict(rotate(a,s)))&set(L+R) for s in ss)
    assert len({rec(s,panel(a)) for s in ss})==24
    sizes[sum(len({rec(s,panel(k)) for s in ss})==24 for k in actors)]+=1
    cases.append((i,l,a))
    # Ask the native force engine for a complete endpoint inverse on all 100 fibres.
    # Pullback signs fixed per coordinate do not affect equivalence.
    names=[]
    for k in sorted(panel(a)):
        col=[dict(s).get(k,0) for s in ss]
        if len(set(col))==1:continue
        for e in (-1,1):
            name=f'd{j}c{len(names)}'
            names.append(name)
            src+='read '+name+' = '+line(int(x==e) for x in col)+'\n'
    target=line(range(24))
    src+='prove covers('+line(names)+','+target+')\nrefute covers('+names[0]+','+target+')\n'
print('single moves identifying each of 24',sizes)
test('Corner',src)
save('tomography',dict(three=three,four=four,adaptive=cases,receipts=receipts))

axes=[1<<i for i in range(8)]
S=set(A)-set(actors)
for d in range(1,5):
 y={a:(a,) for a in axes if a not in S}
 for j in range(d-1):
    for k,w in list(y.items()):
       for x in axes:
           if x in S:y.setdefault(turn(x,k),(x,)+w)
 print(d,len(y))
 t={a:sum(int(((masks[actors.index(a)]>>(i*9))&511)==511)<<i for i in range(25)) for a in y}
 print('pairs covered',reduce(int.__or__,t.values()).bit_count())
 if reduce(int.__or__,t.values()).bit_count()==25:
    for size in range(4,10):
        v=next((v for v in P(y,size) if reduce(int.__or__,(t[a] for a in v)).bit_count()==25),None)
        if v:print('cover',size,[(a,y[a]) for a in v]);break
    break
assert d==2 and size==5
