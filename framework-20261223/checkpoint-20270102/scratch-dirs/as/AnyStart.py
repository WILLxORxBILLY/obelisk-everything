"""Step 118. Python standard library only. Agent-written, Dec 29, 2026.
Start items that need not be independent: some of them add up to neither. Two countings of the things that are left when the turn carries firing to firing and nothing
is lost (HowManyAnswers.py): (1) from the start as it is, where a thing is told by its meaning; (2) from the same items taken as independent, where a thing is told by which start
items went into it, by twos. If a reading says no more than (2), the numbers are the same."""
import importlib.util,itertools,os,sys
from collections import Counter
sys.dont_write_bytecode=True
_s=importlib.util.spec_from_file_location('EveryStart',os.path.join(os.path.dirname(os.path.abspath(__file__)),'EveryStart.py')); E=importlib.util.module_from_spec(_s); _s.loader.exec_module(E)
def row(n): return frozenset((i,i+1) for i in range(n-1))
def one(n,g,K,name):
    B=E.Bn(list(g),n); P=E.made(n,B)
    # meanings: V modulo K. Write the last item of each k in K by the others
    rep={}; ks=[]
    for k in K:
        for j,r in rep.items():
            if k>>j&1: k^=r^(1<<j)
        j=k.bit_length()-1; r=k^(1<<j)
        for i in rep:
            if rep[i]>>j&1: rep[i]^=(1<<j)^r
        rep[j]=r
    def down(v):
        for j,r in rep.items():
            if v>>j&1: v^=(1<<j)^r
        return v
    start=[down(1<<i) for i in range(n)]; assert all(start)
    S,M,_,_=E.run(start,B,True,4000); by=Counter(M[a] for a in S); over=Counter(down(p) for p in P)
    assert len(S)==2*len(P) and all(by[m]==2*over[m] for m in by) and set(by)==set(over)
    print(f'{name}: {n} start items, {len(K)} of them not independent; {len(by)} meanings, {len(S)} things = 2 x {len(P)}; for each meaning {sorted(set(by.values()))}',flush=True)
if __name__=='__main__':
    for n in range(3,6):
        for g,many in E.kinds(n,E.starts(n)):
            B=E.Bn(list(g),n); U=[v for v in range(1,1<<n) if all(B(v,1<<i)==0 for i in range(n)) and (bin(v).count('1')+sum(1 for i,j in g if v>>i&1 and v>>j&1))%2==0]
            for d in range(1,4):
                for K in itertools.combinations(U,d):
                    S={0}
                    for k in K: S|={s^k for s in S}
                    if len(S)==1<<d: one(n,g,list(K),f'kind with {len(E.made(n,B))} made meanings'); break
    one(7,row(7),[0b1010101],'a row of seven whose 1st, 3rd, 5th and 7th add up to neither')
    print('always: two things for each way that start items go in, by twos')
