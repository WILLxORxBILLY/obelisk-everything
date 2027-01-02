# my own check: one forward mark and k hands, against k+1 forward marks (each extra mark runs its own copy of the rule and stops where the copy says "hand j takes")
import random
rng=random.Random(11)
def mind(q,k):
    who=['x','y','u']+list(range(k))
    return {(s,m):(rng.randrange(q),[(rng.choice(who),rng.choice(who)) for _ in range(rng.randrange(1,4))],[rng.random()<rng.choice((.1,.4)) for _ in range(k)]) for s in range(q) for m in (1,2,3)}
def act(P,H,p,ev,me):
    new=[]
    for a,b in P:
        i,j=[{'x':0,'y':1,'u':p}.get(c) if isinstance(c,str) else H[c] for c in (a,b)]
        if me[i]!=me[j]: new.append((i,j))
    for i,j in new: ev.append((i,j)); me.append(me[i]^me[j])
def hands(M,k,n):
    ev,me=['x','y'],[1,2]; s=0; H=[0]*k; p=0
    while p<n and p<len(ev):
        t,P,T=M[s,me[p]]; act(P,H,p,ev,me); H=[p if T[j] else H[j] for j in range(k)]; s=t; p+=1
    return ev
def marks(M,k,n):
    ev,me=['x','y'],[1,2]; s=0; H=[0]*k; C=[None]*k; p=0
    while p<n and p<len(ev):
        t,P,T=M[s,me[p]]; act(P,H,p,ev,me)
        for j in range(k):
            if p==0: C[j]=t           # all begin on the first thing
            elif T[j]:
                while True:           # the extra mark walks; it is told only the meaning where it stands
                    H[j]+=1; c,_,T2=M[C[j],me[H[j]]]; C[j]=c
                    if T2[j]: break
        s=t; p+=1
    return ev
same=0; N=3000
for _ in range(N):
    k=rng.randrange(1,5); M=mind(rng.randrange(1,6),k); same+=hands(M,k,200)==marks(M,k,200)
print(N,'random minds with 1 to 4 hands: same list',same)
