# random minds: one forward mark and a hand, against two forward marks and no hand (the second mark runs a copy of the same rule)
import random
def other(a,b): return a!=b
def mind(rng,k):
    who='xyhu'
    return [[(rng.randrange(k),[(rng.choice(who),rng.choice(who)) for _ in range(rng.randrange(1,4))],rng.random()<rng.choice((.1,.3,.7))) for _ in range(4)] for _ in range(k)]
def acts(P,h,u,mean,add):
    for a,b in P:
        s={'x':0,'y':1,'h':h,'u':u}[a]; t={'x':0,'y':1,'h':h,'u':u}[b]
        if other(mean[s],mean[t]): add(s,t)
def hand(M,n):
    ev=[('x',),('y',)]; mean=[1,2]; q=0; h=0; p=0
    for _ in range(n):
        if p>=len(ev): break
        q2,P,t=M[q][mean[p]]; add=lambda s,t:(ev.append((s,t)),mean.append(mean[s]^mean[t])); acts(P,h,p,mean,add)
        if t: h=p
        q=q2; p+=1
    return [e for e in ev]
def marks(M,n):
    ev=[('x',),('y',)]; mean=[1,2]; s=('first',); p1=p2=0; back=False
    add=lambda s,t:(ev.append((s,t)),mean.append(mean[s]^mean[t])); T=0
    while p1<n and p1<len(ev):
        T+=1; u,h=mean[p1],mean[p2]          # all it is told
        if s[0]=='first': q,P,_=M[0][u]; acts(P,p2,p1,mean,add); s=('go',q,q); p1+=1
        elif s[0]=='go':
            q,P,t=M[s[1]][u]; acts(P,p2,p1,mean,add)
            if t: s=('walk',s[1],s[2]); p2+=1
            else: s=('go',q,s[2]); p1+=1
        else:
            c,_,t=M[s[2]][h]
            if t: s=('go',M[s[1]][u][0],c); p1+=1
            else: s=('walk',s[1],c); p2+=1
    return ev,T
rng=random.Random(3); same=0; long=0; N=4000; worst=0
for _ in range(N):
    M=mind(rng,rng.randrange(1,7)); a=hand(M,400); b,T=marks(M,400); same+=a==b; long+=len(a)>300; worst=max(worst,T)
print(N,'random minds, 400 ticks each: same list, event by event, by names of the makers:',same,'| lists longer than 300:',long,'| most ticks without a hand:',worst)
