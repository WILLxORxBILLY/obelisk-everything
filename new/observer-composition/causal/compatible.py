"""Policy compatibility after independent certification of B, without trusting that it ran."""
from collections import Counter,defaultdict
from itertools import combinations
from functools import cache
import runpy,json
from pathlib import Path
p=runpy.run_path('peer/audit.py')
groups=defaultdict(set)
for m,w in p['messages'].items():groups[m[:5]].update(w)
assert len(groups)==50592
X=range(64)
def bit(i):return 1<<i
def mask(S):return sum(bit(i) for i in set(S))
def values(s):
    while s:t=s&-s;yield t.bit_length()-1;s-=t
def parity(x):return x.bit_count()&1
def lin(q,v):return parity(q&v)
axes=[1<<i for i in range(6)]
tests=[mask(i for i in X if lin(i,u)) for u in X]
@cache
def frame(h):
    q0=[parity(h&t) for t in p['tri']]
    def B(x,y):return q0[x]^q0[y]^q0[x^y]
    # Deterministic symplectic coordinates. Only original-frame charges are probed.
    U=list(X);F=[]
    while len(U)>1:
        x=U[1];y=next(t for t in U if B(x,t));F.extend([x,y])
        U=[t for t in U if not (B(x,t) or B(y,t))]
    image=[0]
    for e in F:image += [u^e for u in image]
    assert len(set(image))==64
    adjust=sum(q0[x]<<i for i,x in enumerate(F))
    return image,adjust,[sum(lin(q,x)<<i for i,x in enumerate(F))^adjust for q in X]
allQ=mask(i for i in X if parity(i&(i>>1)&21)==0)
assert allQ.bit_count()==36
classes=Counter();target=((1,32),(4,8),(10,16),(6,10),(4,26))
for m,W in groups.items():
    h=next(iter(W))[0];assert all(k==h for k,q in W)
    phi=frame(h)[2];Y=mask(phi[q] for k,q in W)
    assert not (Y&~allQ) and Y.bit_count()==len(W)
    classes[Y]+=1
    if m==target:sample=Y
print('Normalized classes',len(classes),sorted(groups[target]),flush=True)
sub={1:[]}
for u in axes+list(X[1:]):
    for K,L in list(sub.items()):
        if K&bit(u):continue
        sub.setdefault(K|mask(i^u for i in values(K)),L+[u])
assert len(sub)==2825
kernels=sorted(sub,key=lambda k:-len(sub[k]))
# A fixed panel separates the two classes iff its kernel misses the difference set.
def fixed(Y):
    diff=mask(x^y for x in values(Y) for y in values(allQ^Y))
    K=next(k for k in kernels if not k&diff)
    L=[1];forms=[]
    for t in range(1,64):
        if tests[t]&K or bit(t) in L:continue
        L+=[bit(next(values(x))^t) for x in L]
        forms.append(t)
    assert len(forms)+len(sub[K])==6
    return forms
@cache
def children(S):
    # Keep each unordered split once.
    prev=set();lst=[]
    for u in range(1,64):
        A=S&tests[u];B=S^A
        if A and B and min(A,B) not in prev:
            prev.add(min(A,B));lst.append((u,B,A))
    return lst
def adapt(Y):
    @cache
    def can(S,d):
        if not S&Y:return 0
        if not S&~Y:return 1
        if not d:return None
        for u,A,B in children(S):
            a=can(A,d-1)
            if a is None:continue
            b=can(B,d-1)
            if b is not None:return [u,a,b]
    for d in range(1,7):
        t=can(allQ,d)
        if t is not None:return d,t
out=[];counts=Counter()
for Y,r in sorted(classes.items()):
    L=fixed(Y);d,t=adapt(Y);assert d<=len(L)
    counts[d,len(L)]+=r
    for i in values(allQ):
        a=t
        while type(a)==list:a=a[1+lin(i,a[0])]
        assert a==int(bool(bit(i)&Y))
    out.append([Y,r,d,t,L])
    if Y==sample:
        image,_,phi=frame(656)
        def lower(t):
            if type(t)==int:return t
            u,a,b=t
            if parity(656&p['tri'][image[u]])^lin(phi[0],u):a,b=b,a
            return [image[u],lower(a),lower(b)]
        actual=lower(t)
        for q in X:
            if not bit(phi[q])&allQ:continue
            a=actual
            while type(a)==list:a=a[1+(lin(a[0],q)^parity(656&p['tri'][a[0]]))]
            assert a==int((656,q) in groups[target])
        example=dict(yes=sorted(q for k,q in groups[target]),tree=actual,depth=d,fixed=[image[u] for u in L])
        print('Physical role probes',example)
print('Policy compatibility (adaptive,fixed)',sorted(counts.items()))
Path('compatible.json').write_text(json.dumps(dict(example=example,counts=[[a,f,count] for (a,f),count in sorted(counts.items())],classes=out),separators=(',',':'))+'\n')
