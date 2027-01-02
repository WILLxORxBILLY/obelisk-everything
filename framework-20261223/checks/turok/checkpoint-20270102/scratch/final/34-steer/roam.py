"""Free random walks: every move that keeps the blocks is taken.  Every code visited is recorded (A8, t, basis) in
roam_<run>.jsonl.  Two walks per pattern.  Then: values of t mod 48 by pattern, and any (A8, t) reached by both patterns."""
import numpy as np, json, time, sys
from steer import evaluate, turn, rows
from build48 import pc, dual_basis, reduce_basis
def walk(args):
    run_id,mine,seed,limit=args; rng=np.random.default_rng(seed)
    start=[r for r in rows if r['pattern']==mine]; cur=start[rng.integers(len(start))]['basis']; blocks0=evaluate(cur)[0]
    D=np.zeros(1,np.uint64)
    for b in cur: D=np.concatenate([D,D^np.uint64(b)])
    dual=dual_basis(reduce_basis([int(x) for x in D[pc(D)==4]])); T0=time.time(); f=open('roam_%d.jsonl'%run_id,'w'); n=0
    while time.time()-T0<limit:
        coef=rng.integers(0,2,len(dual)); u=0
        for cf,d in zip(coef,dual):
            if cf: u^=d
        if bin(u).count('1')%4!=2: continue
        nb=reduce_basis(turn(cur,u))
        if len(nb)!=24: continue
        e=evaluate(nb)
        if e is None or e[0]!=blocks0: continue
        cur=nb; n+=1; f.write(json.dumps({'pattern':mine,'A8':e[1],'t':e[2],'basis':cur})+'\n'); f.flush()
    return run_id,mine,n
if __name__=='__main__':
    from concurrent.futures import ProcessPoolExecutor
    P1,P2='d4^4 d8^2 d10','d6^4 e7^2'; lim=float(sys.argv[1]) if len(sys.argv)>1 else 480
    with ProcessPoolExecutor(4) as ex:
        for rid,mine,n in ex.map(walk,[(10,P1,21,lim),(11,P1,22,lim),(12,P2,23,lim),(13,P2,24,lim)]): print('walk %d (%s): codes visited %d'%(rid,mine,n),flush=True)
