# Does worst(s) grow in a real round, with the start kept? Every graph up to 5 items (minimal starts) + random 6-9 item starts. Exact.
import itertools, random
from fractions import Fraction as F
def meanings(n,E):
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    row=lambda c: sum((bin(adj[j]&c).count('1')&1)<<j for j in range(n))
    # meaning = row (F7). keep a representative coefficient vector for B
    rep={}; cnt={}
    for i in range(n):
        m=row(1<<i); rep.setdefault(m,1<<i); cnt[m]=cnt.get(m,0)+1
    B=lambda a,b: bin(a&rep[b]).count('1')&1          # a is a row, rep[b] a coefficient vector
    while True:
        new={}
        ks=list(rep)
        for a in ks:
            for b in ks:
                if B(a,b) and (a^b) not in rep and (a^b) not in new: new[a^b]=rep[a]^rep[b]
        if not new: break
        rep.update(new)
    S=sorted(rep)
    return S,B,cnt
def together(S,B):
    S=[s for s in S if s]
    if not S: return False
    seen={S[0]}; fr=[S[0]]
    while fr:
        a=fr.pop()
        for b in S:
            if b not in seen and B(a,b): seen.add(b); fr.append(b)
    return len(seen)==len(S)
def worst(x,s,S,B): 
    return max(F(x[w],x[w^s]) for w in S if B(w,s))
def run(S,B,cnt,rounds,traces):
    P={w:[(u,w^u) for u in S if B(u,w)] for w in S}
    x0={w:cnt.get(w,0)*(1 if traces==2 else 2) for w in S}      # one trace per pair = doubled start, all counts read as 2x
    x=dict(x0); hist=[x]
    for _ in range(rounds):
        x={w:x0[w]+sum(x[u]*x[v] for u,v in P[w]) for w in S}; hist.append(x)
    return hist
if __name__=='__main__':
    rnd=random.Random(3); grew={}; tot={}; ex={}; apart_fail=0
    cases=[(n,[e for k,e in enumerate(itertools.combinations(range(n),2)) if m>>k&1]) for n in range(2,5) for m in range(1,1<<(n*(n-1)//2))]
    cases+=[(n,[e for e in itertools.combinations(range(n),2) if rnd.random()<.5]) for n in (5,5,5,6,6,7,7,8) for _ in range(12)]
    for n,E in cases:
        if not E: continue
        S,B,cnt=meanings(n,E); S=[s for s in S if s]
        if len(S)>40 or not together(S,B): continue
        apart_fail+=len({tuple(B(a,b) for b in S) for a in S})<len(S)
        for tr in (1,2):
            h=run(S,B,cnt,9,tr); key=(len(S),tr); tot[key]=tot.get(key,0)+1; g=False
            for t in range(len(h)-1):
                if min(h[t].values())==0: continue
                for s in S:
                    a,b=worst(h[t],s,S,B),worst(h[t+1],s,S,B)
                    if b>a:
                        g=True
                        if key not in ex or n<ex[key][0]: ex[key]=(n,E,t,s,float(a),float(b),dict(h[t]),dict(h[t+1]) if len(S)<4 else '')
            grew[key]=grew.get(key,0)+g
    print('starts where two different reached meanings are read alike by all reached meanings:',apart_fail)
    for k in sorted(tot): print('meanings %d, traces per pair %d: starts %d, starts where some worst(s) grew in a round after every meaning was present: %d'%(k+(tot[k],grew[k])))
    for k in sorted(ex): print(k,ex[k][:6], ex[k][6:] if k[0]==3 else ex[k][6])
