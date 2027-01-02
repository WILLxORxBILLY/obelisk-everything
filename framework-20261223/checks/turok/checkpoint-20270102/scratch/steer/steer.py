"""Steered search.  Start from a finished code of one pattern; move by turns x -> x + B(x,u) u, with u of weight 2 mod 4 and
even overlap with every block word, so the blocks stay; after each move the blocks are rebuilt and checked exactly.
Keep a move if (A8, t) gets no further from the nearest (A8, t) reached by the other pattern (t = ordered pairs of weight-8
words sharing 4 places).  Stop when equal or after the time limit.  Each step is logged to steer_<run>.jsonl."""
import numpy as np, json, time, sys, io, contextlib
from build48 import pc, dual_basis, reduce_basis
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import walk32 as wk
rows=[json.loads(l) for l in open('glue.jsonl') if json.loads(l)['basis']]
def at(fp): return fp.get('8,8,8',0),fp.get('8,8,4',0)
def evaluate(B):
    D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=pc(D)
    if (w%4).any(): return None
    W4=D[w==4]; W8=D[w==8]
    try: blocks=wk.block_names(W4.astype(np.int64),48)
    except ValueError: return None
    t=int((pc(W8[:,None]&W8[None])==4).sum()); return blocks,len(W8),t
def turn(B,u): return [x^u if bin(x&u).count('1')%2 else x for x in B]
def run(args):
    run_id,mine,other,seed,limit=args; rng=np.random.default_rng(seed)
    targets={at(r['fp']) for r in rows if r['pattern']==other}
    start=[r for r in rows if r['pattern']==mine]; cur=start[rng.integers(len(start))]['basis']; e=evaluate(cur); blocks0=e[0]
    dist=lambda a8,t:min(abs(a8-A)*200+abs(t-T) for A,T in targets)
    best=dist(e[1],e[2]); T0=time.time(); log=open('steer_%d.jsonl'%run_id,'w'); steps=0
    W4=[]
    D=np.zeros(1,np.uint64)
    for b in cur: D=np.concatenate([D,D^np.uint64(b)])
    tet=reduce_basis([int(x) for x in D[pc(D)==4]]); dual=dual_basis(tet)
    while time.time()-T0<limit and best>0:
        coef=rng.integers(0,2,len(dual)); u=0
        for cf,d in zip(coef,dual):
            if cf: u^=d
        if bin(u).count('1')%4!=2: continue
        nb=reduce_basis(turn(cur,u))
        if len(nb)!=24: continue
        e=evaluate(nb); steps+=1
        if e is None or e[0]!=blocks0: continue
        d=dist(e[1],e[2])
        if d<=best:
            cur,best=nb,d; log.write(json.dumps({'A8':e[1],'t':e[2],'dist':d,'basis':cur})+'\n'); log.flush()
    return run_id,mine,best,steps
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    P1,P2='d4^4 d8^2 d10','d6^4 e7^2'; lim=float(sys.argv[1]) if len(sys.argv)>1 else 480
    jobs=[(0,P1,P2,11,lim),(1,P1,P2,12,lim),(2,P2,P1,13,lim),(3,P2,P1,14,lim)]
    with ProcessPoolExecutor(4) as ex:
        for rid,mine,best,steps in ex.map(run,jobs): print('run %d (moving %s): moves tried %d, final distance %d'%(rid,mine,steps,best),flush=True)
