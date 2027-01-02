import random,time
nx={1:2,2:3,3:1}
# weight of doing [u, v]: depends on the signs a, b of the makers and the sign o of the order
K={'all alike':lambda a,b,o:1,'one order 3 times':lambda a,b,o:1 if o else 3,'one order 20 times':lambda a,b,o:1 if o else 20,'other order never':lambda a,b,o:0 if o else 1,
 'makers of one sign 3 times':lambda a,b,o:(1 if a else 3)*(1 if b else 3),'the made thing: one sign 3 times':lambda a,b,o:1 if a^b^o else 3}
def one(W,marks):
    top=max(W(a,b,o) for a in(0,1) for b in(0,1) for o in(0,1)); I=[(1,0),(2,0)]; done=set(); net={1:1,2:1,3:0}; tot={1:1,2:1,3:0}; out=[]
    while len(I)-2<marks[-1]:
        a=random.randrange(len(I)); b=random.randrange(len(I)); p,s=I[a]; r,t=I[b]
        if p==r or (a,b) in done: continue
        o=int(p==nx[r]); w=W(s,t,o)
        if random.random()*top>=w: continue
        done.add((a,b)); e=s^t^o; I.append((p^r,e)); net[p^r]+=-1 if e else 1; tot[p^r]+=1
        if len(I)-2 in marks: out.append(sum(abs(net[m]/tot[m]) for m in tot if tot[m])/3)
    return out
random.seed(142); M=(30,300,3000,20000)
for k,W in K.items():
    t=time.time(); R=[one(W,M) for _ in range(20)]; print('%-34s'%k,' '.join('%6d: %.3f'%(m,sum(r[i] for r in R)/len(R)) for i,m in enumerate(M)),'(%.0fs)'%(time.time()-t),flush=True)
