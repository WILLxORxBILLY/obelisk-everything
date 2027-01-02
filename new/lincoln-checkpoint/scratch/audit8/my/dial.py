# three places 0,1,2: yes = +1, no = swap 1 and 2; answer = not at 0. Independent of rec.py.
import itertools, random, numpy as np, math
random.seed(8)
# bare simulation of the law in F2^(2n): start items e_i, y = f-part r (plus random e-part)
def B(n,u,v): return bin(((u>>n)&(v&((1<<n)-1)))^((v>>n)&(u&((1<<n)-1)))).count('1')&1
def turn(n,a,x): return x^a if B(n,a,x) else x
def law(n,h,y):
    x=y
    for c in h: x=turn(n,y,turn(n,1<<c,x))
    return B(n,y,x)
def dial(h,r):
    p=0
    for c in h: p=(p+1)%3 if r>>c&1 else -p%3
    return int(p!=0)
bad=0
for _ in range(20000):
    n=random.randint(1,6); h=[random.randrange(n) for _ in range(random.randint(0,25))]; y=random.randrange(1<<2*n)
    bad+= law(n,h,y)!=dial(h,y>>n)
print('dial = law, 20000 random cases, mismatches',bad)
# visits formula: coefficient at v = (-1)^|v| * N_v mod 3, N_v = inner visits + 1/2 per end (1/2 = 2)
def coef(n,h):
    A=[0]
    for c in reversed(h): A.append(A[-1]^(1<<c))
    N=[0]*(1<<n)
    for v in A[1:-1]: N[v]+=1
    if h: N[A[0]]+=2; N[A[-1]]+=2
    return [(-1)**bin(v).count('1')*N[v]%3 for v in range(1<<n)]
bad=0
for _ in range(3000):
    n=random.randint(1,4); h=[random.randrange(n) for _ in range(random.randint(1,20))]; k=coef(n,h)
    for r in range(1<<n):
        E=sum(k[v]*(-1)**bin(v&r).count('1') for v in range(1<<n))%3
        bad+= int(E!=0)!=dial(h,r)
print('visit formula mismatches',bad)
# any round trip through all corners of the n-cube asks "all of n"
def cycle(n):
    path=[0]; seen={0}
    def go():
        if len(path)==1<<n: return bin(path[-1]).count('1')==1
        cs=list(range(n)); random.shuffle(cs)
        for c in cs:
            v=path[-1]^(1<<c)
            if v not in seen:
                seen.add(v); path.append(v)
                if go(): return True
                seen.discard(v); path.pop()
        return False
    assert go(); p=path+[0]; return [(p[i]^p[i+1]).bit_length()-1 for i in range(1<<n)]
for n in (2,3,4):
    print(n,'random round trips ask all of n:',all(all(dial(cycle(n),r)==int(r==(1<<n)-1) for r in range(1<<n)) for _ in range(20)))
# every query, by a round trip with side steps: at most 5*2^n entries
def gray(n): 
    g=[i^(i>>1) for i in range(1<<n)]; return g
def record(n,q):
    # choose E in F3 with E!=0 iff q=1 ; transform ; need N_v
    E=[q[r]*random.choice((1,2)) for r in range(1<<n)]; inv=pow(2,-n,3)
    k=[inv*sum(E[r]*(-1)**bin(v&r).count('1') for r in range(1<<n))%3 for v in range(1<<n)]
    N=[(-1)**bin(v).count('1')*k[v]%3 for v in range(1<<n)]
    g=gray(n)+[0]; have=[1]*(1<<n); walk=[0]     # one full round visits each corner once (the two ends make one)
    for i in range(1<<n):
        v,w=g[i],g[i+1]
        while (have[v]-N[v])%3 and i<(1<<n)-1: walk+=[w,v]; have[v]+=1; have[w]+=1
        walk.append(w)
    assert all((have[v]-N[v])%3==0 for v in range(1<<n))
    return [(a^b).bit_length()-1 for a,b in zip(walk,walk[1:])][::-1]
for n in (2,3,4,5,6):
    m=0;ok=True
    for _ in range(60):
        q=[0]+[random.randint(0,1) for _ in range((1<<n)-1)]
        h=record(n,q); m=max(m,len(h)); ok&=all(dial(h,r)==q[r] for r in range(1<<n))
    print(n,'random queries by round trip with side steps:',ok,'longest',m,'5*2^n =',5<<n)
