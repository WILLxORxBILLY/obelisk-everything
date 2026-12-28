# Agent-written, 2026-12-28. The record's Markov claim for wiring (Dec 20, turn 7204, sections VIII and IX; README, "The Markov
# claim for wiring"). Own code, no libraries. An elementary expression is a pair of distinct ports; expressions keep their names;
# wirings are counted up to renaming of ports. Readings: parity alone (G), meeting and parity (overlap sizes), one turn and another
# reading, and G with K (the sets of expressions that cancel at every port). 6 expressions take about 30 s, so they are in
# wiring_checks_6.log (run once with this code).
import itertools, time
def configs(n):
    # labeled elementary expressions (two distinct ports each), ports named by first appearance; canonical up to renaming
    out=set()
    def rec(edges,p):
        if len(edges)==n:
            out.add(canon(edges)); return
        for a,b in itertools.combinations(range(p),2): rec(edges+[(a,b)],p)
        for a in range(p): rec(edges+[(a,p)],p+1)
        rec(edges+[(p,p+1)],p+2)
    rec([],0); return out
def canon(edges):
    # rename ports by first appearance, trying both orders inside every edge: the least result is canonical
    best=None
    for flips in itertools.product((0,1),repeat=len(edges)):
        m={}; res=[]
        for (a,b),f in zip(edges,flips):
            for q in ((b,a) if f else (a,b)):
                if q not in m: m[q]=len(m)
            res.append(tuple(sorted((m[a],m[b]))))
        res=tuple(res)
        if best is None or res<best: best=res
    return best
def mask(e): return (1<<e[0])|(1<<e[1])
def G(ms): n=len(ms); return tuple(bin(ms[i]&ms[j]).count('1')&1 for i in range(n) for j in range(i+1,n))
def overl(ms): n=len(ms); return tuple(bin(ms[i]&ms[j]).count('1') for i in range(n) for j in range(i+1,n))
def Kspace(ms):
    n=len(ms); return frozenset(S for S in range(1,1<<n) if (lambda v:v==0)(eval_xor(ms,S)))
def eval_xor(ms,S):
    v=0
    for i in range(len(ms)):
        if S>>i&1: v^=ms[i]
    return v
def turn(ms,a,b):   # T_a(b) = b xor beta(a,b) a
    ms=list(ms)
    if bin(ms[a]&ms[b]).count('1')&1: ms[b]^=ms[a]
    return tuple(ms)
def one_turn_sig(ms):
    n=len(ms); return (overl(ms),tuple(overl(turn(ms,a,b)) for a in range(n) for b in range(n) if a!=b))
# update law: a turn T_a(b) is the column addition E (b += beta(a,b) a). G' = E^T G E and K' = E^-1 K (E^-1 = E over two values)
def Gfull(ms): n=len(ms); return [[bin(ms[i]&ms[j]).count('1')&1 for j in range(n)] for i in range(n)]
ok=True; cnt=0; miss_pair=0; amb=0
for n in (2,3,4,5):
    cl=configs(n); M=[tuple(mask(e) for e in c) for c in cl]
    for m in M:
        g=Gfull(m); K0=Kspace(m)
        for a in range(n):
            for b in range(n):
                if a==b: continue
                beta=g[a][b]; m2=turn(m,a,b)
                E=[[int(i==j) for j in range(n)] for i in range(n)]
                if beta: E[a][b]=1                     # column b of M' = column b + column a
                Gp=[[sum(E[k][i]*g[k][l]*E[l][j] for k in range(n) for l in range(n))%2 for j in range(n)] for i in range(n)]
                ok&= Gp==Gfull(m2)
                # K' = E^-1 K: a set S of columns of M' cancels iff its image under E cancels in M
                def img(S):
                    T=0
                    for i in range(n):
                        if S>>i&1:
                            for k in range(n):
                                if E[k][i]: T^=1<<k
                    return T
                ok&= Kspace(m2)==frozenset(S for S in range(1,1<<n) if img(S) in K0)
                cnt+=1
    # pairwise state (meeting and parity) is not Markov: same state, same turn, different next reading
    by={}
    for m in M: by.setdefault(overl(m),[]).append(m)
    for st,ms in by.items():
        if len(ms)>1:
            amb+=1
            if any(len({overl(turn(x,a,b)) for x in ms})>1 for a in range(n) for b in range(n) if a!=b): miss_pair+=1
    print(f'{n} expressions: pairwise states shared by two or more wirings: {amb}; of these, told apart by the next reading after one same turn: {miss_pair}',flush=True)
    amb=miss_pair=0
print(f'update law, a consistency check of the code (it holds for any column addition; the law follows from M\' = M E): {cnt} (wiring, turn) cases, 2 to 5 expressions: the new G is E^T G E and the new K is E^-1 K every time: {"yes" if ok else "no"}')
for n in (2,3,4,5):
    cl=configs(n); M=[tuple(mask(e) for e in c) for c in cl]
    nG=len({G(m) for m in M}); nO=len({overl(m) for m in M}); nT=len({one_turn_sig(m) for m in M}); nGK=len({(G(m),Kspace(m)) for m in M})
    print(f'{n} expressions: wiring classes {len(cl)}; parity alone {nG}; meeting and parity {nO}; one turn and another reading {nT}; G and K {nGK}')
print('the record (Dec 20): 2: 2, 3, 3, 3; 3: 8, 15, 16, 16; 4: 64, 123, 139, 139 (parity alone; meeting and parity; one turn and another reading; classes)')
