import sys, os, statistics, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mine as M
from collections import Counter, defaultdict
exps=M.load()
# variant: dry plateau last 5 min where >=2 readings, else 10
orig=M.win
def measure5(e,P):
    # monkeypatch: plateau from 5-min window if >=2 readings
    return M.measure(e,P)
B=dict(M.BASEP)
M.report('A: plateau 10/10 (as run)',B,exps)
M.report('B: no settled requirement',dict(B,settle=False),exps)
M.report('C: frozen 5-min windows, adapted base range',dict(B,drytail=5),exps)
M.report('D: last settled step (not highest)',dict(B,top='last'),exps)
M.report('E: wet-first anchor (dry still required as plan)',dict(B,anchor='wetfirst'),exps)
M.report('F: excluding base rate 74',B,exps,filt=lambda e: not any(70<=r[1]<=78 for r in e['runs'].get('DRY',[{'raw':[]}])[0]['raw'] if r[1] is not None))
M.report('G: unburned',B,exps,filt=lambda e: not e['burned'])
M.report('H: burned',B,exps,filt=lambda e: e['burned'])
# interruptions: zero-rate reading between positive ones followed by a time gap
def interrupted(raw):
    x=M.clean(raw,'keep'); pos=[i for i,v in enumerate(x) if v[1]>0]
    return any(x[i][1]==0 for i in range(pos[0],pos[-1])) if pos else False
def any_int(e):
    return any(interrupted(r['raw']) for lab in ('DRY','WET') for r in e['runs'].get(lab,[]) if not r['runon'])
print("\nexperiments with a mid-run zero-rate reading (dry or rained-on wet):", sum(any_int(e) for e in exps))
rows=[M.measure(e,B) for e in exps]
used=[r for r in rows if 'idx' in r]
ik={tuple(e['key']) for e in exps if any_int(e)}
print("  of the 55 test-C experiments:", sum(tuple(r['key']) in ik for r in used))
print("  of the 37 speed-ratio:", sum(tuple(r['key']) in ik for r in rows if 'speed' in r))
M.report('I: excluding experiments with a mid-run zero-rate reading',B,exps,filt=lambda e: not any_int(e))
# 5-min plateau where readings allow: implement by computing both
def m5(e):
    o=M.measure(e,dict(B,drytail=10))
    return o
