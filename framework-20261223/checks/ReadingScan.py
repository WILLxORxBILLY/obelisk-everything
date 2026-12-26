"""What a reading must be if no remaining actor can change it, and how many members can be held.
Worlds are grown as in GrowScan.py. Plain Python."""
import itertools,random
pc=lambda x:bin(x).count('1')
class World:
    def __init__(s): s.G=[0b10,0b01]
    def add(s,row):
        k=len(s.G)
        for i in range(k):
            if row>>i&1: s.G[i]|=1<<k
        s.G.append(row)
    def B(s,u,v):
        r=0
        for i,g in enumerate(s.G):
            if u>>i&1: r^=pc(g&v)&1
        return r
    def row(s,m): return sum(s.B(1<<i,m)<<i for i in range(len(s.G)))
    def q(s,u): return (pc(u)+sum(pc(g&u&((1<<i)-1)) for i,g in enumerate(s.G) if u>>i&1))&1
    def reach(s):
        st=[1<<i for i in range(len(s.G))];S=set(st);todo=list(st)
        while todo:
            a=todo.pop()
            for x in list(S):
                if a^x not in S and s.B(a,x): S.add(a^x);todo.append(a^x)
        return S
    def disclose(s,m,extra):
        assert pc(extra&m)%2==0          # W is silent to m
        s.add(s.row(m));k=len(s.G);s.add(1<<(k-1)|(extra&((1<<(k-1))-1)))
    def fresh_pair(s): s.add(0);s.add(1<<(len(s.G)-1))
def span(S):
    r={0}
    for s in S: r|={x^s for x in r}
    return r
def grown(k,rng):
    w=World()
    for _ in range(k):
        m=rng.choice(sorted(w.reach()))
        while True:
            e=rng.getrandbits(len(w.G))
            if pc(e&m)%2==0: w.disclose(m,e);break
    return w
# 1. keep an actor J and mutually silent uncharged profiles S: which words does no remaining actor touch?
rng=random.Random(5);n=0
for k in(0,1,2,3):
    w=grown(k,rng);N=2**len(w.G);act=[u for u in range(1,N) if w.q(u)];read=[u for u in range(1,N) if not w.q(u)]
    seen=set()
    for J in (act if k<3 else rng.sample(act,6)):
        level=[()]
        while level:
            nxt=[]
            for S in (level if len(level)<=40 else rng.sample(level,40)):
                keep=span(S+(J,));free=[a for a in act if not any(w.B(a,s) for s in S+(J,))]
                untouched={u for u in range(N) if not any(w.B(a,u) for a in free)}
                assert untouched==keep;n+=1;seen.add(len(S))
                nxt+=[S+(r,) for r in read if r not in keep and all(not w.B(r,s) for s in S+(J,)) and (not S or r>S[-1])]
            level=nxt
    print(f'1. {k} disclosures: the words that no remaining actor touches are exactly the span of what is kept; uncharged profiles that can be kept together: up to {max(seen)}')
print('   cases checked:',n)
# 2. nothing kept, or only uncharged profiles kept
for k in(1,2):
    w=grown(k,rng);N=2**len(w.G);act=[u for u in range(1,N) if w.q(u)];read=[u for u in range(1,N) if not w.q(u)]
    assert {u for u in range(N) if not any(w.B(a,u) for a in act)}=={0}
    for r in read:
        free=[a for a in act if not w.B(a,r)];assert {u for u in range(N) if not any(w.B(a,u) for a in free)}=={0,r}
print('2. nothing kept: every word but "neither" is touched, so it reads 0. One uncharged profile kept: only that word can read anything else')
# 2b. how many independent yes-or-no members can be held together, with or without a kept actor
def most(read,w,limit):
    best=0;todo=[((),span(()))]
    while todo:
        S,sp=todo.pop()
        best=max(best,len(S))
        nxt=[r for r in read if r not in sp and all(not w.B(r,s) for s in S)]
        for r in (nxt if len(nxt)<=limit else rng.sample(nxt,limit)): todo.append((S+(r,),span(S+(r,))))
    return best
for k in(0,1,2,3):
    w=grown(k,rng);N=2**len(w.G);read=[u for u in range(1,N) if not w.q(u)]
    # the differences r = trace + meaning are uncharged, independent and silent to each other
    assert most(read,w,99 if k<3 else 5)==k
    print(f'2b. {k} disclosures: members that can be held together: {k}')
w=World();w.fresh_pair();assert most([u for u in range(1,16) if not w.q(u)],w,99)==2
print('    compare: two pairs put in the start, no disclosure: 2')
print('ALL PASS')
