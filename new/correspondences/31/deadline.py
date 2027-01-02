"""Three-symbol sensor deadline certificate. Factor the two-visit game into bitsets."""
import runpy
from itertools import product
d=runpy.run_path('protocol.py')
F,T,L,pair,sym=(d[k]for k in ['frames','T','L','pair','symbol'])
# q=(a,b). b+a only flips the two non-silent outcome names.
Q=[(a,b)for a in range(1,64)for b in range(1,64)if b<a^b]
S=[{p:sym(a,b,p)for p in L}for a,b in Q]
assert len(S)==1953
def decisive(s):
    v=[{tuple(sorted({s[p]for p in f}))for f,t in zip(F,T)if t==k}for k in [0,1]]
    return v[0].isdisjoint(v[1])
pure=[q for q,s in zip(Q,S)if decisive(s)]
assert pure==[(51,13)]
for f,t in zip(F,T):
    assert t==(len({sym(51,13,p)for p in f})==3)
print('fixed palette tests up to exchanging hit labels',pure)
# Precompute for each possible second pair all sensors giving a collision.
collide={(p,q):sum(1<<i for i,s in enumerate(S)if s[p]==s[q])for p,q in product(L,repeat=2)}
U=(1<<len(Q))-1
# Each possible indistinguishable first pair is associated to all legal second settings
# which admit a second indistinguishable pair in some two frames with a common tail.
block={}
twins=[]
for j,f in enumerate(F):
    for k,g in enumerate(F):
        if not (T[j] and not T[k] and set(f)&set(g)):continue
        twins.append((j,k))
        for x,u in product(f,g):
            m=block.get((x,u),0)
            for y,v in product(f,g):
                if x!=y and u!=v:m|=collide[y,v]
            block[x,u]=m
count=[0]*4
for s in S:
    bad=[0]*3
    for (x,u),m in block.items():
        if s[x]==s[u]:bad[s[x]]|=m
    k=bad.count(U)
    assert k>0
    count[k]+=1
print('opposite shared pairs',len(twins),'first settings by number of fatal first replies',count)
# Direct examples of the padding law, and sharp delay of the untimed controller.
for W in range(3,101):
    # frame 13: periodic A ... B C, B in slot W-1
    x,y,z=F[13];stream=([x]*(W-2)+[y,z])*2
    state=0
    for t,p in enumerate(stream,1):
        state=d['move'](state,p)
        if state>=5:break
    assert state==5 and t==2*W-1
    # extend each 2-distinct prefix by shared profile to W-1
    # then complete any missing slot. Repeat the resulting W-word.
    for i,j in twins:
        r,=set(F[i])&set(F[j])
        for f in (F[i],F[j]):
            for a,b in product(f,repeat=2):
                if a==b:continue
                seq=[a,b]+[r]*(W-3)
                seq+=list(set(f)-set(seq)) or [r]
                assert len(seq)==W and set(seq)==set(f)
print('periodic padding and untimed worst case pass W=3..100')
