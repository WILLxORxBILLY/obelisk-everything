"""Two-verdict service. Build minimal clocked permutation observers directly from suffix functions."""
from collections import defaultdict
from itertools import product
from math import comb
from receipts import flags,save

def F(m,r):return sum(comb(m,j) for j in range(min(m,r)+1))
def exact(m,T,pair):
    if pair:return sum(F(m-1,min(t,T-t)) for t in range(T+1))
    s=T//2
    return F(m,s) if T%2==0 else 2*F(m-1,s)
def build(m,T,pair):
    alpha=range(m+1);tab={};rows=[]
    for w in product(alpha,repeat=T):
        x,h=flags(w)
        tab[w]=(x==0,h) if pair else (x==0,)
    keys=[tab]
    for t in reversed(range(T)):
        old=keys[-1];allkeys={}
        for w in product(alpha,repeat=t):
            allkeys[w]=tuple(old[w+(a,)] for a in alpha)
        # Canonical integer ids in the prior layer, keeping terminal outputs intact.
        if t<T-1:
            ids={x:i for i,x in enumerate(dict.fromkeys(old.values()))}
            allkeys={w:tuple(ids[old[w+(a,)]] for a in alpha) for w in allkeys}
        keys.append(allkeys)
    keys.reverse()
    names=[list(dict.fromkeys(row.values())) for row in keys]
    copies=[0];ops=[]
    for t,row in enumerate(keys):
        assert set(copies)==set(range(len(names[t])))
        q=sum(F(m-1,min(u,T-u)) for u in range(t+1)) if pair else F(m,min(t,T//2))+int(T%2==1 and t>T//2)*comb(m-1,T//2)
        assert len(copies)==q
        rows.append([len(names[t]),q])
        if t==T:break
        # Map each source copy to a vacant copy of its required target, separately for each letter.
        target={};arcs=[]
        for a in alpha:
            used=defaultdict(int);maps=[]
            for c in copies:
                dest=names[t][c][a]
                if t==T-1:dest=names[t+1].index(dest)
                key=(dest,used[dest]);used[dest]+=1
                maps.append(target.setdefault(key,len(target)))
            assert len(maps)==len(set(maps));arcs.append(maps)
        copies=[z for z,_ in target]
        ops.append(arcs)
    n=len(copies);assert n==exact(m,T,pair)
    # Complete on the common state set and then execute all scripts in both directions.
    for layer in ops:
        for a in layer:
            a.extend(sorted(set(range(n))-set(a)))
            assert sorted(a)==list(range(n))
    for w,y in tab.items():
        x=0
        for a,layer in zip(w,ops):x=layer[a][x]
        assert names[-1][copies[x]]==y
        for a,layer in zip(w[::-1],ops[::-1]):x=layer[a].index(x)
        assert x==0
    info=dict(m=m,T=T,pair=pair,cuts=rows)
    if (m,T)==(2,4):info.update(permutations=ops,outputs=[names[-1][i] for i in copies])
    return info
if __name__=='__main__':
    cases=[build(m,T,b) for m in range(1,5) for T in range(1,7) for b in [False,True]]
    save('cuts',cases)
    print(len(cases),'suffix trees,',sum((1+u['m'])**u['T'] for u in cases),'forward and inverse scripts')
    print('Two sites, four command pairs',[(u['pair'],u['cuts']) for u in cases if (u['m'],u['T'])==(2,4)])
