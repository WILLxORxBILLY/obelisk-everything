"""Step 170, second road. Only the register's rule: a meaning is a set of places, adding is "in just one of the two", other is "an odd number in common", the turn of m by a is m + a if they are other.
1. A row of 80 places: random things for 12 beats, against "even places go right, odd ones left, one link at each beat". 2. The law of the wave for random marks. 3. Items that miss their beat with the
chance c: how far a place gets. 4. A square net, whose items fall into four sets: where places go. Python standard library only, fixed seed. Agent-written, Dec 30, 2026."""
import random
random.seed(170)
turn=lambda m,a: m^a if len(m&a)%2 else m
N=80; sets=[[frozenset((i,i+1)) for i in range(b,N-1,2)] for b in (0,1)]; n=0
for _ in range(400):
    m=frozenset(random.sample(range(20,60),random.choice((2,4,6)))); x=m
    for t in range(12):
        s=sets[t%2][:]; random.shuffle(s)
        for a in s: x=turn(x,a)
        assert x==frozenset(p+t+1 if p%2==0 else p-t-1 for p in m); n+=1
print('row: right for',n,'things and beats, the items of each beat in random order')
F=[[random.random() for _ in range(N)]]
for t in range(20):
    g=F[-1][:]
    for i in range(t%2,N-1,2): g[i],g[i+1]=g[i+1],g[i]
    F.append(g)
e=max(abs(F[t+1][x]+F[t-1][x]-F[t][x-1]-F[t][x+1]) for t in range(1,20) for x in range(1,N-1)); assert e<1e-12; print('wave law for random marks, largest error %.0e'%e)
for c in (0,.05,.2):
    o=[]
    for T in (20,80,320):
        s=0
        for _ in range(4000):
            x=0
            for t in range(T):
                if random.random()>=c: x+=1 if (x-t)%2==0 else -1
            s+=x*x
        o.append((T,round(s/4000,1)))
    print('items miss a beat with chance',c,': mean square of how far a place gets, after T beats:',o)
def go(p,T):
    x,y=p
    for t in range(T):
        k=t%4
        if k in(0,2): x+=1 if (x-(k==2))%2==0 else -1
        else: y+=1 if (y-(k==3))%2==0 else -1
    return x-p[0],y-p[1]
print('square net, four sets by turns (along, up, along, up): after 40 beats places have moved by',sorted({go((a,b),40) for a in range(4) for b in range(4)}))
