import json, failures
from multiprocessing import Pool
if __name__=='__main__':
    runs=json.load(open('../../raw/failures/runs.json'))
    idx={(r['fam'],r['lam'],r['tau'],r['m'],r['seed']):r for r in runs}
    keys=[('habit',0.85,0.1,3,s) for s in range(30) if idx[('habit',0.85,0.1,3,s)]['X']==2][:1]+[('plan',1.0,0.2,3,0),('habit',0.95,0.1,5,0),('plan',0.85,0.1,7,1),('habit',1.0,0.1,0,4),('plan',1.0,0.05,2,7)]
    with Pool() as p: out=p.map(failures.one,keys)
    for k,o in zip(keys,out): print(k, o==idx[k])
