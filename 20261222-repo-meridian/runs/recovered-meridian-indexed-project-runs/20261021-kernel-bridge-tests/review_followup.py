"""Labelled post-review checks; original protocol/results are not retuned.

Expected: the contact scale failure survives either threshold convention and
an off-threshold centroid. Finite known support admits finite reconstruction;
energies grouped by identical passive loss rates form an exact closed state.
This qualifies the review's overly broad 'no finite moment list' statement.
"""
import hashlib
import json
import math
from fractions import Fraction as F
from pathlib import Path
ROOT=Path(__file__).parent
CFG=json.loads((ROOT/'configuration.json').read_text(encoding='utf-8'))
original_files=['protocol.md','configuration.json','check_bridges.py','results.json','grid.json']
before={name:hashlib.sha256((ROOT/name).read_bytes()).hexdigest() for name in original_files}
checks=[]
def check(name,passed,evidence=None):
    checks.append({'name':name,'passed':bool(passed),'evidence':evidence})
    assert passed,checks[-1]
def solve(matrix,values):
    n=len(values); a=[list(row)+[b] for row,b in zip(matrix,values)]
    for col in range(n):
        pivot=next(i for i in range(col,n) if a[i][col])
        a[col],a[pivot]=a[pivot],a[col]
        scale=a[col][col];a[col]=[v/scale for v in a[col]]
        for i in range(n):
            if i==col:continue
            factor=a[i][col]
            a[i]=[x-factor*y for x,y in zip(a[i],a[col])]
    return [row[-1] for row in a]

# Two conventions and a sequence of centroids not on the interface.
contacts=[]
for r in map(lambda v:F(str(v)),CFG['radii']):
    for shift in [F(0),r/4]:
        c=1+shift; xs=[c-r,c+r]
        for convention in ['greater_or_equal','strictly_greater']:
            rate=lambda x:F(10 if (x>=1 if convention=='greater_or_equal' else x>1) else 1)
            true=sum(rate(x) for x in xs); prediction=2*rate(c)
            error=abs(true-prediction)/true
            check('contact scale failure survives boundary convention',error==F(9,11))
            contacts.append({'radius':str(r),'centroid':str(c),'convention':convention,
                             'power':str(true),'centroid_prediction':str(prediction),'relative_error':str(error)})

# Five distinct known positions: moments zero through four recover all weights.
xs=[1+F(1,2)*F(str(u)) for u in CFG['support_offsets']]
matrix=[[x**k for x in xs] for k in range(5)]
recovery=[]
for name,weights in CFG['patterns'].items():
    e=[2*F(str(w)) for w in weights]
    moments=[sum((x**k)*v for x,v in zip(xs,e)) for k in range(5)]
    restored=solve(matrix,moments)
    check('finite support reconstructs from finite moments: '+name,restored==e)
    recovery.append({'pattern':name,'recovered_exactly':restored==e})

# Two different spatial energy patterns with the same two rate-bin totals.
patterns=[[F(1),F(0),F(1),F(0),F(0)],[F(0),F(1),F(0),F(0),F(1)]]
rates=[F(1 if x<1 else 10) for x in xs]
def group(e):
    return {rate:sum(v for v,g in zip(e,rates) if g==rate) for rate in set(rates)}
groups=[group(e) for e in patterns]
centroids=[sum(x*v for x,v in zip(xs,e))/sum(e) for e in patterns]
check('different spatial centroids but equal rate-bin energies',groups[0]==groups[1] and centroids[0]!=centroids[1],list(map(str,centroids)))
trajectories=[]
for t in CFG['time_points']:
    full=[sum(float(v)*math.exp(-float(g)*t) for v,g in zip(e,rates)) for e in patterns]
    reduced=sum(float(v)*math.exp(-float(g)*t) for g,v in groups[0].items())
    check('rate grouping predicts both full trajectories',all(math.isclose(v,reduced,rel_tol=1e-12,abs_tol=1e-12) for v in full))
    trajectories.append({'time':t,'full_energy_left':full[0],'full_energy_right':full[1],'two_bin_energy':reduced})
for e in patterns:
    grouped=group(e)
    for g in grouped:
        full_rate=-sum(v*rate for v,rate in zip(e,rates) if rate==g)
        check('rate-bin balance closes exactly',full_rate==-g*grouped[g])

# Derived descriptive summaries, keeping degenerate patterns separate.
grid=json.loads((ROOT/'grid.json').read_text(encoding='utf-8'))
nondegenerate=[r for r in grid if r['variance']>0]
check('variance correction remains absent at contact',all(r['predictions']['centroid_and_variance'] is None for r in grid if r['field']=='contact_step'))
after={name:hashlib.sha256((ROOT/name).read_bytes()).hexdigest() for name in original_files}
check('original batch unchanged',before==after)
result={'status':'passed','scope':'Labelled post-review sensitivity and constructive finite-state clarification; no new coupling family or retuning',
        'checks':checks,'contact_sensitivity':contacts,'finite_moment_recovery':recovery,
        'rate_class_example':{'positions':list(map(str,xs)),'rates':list(map(str,rates)),
                              'energies':[[str(v) for v in e] for e in patterns],
                              'centroids':list(map(str,centroids)),
                              'shared_group_energy':{str(k):str(v) for k,v in groups[0].items()},
                              'trajectories':trajectories},
        'accuracy_summary_scope':{'all_grid_cases':len(grid),'nonzero_spread_cases':len(nondegenerate),
                                  'zero_spread_cases':len(grid)-len(nondegenerate),
                                  'note':'Single-compartment patterns are exact/zero-drift by construction and are not evidence for general centroid sufficiency.'},
        'original_file_hashes_unchanged':before,
        'review_adjudication':{'accepted':['threshold sensitivity','step second-order N/A','explicit x_min domain','degenerate pattern qualification','mass/position as assumptions','no location-causality discovery','differential depletion terminology'],
                               'qualified':['A finite known five-compartment system is reconstructible from five raw moments; the review\'s no-finite-moment claim applies only to unrestricted distributions/support, not this finite system.','Affine/quadratic conditions concern coupling values on allowed support and all admissible energy allocations. Restricted allocation families can admit smaller summaries.','Instantaneous readout sufficiency is distinct from closed predictive state. Equal-rate bins provide a constructive exact reduction under the selected uncoupled loss law.']}}
(ROOT/'review-followup.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
print(json.dumps({'status':'passed','checks':len(checks),'contact_cases':len(contacts),'exact_finite_reconstructions':len(recovery),
                  'rate_group_centroids':list(map(str,centroids)),'nonzero_spread_grid_cases':len(nondegenerate),'original_batch_unchanged':before==after},indent=2))
