"""Level (4,4,8) for every code in hand (sections 7aa, 7ab, 7ad, 7ae, 7af; distinct bases).  For each code: A8 and the counts
of ordered triples (weight-4, weight-4, weight-8) by class.  A cross pair meets the level when
    N(code of the second pattern) - N(code of the first) - (1/8) J  is a multiple of the shifted J.
Found by a canonical form (remove the shifted-J part at one fixed class) and a hash lookup."""
import json, glob, numpy as np, io, contextlib
from fractions import Fraction as F
from concurrent.futures import ProcessPoolExecutor
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import walk32 as wk
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
def gather():
    out={}
    for fn in ['glue.jsonl']:
        for l in open(fn):
            r=json.loads(l)
            if r['basis']: out.setdefault(tuple(r['basis']),r['pattern'])
    for fn in sorted(glob.glob('roam_1*.jsonl'))+sorted(glob.glob('walk10_*.jsonl'))+['more.jsonl','fps.jsonl']:
        for l in open(fn): r=json.loads(l); out.setdefault(tuple(r['basis']),r['pattern'])
    return out
def job(item):
    B,pat=item; D=np.zeros(1,np.uint64)
    for b in B: D=np.concatenate([D,D^np.uint64(b)])
    w=np.bitwise_count(D); W4=D[w==4]; W8=D[w==8]
    bl='+'.join(wk.block_names(W4.astype(np.int64),48))
    o=np.bitwise_count(W4[:,None]&W4[None]).astype(np.int64)            # 26 x 26
    oa=np.bitwise_count(W4[:,None]&W8[None]).astype(np.int64)           # 26 x A8
    T=np.bitwise_count((W4[:,None,None]&W4[None,:,None])&W8[None,None,:]).astype(np.int64)
    key=((o[:,:,None]*9+oa[:,None,:])*9+oa[None,:,:])*9+T
    u,c=np.unique(key.ravel(),return_counts=True)
    return pat,bl,len(W8),list(B),{int(k):int(v) for k,v in zip(u,c)}
if __name__=='__main__':
    items=list(gather().items())
    with ProcessPoolExecutor(4) as ex: res=list(ex.map(job,items,chunksize=8))
    json.dump(res,open('all448.json','w'))
    print('codes: %d (first pattern %d, second %d); blocks as named: %s'%(len(res),sum(r[0]==P1 for r in res),sum(r[0]==P2 for r in res),
          all(r[1]==('d10+d4+d4+d4+d4+d8+d8' if r[0]==P1 else 'd6+d6+d6+d6+e7+e7') for r in res)))
