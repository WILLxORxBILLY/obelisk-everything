# all laws on one pair that see only which meanings are present; keep the nameless ones; test every route that was put forward
import itertools
B=lambda u,v:u!=v; turn=lambda a,x:x^a if a!=x else x
W=[frozenset(s) for k in (2,3) for s in itertools.combinations((1,2,3),k)]; prs=lambda M:[(p,q) for p in M for q in M if p!=q]; cfg=[(M,p,q) for M in W for p,q in prs(M)]
laws=[dict(zip(cfg,b)) for b in itertools.product((0,1),repeat=len(cfg))]
nl=[L for L in laws if all(L[(frozenset(turn(a,x) for x in M),turn(a,p),turn(a,q))]==L[(M,p,q)] for M,p,q in cfg for a in (1,2,3))]
T=frozenset((1,2,3)); two=frozenset((1,2)); acts=lambda L,M:any(L[(M,p,q)] for p,q in prs(M))
tests={'acts at x,y':lambda L:acts(L,two),'acts at x,y,x+y':lambda L:acts(L,T),'acts at every start':lambda L:all(acts(L,M) for M in W),
 'an added thing never stops a pair':lambda L:all(L[(N,p,q)] for M in W for N in W if M<=N for p,q in prs(M) if L[(M,p,q)]),
 'reads the pair only':lambda L:len({L[c] for c in cfg})==1,'ALL: every other pair acts':lambda L:all(L.values())}
nl.sort(key=lambda L:(acts(L,two),acts(L,T)))
print('laws',len(laws),'nameless',len(nl)); V={k:[int(f(L)) for L in nl] for k,f in tests.items()}
for k,v in V.items(): print('%-36s'%k,v)
i=[n for n in range(len(nl)) if V['acts at x,y'][n]]
print('among those that act at x,y: ALL =',[V['ALL: every other pair acts'][n] for n in i],'and every route gives the same:',all([v[n] for n in i]==[V['ALL: every other pair acts'][n] for n in i] for k,v in V.items() if k!='acts at x,y'))
