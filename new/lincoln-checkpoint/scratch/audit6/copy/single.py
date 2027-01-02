# Is one made thing enough? Which questions "is y other to u(y)?" exist for a single u built by turns from the start and y?
import random, itertools
def go(r,limit):
    N=4**r; B=[[sum(((u>>2*k)&1)*((v>>2*k+1)&1)+((u>>2*k+1)&1)*((v>>2*k)&1) for k in range(r))%2 for v in range(N)] for u in range(N)]
    T=[[y^(a if B[a][y] else 0) for y in range(N)] for a in range(N)]
    start=[(1<<i,)*N for i in range(2*r)]+[tuple(range(N))]; q=lambda u:sum(B[y][u[y]]<<y for y in range(N))
    have=list(start); seen=set(have); sig={q(u) for u in have}
    if r==1:
        i=0
        while i<len(have):
            for j in range(len(have)):
                for p,s in ((have[i],have[j]),(have[j],have[i])):
                    u=tuple(T[a][b] for a,b in zip(p,s))
                    if u not in seen: seen.add(u); have.append(u); sig.add(q(u))
            i+=1
        return len(sig),2**(N-1),'exact, all made things: %d'%len(have)
    rnd=random.Random(5); hist=[]
    for t in range(limit):
        u=tuple(T[a][b] for a,b in zip(rnd.choice(have),rnd.choice(have))); sig.add(q(u))
        if u not in seen:
            if len(have)<20000: have.append(u); seen.add(u)
            else: have[rnd.randrange(5,20000)]=u
        if t%(limit//5)==limit//5-1: hist.append(len(sig))
    return len(sig),2**(N-1),'sampled '+str(hist)
print('one pair:',go(1,0)); print('two pairs:',go(2,900000))
