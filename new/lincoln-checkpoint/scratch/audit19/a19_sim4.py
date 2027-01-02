# Several pairs that hang together: ONE comparison p with the whole, two hands, the mind is told meanings at hand.
# To ask about u, wrap u in a fixed number of start things (in the second hand), so that what is made at last is other to p. The wrapping must be readable back
# (else two things share one asking-thing, and a thing is skipped: seen in a first version): K layers, outermost on the left, the others on the right;
# or K+1 layers, the two outermost on the left, for meanings that have no way of length K.
import random
src=open('a19_sim2.py').read(); exec(src.split("def onehand_xy")[0]); exec("def Bn"+src.split("def Bn")[1].split("def blind")[0])
def way(m,S,B,p,K):
    lev={m:()}
    for _ in range(K): lev={t^c:w+(i,) for c,w in lev.items() for i,t in enumerate(S) if B(t,c)}
    for c,w in lev.items():
        if B(p,c): return w
def ways(S,B,p):
    orb=set(S); 
    while True:
        n=orb|{a^b for a in orb for b in orb if B(a,b)}
        if n==orb: break
        orb=n
    for K in range(3,20):
        w={}
        for m in orb: w[m]=(way(m,S,B,p,K),0)
        for m in orb:
            if w[m][0] is None: w[m]=(way(m,S,B,p,K+1),1)
        if all(v[0] is not None for v in w.values()): return K,w
    return None,None
def run(S,B,p,N):
    K,w=ways(S,B,p)
    if K is None: return 'no way',None,None,0
    f=F(S,B); hand=0; pl=0; held=[]
    for _ in range(N):
        if pl>=len(f.L): return 'fell off',f,K,len(held)
        u=f.L[pl]; t,c=w[f.M[u]]; h=u; n=len(t)
        for j,i in enumerate(t[:-1]): h=f.make(i,h) if (c and j==n-2) else f.make(h,i)
        b=B(p,f.W); f.act(t[-1],h)
        if B(p,f.W)==b: f.act(hand,u); f.act(u,hand); pl+=1
        else: held.append(u); hand=u; pl=0
    return ('ran' if held==f.L[:len(held)] else 'skipped one'),f,K,len(held)      # everything is taken in the hand once, in the order of the list
def conn(S,B):
    s=[0]; seen={0}
    while s:
        a=s.pop()
        for j in range(len(S)):
            if j not in seen and B(S[a],S[j]): seen.add(j); s.append(j)
    return len(seen)==len(S)
def rank(v):
    v=list(v); r=0
    while v:
        p=v.pop()
        if p: r+=1; hb=p.bit_length()-1; v=[x^p if x>>hb&1 else x for x in v]
    return r
def closed(f,n): return all(f.make(f.L[i],f.L[j]) in f.on for i in range(n) for j in range(n) if f.B(f.M[f.L[i]],f.M[f.L[j]]))
random.seed(1); tot=bad=0; Ks={}; least=10**9
for r,trials in ((2,120),(3,30)):
    B=Bn(r)
    for _ in range(trials):
        while True:
            S=[random.randrange(1,4**r) for _ in range(2*r+random.randrange(2))]
            if rank(S)==2*r and conn(S,B): break
        p=random.randrange(1,4**r); s,f,K,k=run(S,B,p,6000); ok=s=='ran' and closed(f,k-1); tot+=1; bad+=not ok; Ks[K]=Ks.get(K,0)+1; least=min(least,k)
        if not ok: print(r,S,p,s,K)
print('connected frames with 2 or 3 pairs, any p, one comparison:',tot,'runs, failures',bad,'| layers used',Ks,'| things taken in the hand, at least',least)
