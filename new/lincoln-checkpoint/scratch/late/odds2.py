# one x, one y, one act at a time. The odds of a ready comparison read only what it makes: x : y : x+y = p : q : r. Exact chance that [y,x] (it makes x+y) is still not made after L acts.
def left(p,q,r,L):
    W={(1,1):1.0}; out=[]
    for n in range(L):
        Z={}
        for (a,b),w in W.items():
            c=n+2-a-b; X=p*(2*b*c+1-a); Y=q*(2*a*c+1-b); C=r*(2*a*b-c); k=X+Y+C
            for d,m in (((a+1,b),X),((a,b+1),Y),((a,b),C-r)):
                if m>0: Z[d]=Z.get(d,0)+w*m/k
        W=Z
        if n+1 in (10,50,150,300): out.append('%.4f'%sum(W.values()))
    return out
for o in ((1,1,1),(1,1,10),(10,10,1),(1,5,25)): print('odds x : y : x+y =',o,'| not made after 10, 50, 150, 300 acts:',left(*o,300))
# a chooser by chance that prefers the oldest: with chance 1/10 the oldest ready one, else an even choice
import random
def oldest(e,N,rng):
    m=[1,2]; done=set(); ptr=0
    order=[(0,0)]; 
    def pairs():
        n=1
        while True:
            for i in range(n+1): yield (i,n)
            for j in range(n): yield (n,j)
            n+=1
    g=pairs(); nxt=next(g); 
    while len(m)<N:
        if rng.random()<e:
            while nxt in done or max(nxt)>=len(m) or m[nxt[0]]==m[nxt[1]]:
                if max(nxt)>=len(m): break
                nxt=next(g)
            p=nxt
            if max(p)>=len(m): continue
        else:
            p=(rng.randrange(len(m)),rng.randrange(len(m)))
            if m[p[0]]==m[p[1]] or p in done: continue
        done.add(p); m.append(m[p[0]]^m[p[1]])
    return (1,0) in done
rng=random.Random(2)
print('one act in ten goes to the oldest ready one: [y,x] made in',sum(oldest(.1,400,rng) for _ in range(500)),'of 500 runs of 400 acts')
