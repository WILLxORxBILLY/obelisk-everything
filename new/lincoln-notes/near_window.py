# Lincoln session (Jan 2, 2027). Uses run2 from framework-20261223/closure/recount/readings_big.py (framework branch, unchanged); run from that folder.
# where is a typical cell's block at least 7 (the flat-net holding size), and what share is sure-alone?
import numpy as np, sys
from concurrent.futures import ProcessPoolExecutor
sys.path.insert(0,'.')
import readings_big as rb
def job(a):
    N,r,s=a; m,big=rb.run2((N,r,s)); return m,big
if __name__=='__main__':
    N=256; rs=[1.2,1.3,1.4,1.5,1.6,1.8,2.0]; seeds=range(6)
    jobs=[(N,r,9100000+100*int(round(10*r))+s) for r in rs for s in seeds]
    with ProcessPoolExecutor() as ex: res=list(ex.map(job,jobs))
    out={}
    for (N,r,s),v in zip(jobs,res): out.setdefault(r,[]).append(v)
    print('N=256, 12N meetings, 6 runs each: r | mean block size of a cell | largest block share')
    for r in rs: print('%.1f  %6.1f  %.3f'%(r,np.mean([v[0] for v in out[r]]),np.mean([v[1] for v in out[r]])))
