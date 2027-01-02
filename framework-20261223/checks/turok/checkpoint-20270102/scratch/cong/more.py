"""Exact full stage-2 tables for more codes: 200 more of each pattern from the walk files of section 7ab (not among the 120),
and every code kept by the steered walks of section 7ae.  Blocks rechecked.  Writes more.jsonl as found."""
import json, glob, random, numpy as np, io, contextlib
from concurrent.futures import ProcessPoolExecutor
from fast3 import classes
from exact import tables
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import walk32 as wk
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
BL={P1:'d10+d4+d4+d4+d4+d8+d8',P2:'d6+d6+d6+d6+e7+e7'}
def job(a):
    pat,B,src=a; D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=np.bitwise_count(D); assert not (w%4).any()
    bl=wk.block_names(D[w==4].astype(np.int64),48)
    T=tables(classes(D[(w==4)|(w==8)]),48)
    return {'pattern':pat,'src':src,'blocks':bl,'basis':list(B),'table':{','.join(map(str,k)):v for k,v in T.items()}}
if __name__=='__main__':
    seen={tuple(json.loads(l)['basis']) for l in open('fps.jsonl')}; rnd=random.Random(11); tasks=[]
    for pat in (P1,P2):
        pool=[]
        for fn in sorted(glob.glob('roam_1*.jsonl')):
            for l in open(fn):
                r=json.loads(l)
                if r['pattern']==pat and tuple(r['basis']) not in seen: pool.append(tuple(r['basis'])); seen.add(tuple(r['basis']))
        rnd.shuffle(pool); tasks+=[(pat,B,'walk') for B in pool[:200]]
    for fn in sorted(glob.glob('walk10_*.jsonl')):
        for l in open(fn):
            r=json.loads(l); B=tuple(r['basis'])
            if B not in seen: seen.add(B); tasks.append((r['pattern'],B,'steer10'))
    with ProcessPoolExecutor(4) as ex, open('more.jsonl','w') as f:
        for out in ex.map(job,tasks,chunksize=4): f.write(json.dumps(out)+'\n'); f.flush()
    print('codes: %d'%len(tasks))
