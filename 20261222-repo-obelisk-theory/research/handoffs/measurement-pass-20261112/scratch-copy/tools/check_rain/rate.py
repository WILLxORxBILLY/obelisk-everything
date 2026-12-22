import sys, os, statistics
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mine as M
exps=M.load(); used=[o for e in exps for o in [M.measure(e,M.BASEP)] if 'idx' in o]
for f in (0.90,0.95,1.0,1.05,1.10,1.15,1.20,1.30):
    v=[]
    for o in used:
        p,k0,m=o['_p']; J=o['top']*f; v.append(((J-p)-k0)/(J/(1+J/m)-k0))
    print(f, round(statistics.median(v),3))
