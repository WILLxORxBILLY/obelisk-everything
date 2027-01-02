"""More build attempts for the patterns that did not build (48 seeds each, 1200 tries per glue step)."""
import sys, json
from concurrent.futures import ProcessPoolExecutor
from build48 import attempt
PATS=[['d4']*5+['d8']*2+['d10'],['d4']*4+['d6']+['d8']*2+['d10'],['d4']*3+['d8']+['e7']*4,['d4']+['e8']+['d10']*3]
def job(a):
    pat,s=a; return '+'.join(pat),attempt((pat,50000+s,1200)) is not None
if __name__=='__main__':
    import collections
    res=collections.Counter(); tot=collections.Counter()
    with ProcessPoolExecutor(4) as ex:
        for name,ok in ex.map(job,[(p,s) for p in PATS for s in range(24)]): tot[name]+=1; res[name]+=ok
    for k in tot: print('%-30s built %d of %d'%(k,res[k],tot[k]))
