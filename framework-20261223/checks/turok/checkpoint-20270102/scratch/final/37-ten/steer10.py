"""Steer on the 10 numbers.  Distance of a code to the other pattern = min over that pattern's sampled codes of
sum_k |v_k - u_k| / range_k (v = the 10 table cells of name10.py; range over the 120 codes).  Moves as in section 7ab:
x -> x + B(x,u) u with u in the dual of the weight-4 words, weight 2 mod 4; blocks rechecked exactly after every move.
A move is kept if the distance does not grow.  Every code kept is logged with its 10 numbers."""
import numpy as np, json, time, sys, io, contextlib
from fast3 import classes
from exact import tables
from build48 import dual_basis, reduce_basis
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import walk32 as wk
TEN=json.load(open('ten.json'))['piv']; TENK=[tuple(map(int,c.split(','))) for c in TEN]
rows=[json.loads(l) for l in open('fps.jsonl')]; E=json.load(open('exact.json'))
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
V={q:[[e.get(c,0) for c in TEN] for e,r in zip(E,rows) if r['pattern']==q] for q in (P1,P2)}
RNG=[max(v[k] for q in V for v in V[q])-min(v[k] for q in V for v in V[q]) for k in range(10)]
def dist(v,tg): return min(sum(abs(a-b)/r for a,b,r in zip(v,u,RNG)) for u in tg)
def look(B):
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=np.bitwise_count(D)
    if (w%4).any(): return None
    try: blocks=wk.block_names(D[w==4].astype(np.int64),48)
    except ValueError: return None
    T=tables(classes(D[(w==4)|(w==8)]),48); return blocks,[T.get(k,0) for k in TENK]
def turn(B,u): return [x^u if bin(x&u).count('1')%2 else x for x in B]
def run(a):
    rid,mine,other,startB,seed,limit=a; rng=np.random.default_rng(seed); tg=V[other]
    cur=startB; blocks0,v=look(cur); best=dist(v,tg); f=open('walk10_%d.jsonl'%rid,'w'); f.write(json.dumps({'pattern':mine,'ten':v,'dist':best,'basis':cur})+'\n')
    D=np.zeros(1,np.uint64)
    for b in cur: D=np.concatenate([D,D^np.uint64(b)])
    dual=dual_basis(reduce_basis([int(x) for x in D[np.bitwise_count(D)==4]])); T0=time.time(); tried=0; start=best
    while time.time()-T0<limit and best>0:
        u=0
        for cf,d in zip(rng.integers(0,2,len(dual)),dual):
            if cf: u^=d
        if bin(u).count('1')%4!=2: continue
        nb=reduce_basis(turn(cur,u))
        if len(nb)!=24: continue
        r=look(nb); tried+=1
        if r is None or r[0]!=blocks0: continue
        d=dist(r[1],tg)
        if d<=best:
            cur,best=nb,d; f.write(json.dumps({'pattern':mine,'ten':r[1],'dist':d,'basis':cur})+'\n'); f.flush()
    return rid,mine,start,best,tried
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    lim=float(sys.argv[1]) if len(sys.argv)>1 else 720
    bas={q:[r['basis'] for r in rows if r['pattern']==q] for q in (P1,P2)}
    # start: the sampled code of each pattern closest to the other pattern, and the second closest
    starts=[]
    for q,o in ((P1,P2),(P2,P1)):
        order=sorted(range(len(V[q])),key=lambda i:dist(V[q][i],V[o])); starts+=[(q,o,bas[q][order[0]]),(q,o,bas[q][order[1]])]
    jobs=[(i,q,o,B,100+i,lim) for i,(q,o,B) in enumerate(starts)]
    with ProcessPoolExecutor(4) as ex:
        for rid,mine,s0,b,n in ex.map(run,jobs): print('walker %d (%s): moves tried %d; distance %.4f -> %.4f'%(rid,mine,n,s0,b),flush=True)
