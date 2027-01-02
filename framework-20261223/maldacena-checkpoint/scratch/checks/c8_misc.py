from itertools import combinations, permutations
from math import comb
pc=lambda x:bin(x).count("1")
# the seven-Majorana Hamiltonian of Jafferis et al. 2022, words as printed in Kobrin et al. eq. (1)
W=[(1,2,4,5),(1,3,4,7),(1,3,5,6),(2,3,4,6),(2,3,5,7)]
B=lambda S,T:(len(S)*len(T)-len(set(S)&set(T)))%2
print("words of the 2022 experiment: any pair other?",any(B(a,b) for a,b in combinations(W,2)))
# generic 4-words on 7 Majoranas: fraction of pairs that are other
al=list(combinations(range(1,8),4)); pr=list(combinations(al,2))
print("random pair of 4-words on 7 Majoranas is other with frequency",round(sum(B(a,b) for a,b in pr)/len(pr),3))
for N in (8,16,32,64):
    tot=comb(N,4); odd=sum(comb(4,k)*comb(N-4,4-k) for k in(1,3)); print("N",N,"fraction of 4-words other to a given 4-word",round(odd/tot,3)," 16/N =",round(16/N,3))
# largest set of mutually silent 4-words on 7: Fano-type
best=0
from functools import lru_cache
adj={a:{b for b in al if b!=a and not B(a,b)} for a in al}
def ext(cur,cand):
    global best
    best=max(best,len(cur))
    cand=sorted(cand)
    for i,c in enumerate(cand):
        if len(cur)+len(cand)-i<=best: return
        ext(cur+[c],[x for x in cand[i+1:] if x in adj[c]])
ext([],al); print("largest mutually silent set of 4-words on 7 Majoranas:",best)
# the turn by one switch: how many crossings; scrambling a one-cell word with k-local turns
import random
random.seed(3)
def Bp(a,b): return (pc(a[0]&b[1])^pc(a[1]&b[0]))&1
n=64; res=[]
for _ in range(20):
    x=(1,0); sizes=[1]
    for t in range(14):
        # one layer: every cell sits in one random 4-cell word of turns
        perm=list(range(n)); random.shuffle(perm)
        for g in range(0,n,4):
            a=[0,0]
            for c in perm[g:g+4]:
                p=random.randint(1,3); a[0]|=(p&1)<<c; a[1]|=(p>>1)<<c
            if Bp(x,a): x=(x[0]^a[0],x[1]^a[1])
        sizes.append(pc(x[0]|x[1]))
    res.append(sizes)
print("mean size of one word after each layer of 4-cell turns, 64 cells:",[round(sum(r[i] for r in res)/20,1) for i in range(15)],"(random word: 48)")
