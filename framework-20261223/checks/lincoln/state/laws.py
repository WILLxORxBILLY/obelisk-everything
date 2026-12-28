# one pair: meanings 1=x, 2=y, 3=x+y. A law sees the counts (or only which are there) and an ordered other pair.
import itertools
B=lambda u,v:u!=v and u and v
turn=lambda a,x:x^a if B(a,x) else x
worlds=[c for c in itertools.product(range(5),repeat=3) if sum(k>0 for k in c)>=2]            # every start with an other pair, up to 4 of each
def pairs(c): return [(u,v) for u in (1,2,3) for v in (1,2,3) if B(u,v) and c[u-1] and c[v-1]]
def acts(L,c): return [p for p in pairs(c) if L(c,*p)]
def nameless(L): return all(L(tuple(c[turn(a,x)-1] for x in (1,2,3)),turn(a,u),turn(a,v))==L(c,u,v) for c in worlds for a in (1,2,3) for u,v in pairs(c))
def starts(L): return next((c for c in worlds if not acts(L,c)),None)                         # a start at which the law is frozen
def run(L,c,n):
    """items are derivations: a pair of items is made once; a repeat adds nothing"""
    it=[(w,None) for w in (1,2,3) for _ in range(c[w-1])]; done=set(); out=[]
    for _ in range(n):
        m=tuple(sum(i[0]==w for i in it) for w in (1,2,3)); a=acts(L,m); new=[(i,j) for i in range(len(it)) for j in range(len(it)) if (it[i][0],it[j][0]) in a and (i,j) not in done]
        out.append((m,len(a),len(new))); done|=set(new); it+=[(it[i][0]^it[j][0],(i,j)) for i,j in new]
        if len(it)>400: break
    return out
S=lambda c,u,v:c[(u^v)-1]
least=lambda c:min(k for k in c if k)
laws={'every pair':lambda c,u,v:True,'noCopy (sum not there)':lambda c,u,v:S(c,u,v)==0,'audit 1: sum there at most once':lambda c,u,v:S(c,u,v)<=1,
 'audit 2: both there once':lambda c,u,v:c[u-1]==c[v-1]==1,'rarest: both as rare as the rarest pair':lambda c,u,v:c[u-1]+c[v-1]==min(c[p-1]+c[q-1] for p,q in pairs(c))}
def state(L):
    """F22: worlds with the same meanings present are one state (State.lean). Two of them that the law treats differently, if any."""
    seen={}
    for c in worlds:
        k=tuple(x>0 for x in c); s=set(acts(L,c))
        if k in seen and seen[k][1]!=s: return seen[k][0],c
        seen.setdefault(k,(c,s))
for n,L in laws.items():
    f=starts(L); print('%-42s nameless %s | frozen at start %s | one state, two answers %s | from x,y: %s'%(n,nameless(L),f,state(L),[(m,a,k) for m,a,k in run(L,(1,1,0),5)]))
# laws that see only which meanings are there: list them all
W=[c for c in itertools.product((0,1),repeat=3) if sum(c)>=2]; cfg=[(c,u,v) for c in W for u,v in pairs(c)]; ok=[]
for bits in itertools.product((False,True),repeat=len(cfg)):
    d=dict(zip(cfg,bits))
    if all(d[(tuple(c[turn(a,x)-1] for x in (1,2,3)),turn(a,u),turn(a,v))]==d[(c,u,v)] for c,u,v in cfg for a in (1,2,3)): ok.append(d)
print('sees only which: all',2**len(cfg),'| nameless',len(ok),'| and acting at every start',sum(all(any(d[(c,u,v)] for u,v in pairs(c)) for c in W) for d in ok))
