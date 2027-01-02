# Lincoln session (Jan 2, 2027). Uses run2 from framework-20261223/closure/recount/readings_big.py (framework branch, unchanged); run from that folder.
import numpy as np, sys
from concurrent.futures import ProcessPoolExecutor
sys.path.insert(0,'.')
import readings_big as rb
if __name__=='__main__':
    jobs=[(256,r,9200000+100*int(round(10*r))+s) for r in (0.8,1.0,1.1) for s in range(6)]+[(512,r,9300000+100*int(round(10*r))+s) for r in (1.1,1.2,1.3,1.4) for s in range(4)]
    jobs.sort(key=lambda j:-j[0])
    with ProcessPoolExecutor() as ex: res=list(ex.map(rb.run2,jobs))
    out={}
    for (N,r,s),v in zip(jobs,res): out.setdefault((N,r),[]).append(v)
    for k in sorted(out): print('N=%d r=%.1f  mean block of a cell %6.1f  largest share %.3f'%(k[0],k[1],np.mean([v[0] for v in out[k]]),np.mean([v[1] for v in out[k]])))
