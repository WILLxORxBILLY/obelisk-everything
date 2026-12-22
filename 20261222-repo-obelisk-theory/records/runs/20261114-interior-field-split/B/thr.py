import sys, json; sys.path.insert(0,'.')
from drive import *
jobs = {
 'ring_Aplus_least_gain_strong': ('ringAp', dict(es='top', qs=5)),
 'Aplus_least_gain_strong': ('Ap', dict(es='top', qs=5)),
 'Cplus_least_gain_faint': ('Cp', dict(es=0.01, qs=0.01)),
 'Cminus_least_gain_faint': ('Cm', dict(es=0.01, qs=0.01)),
 'Cminus_least_gain_top_insidefull': ('Cm', dict(es='top', qs=5)),
 'Aplus_reach05_least_gain_strong': ('Ap', dict(es='top', qs=5, ell=0.5)),
 'Cplus_reach05_least_gain_faint': ('Cp', dict(es=0.01, qs=0.01, ell=0.5)),
 'Cminus_reach05_least_gain_faint': ('Cm', dict(es=0.01, qs=0.01, ell=0.5)),
 'Aplus_kap3_least_gain_strong': ('Ap', dict(es='top', qs=5, kap=3)),
 'Cplus_kap3_least_gain_faint': ('Cp', dict(es=0.01, qs=0.01, kap=3)),
 'Cminus_kap3_least_gain_faint': ('Cm', dict(es=0.01, qs=0.01, kap=3)),
}
keys = sys.argv[1:]
scan = [0.25*i for i in range(2, 41)]
out = {}
for k in keys:
    law, kw = jobs[k]
    t, res = threshold(law, scan, **kw)
    out[k] = dict(thr=t, scan=[(g, L) for g, L in res])
    print(k, t, 'scan:', ''.join('L' if L else '.' for g, L in res), flush=True)
print('UNSETTLED', unsettled)
json.dump(out, open('thr_'+keys[0]+'.json','w'))
