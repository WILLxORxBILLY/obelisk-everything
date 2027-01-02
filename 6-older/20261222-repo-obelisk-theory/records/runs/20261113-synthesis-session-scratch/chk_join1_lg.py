import sys, time; sys.path.insert(0,'.')
from chk_join1_model import *
def run(label, **kw):
    t0=time.time()
    m = Model(**kw)
    if m.kind!='trunk': m.build_green()
    (lo,hi),arr = least_gain(m)
    print(label, 'bracket', round(lo,5), round(hi,5), 'time',round(time.time()-t0,1), flush=True)
    return m
run('C1 trunk', n=6, kind='trunk')
run('C2 mu1/9 R6', n=6, Rmax=6, mu=1/9)
run('C2 mu1/36 R12', n=6, Rmax=12, mu=1/36)
run('C2 mu4/9 R6', n=6, Rmax=6, mu=4/9)
run('C6 true share', n=6, share='true')
run('C6 Rmax9', n=6, Rmax=9)
run('C6 down', n=6, split='down')
run('C6 across', n=6, split='across')
for nn in [4,8,12]:
    run('C6 mesh n=%d'%nn, n=nn)
