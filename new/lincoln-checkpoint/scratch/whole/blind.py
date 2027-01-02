# my own check: a mind that is told NOTHING about the things, only "is x other to the whole?", and that only now and then
def run(when,N):
    M=[1,2]; ids={}; on=[0,1]; there={0,1}; w=3; hand=0; p=0; mem=None; phase=0
    def act(a,b):
        nonlocal w
        if M[a]==M[b]: return                     # the law, not the mind
        t=ids.get((a,b))
        if t is None: t=len(M); ids[(a,b)]=t; M.append(M[a]^M[b])
        if t not in there: there.add(t); on.append(t); w^=M[t]
    told=0
    for n in range(N):
        b=(w in (2,3)) if when(n) else None; told+=b is not None; u=on[p]
        if phase==0:                               # wait until told; then ask: let x and y both act on the thing here
            if b is not None: mem=b; act(0,u); act(1,u); phase=1
        elif b is not None:                        # told again: changed or not?
            phase=0
            if b==mem: act(hand,u); act(u,hand); p+=1
            else: hand=u; p=0
    D=[0,1]
    for _ in range(3): D+= [t for t in {ids.get((a,b)) for a in D for b in D if M[a]!=M[b]} if t is not None and t in there and t not in D]
    return len(D),told
import math
for name,when,N in (('told at every tick',lambda n:True,4000),('told at every 10th tick',lambda n:n%10==0,40000),('told only at the squares 0,1,4,9,...',lambda n:math.isqrt(n)**2==n,9000000),('told 50 times, then never',lambda n:n<50,40000)):
    d,t=run(when,N); print(name,'| ticks',N,'| times told',t,'| made, of the 92 up to 3 deep:',d)
