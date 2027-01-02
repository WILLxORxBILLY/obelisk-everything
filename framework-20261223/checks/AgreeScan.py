"""How many things have a past that agrees? (CHAIN step 406) Agent-written, Jan 2, 2027. Proofs: Agree.lean.
A past agrees if no thing in it has two next things in it. A next thing of x is [x, y]. Start: two linked pairs, four start things.
1. All things up to depth 3, one by one. 2. By lot at the depths 4 to 8, each thing as likely as any other. 3. A world that agrees, run on: in each beat one thing acts on the tip of a line, by lot. How many tips, and does it stop? There a thing of the past may act too.
4. The Ellis session's test: only tips act. n lines, at the start each other to each. In each round each line meets one of the n tips, by lot, itself and silent ones too; a silent one changes nothing. In how many of 4,000 worlds are all tips silent to each other after 1, 8, 12 and 60 rounds? Then nothing acts again."""
import random, itertools, sys
sys.setrecursionlimit(10000)
om=lambda a,b:((a&1)*(b>>1&1)^(a>>1&1)*(b&1)^(a>>2&1)*(b>>3&1)^(a>>3&1)*(b>>2&1))
mean=lambda z:z if isinstance(z,int) else MEAN[z]
MEAN={}
def act(x,y): z=(x,y); MEAN[z]=mean(x)^mean(y); return z
def past(z,S):
    if z not in S:
        S.add(z)
        if not isinstance(z,int): past(z[0],S); past(z[1],S)
    return S
def agrees(z):
    seen=set()
    for w in past(z,set()):
        if not isinstance(w,int):
            if w[0] in seen: return False
            seen.add(w[0])
    return True
P=[[(u,u^m) for u in range(1,16) if u!=m and om(u,u^m)] for m in range(16)]
def by_lot(D,draws,seed):
    C=[[1 if m in (1,2,4,8) else 0 for m in range(16)]]; new=[C[0][:]]; r=random.Random(seed)
    for d in range(1,D+1):
        a=C[-1]; b=C[-2] if d>1 else [0]*16; n=[sum(a[u]*a[v]-b[u]*b[v] for u,v in P[m]) for m in range(16)]; new.append(n); C.append([x+y for x,y in zip(a,n)])
    def pick(w):
        t=r.randrange(sum(w))
        for i,x in enumerate(itertools.accumulate(w)):
            if t<x: return i
    less=lambda top,m: make(pick([new[j][m] for j in range(top+1)]),m)
    def make(d,m):
        if d==0: return m
        A=C[d-1]; N=new[d-1]; B=C[d-2] if d>1 else [0]*16; i=pick([w for u,v in P[m] for w in (N[u]*A[v],B[u]*N[v])]); u,v=P[m][i//2]
        return act(make(d-1,u),less(d-1,v)) if i%2==0 else act(less(d-2,u),make(d-1,v))
    return sum(agrees(make(D,pick(new[D]))) for _ in range(draws))
def tips_only(n,worlds,seed):
    r=random.Random(seed); A=[((1<<n)-1)^(1<<i) for i in range(n)]; out={1:0,8:0,12:0,60:0}
    for _ in range(worlds):
        L=[1<<i for i in range(n)]; I=A[:]
        for t in range(1,61):
            s=[r.randrange(n) for _ in range(n)]; o=[bin(I[i]&L[s[i]]).count('1')&1 for i in range(n)]; L,I=[L[i]^(L[s[i]] if o[i] else 0) for i in range(n)],[I[i]^(I[s[i]] if o[i] else 0) for i in range(n)]
            if t in out and not any(bin(I[i]&L[j]).count('1')&1 for i in range(n) for j in range(i)): out[t]+=1
    return [round(100*x/worlds) for x in out.values()]
if __name__=='__main__':
    L=[[1,2,4,8]]; al=L[0][:]
    for d in range(1,4): old=set(L[-1]); n=[act(x,y) for x in al for y in al if om(mean(x),mean(y)) and (x in old or y in old)]; L.append(n); al+=n
    print('1. depth : things, with a past that agrees :',' ; '.join('%d: %d %d'%(d,len(x),sum(map(agrees,x))) for d,x in enumerate(L)))
    print('2. depth : drawn, with a past that agrees :',' ; '.join('%d: %d %d'%(d,n,by_lot(d,n,d)) for d,n in ((4,4000),(5,4000),(6,2000),(7,1000),(8,500))))
    for s in range(3):
        r=random.Random(s); tip=[1,2,4,8]; world=tip[:]; m=[1,2,4,8]
        for t in range(2000):
            i=r.randrange(4); k=r.randrange(len(world))
            while not om(m[i],world[k]): i=r.randrange(4); k=r.randrange(len(world))
            m[i]^=world[k]; world.append(m[i])
        print('3. run',s,': acts',2000,', things',len(world),', tips',4,', some act is still open:',any(om(m[i],w) for i in range(4) for w in world))
    print('4. lines : stopped for good, in 100, after 1, 8, 12 and 60 rounds :',' ; '.join('%d: %s'%(n,' '.join(map(str,tips_only(n,4000,n)))) for n in (2,3,4,5)))
