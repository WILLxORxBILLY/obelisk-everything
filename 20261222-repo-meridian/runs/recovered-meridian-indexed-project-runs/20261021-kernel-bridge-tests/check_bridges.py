"""Predeclared kernel bridge probes; see protocol.md before interpreting results.

Static comparisons and Taylor bounds use exact rational arithmetic. Passive
source-off trajectories use analytic exponentials, not an ODE solver. No law
linking activation to Obelisk shape, or defining L2, is inferred or executed.
"""
from __future__ import annotations
import csv
import hashlib
import itertools
import json
import math
from fractions import Fraction as F
from pathlib import Path

ROOT = Path(__file__).parent
CFG = json.loads((ROOT/'configuration.json').read_text(encoding='utf-8'))
CHECKS = []
def f(v): return F(str(v))
def check(name, condition, evidence=None):
    CHECKS.append({'name': name, 'passed': bool(condition), 'evidence': evidence})
    if not condition: raise AssertionError(CHECKS[-1])
def g(name, x):
    if name == 'constant': return F(1)
    if name == 'affine': return 3-x
    if name == 'quadratic': return 1+x*x
    if name == 'inverse_conduction': return 1/(1+x)
    if name == 'contact_step': return F(1 if x < 1 else 10)
    raise ValueError(name)
def g2(name, x):
    if name in ['constant','affine']: return F(0)
    if name == 'quadratic': return F(2)
    if name == 'inverse_conduction': return 2/(1+x)**3
    return None

def case(name, center, radius, pattern):
    center, radius = f(center), f(radius)
    weights = [f(v) for v in CFG['patterns'][pattern]]
    check('normalized pattern '+pattern, sum(weights)==1)
    xs = [center+radius*f(u) for u in CFG['support_offsets']]
    es = [f(CFG['total_excess_energy'])*w for w in weights]
    rates = [g(name,x) for x in xs]
    E = sum(es); mu = sum(e*x for e,x in zip(es,xs))/E
    variance = sum(e*(x-mu)**2 for e,x in zip(es,xs))/E
    third_abs = sum(e*abs(x-mu)**3 for e,x in zip(es,xs))/E
    power = sum(rate*e for rate,e in zip(rates,es))
    p0 = E*g(name,center); pc = E*g(name,mu)
    p2 = None if g2(name,mu) is None else E*(g(name,mu)+g2(name,mu)*variance/2)
    covariance = sum(e*x*rate for e,x,rate in zip(es,xs,rates))/E-mu*power/E
    centroid_rate = -covariance
    row = {'field':name, 'center':float(center), 'radius_over_H':float(radius), 'pattern':pattern,
           'mass_centroid':float(sum(xs)/len(xs)), 'energy':float(E), 'excitation_centroid':float(mu),
           'variance':float(variance), 'power':float(power), 'power_exact':str(power),
           'positions':[float(x) for x in xs], 'energies':[float(e) for e in es], 'coupling_rates':[float(z) for z in rates],
           'centroid_rate':float(centroid_rate), 'predictions':{}, 'relative_errors':{}}
    for key,pred in [('geometric_center',p0),('excitation_centroid',pc),('centroid_and_variance',p2)]:
        row['predictions'][key] = None if pred is None else float(pred)
        row['relative_errors'][key] = None if pred is None else float(abs(pred-power)/power)
    check('positive coupling', min(rates)>0)
    check('physical mass centroid unchanged by excitation pattern', sum(xs)/len(xs)==center)
    if name in ['constant','affine']:
        check(name+': centroid readout exact', pc==power)
    if name == 'quadratic': check('quadratic: variance correction exact',p2==power)
    if name == 'inverse_conduction':
        b1=E*variance/(1+min(xs))**3
        b2=E*third_abs/(1+min(xs))**4
        check('inverse: centroid error bounded',abs(power-pc)<=b1)
        check('inverse: second-order error bounded',abs(power-p2)<=b2)
        check('inverse: convexity underestimation',power>=pc)
        row['absolute_bounds']={'excitation_centroid':float(b1),'centroid_and_variance':float(b2)}
    if name in ['inverse_conduction','affine']: check('decreasing coupling: excitation centroid moves toward weaker loss',centroid_rate>=0)
    if name=='constant': check('constant coupling: no excitation-centroid drift',centroid_rate==0)
    if name in ['quadratic','contact_step']: check('increasing coupling: opposite drift sign',centroid_rate<=0)
    return row, {'x':xs,'e':es,'g':rates,'E':E,'mu':mu,'variance':variance,'P':power,'P0':p0,'Pc':pc,'P2':p2,'mu_dot':centroid_rate}

rows=[]
for field,center,radius,pattern in itertools.product(CFG['couplings'],CFG['centers'],CFG['radii'],CFG['patterns']):
    row,_=case(field,center,radius,pattern); rows.append(row)
check('predeclared grid has 600 cases',len(rows)==600,len(rows))

matched=[]
def matched_pair(field,left,right,label):
    ra,a=case(field,1,F(1,2),left); rb,b=case(field,1,F(1,2),right)
    matched.append({'label':label,'field':field,'left':ra,'right':rb,
                    'same_E':a['E']==b['E'],'same_centroid':a['mu']==b['mu'],
                    'same_variance':a['variance']==b['variance'],
                    'power_difference_exact':str(a['P']-b['P'])})
    return a,b

a,b=matched_pair('inverse_conduction','center','ends','Same mass, extent, total energy and centroid; different power')
check('curved coupling refutes centroid-only exact sufficiency',a['E']==b['E'] and a['mu']==b['mu'] and a['P']!=b['P'])
a2,b2=matched_pair('inverse_conduction','matched_spread_outer','matched_spread_inner','Same energy, centroid and variance; higher structure differs')
check('nonlinear coupling not exactly determined by second moment',a2['E']==b2['E'] and a2['mu']==b2['mu'] and a2['variance']==b2['variance'] and a2['P']!=b2['P'])
check('higher-moment exact power difference',a2['P']-b2['P']==F(1,1260),str(a2['P']-b2['P']))
a3,b3=matched_pair('affine','center','ends','Equal initial power is not temporal closure')
initial_slopes=[-sum(rate*rate*e for rate,e in zip(z['g'],z['e'])) for z in [a3,b3]]
check('affine initial readout matches but slope differs',a3['P']==b3['P'] and initial_slopes[0]!=initial_slopes[1],list(map(str,initial_slopes)))

trajectories=[]
for field in ['constant','affine','inverse_conduction']:
    for pattern in ['center','ends']:
        _,z=case(field,1,F(1,2),pattern)
        for t in CFG['time_points']:
            et=[float(e)*math.exp(-float(rate)*t) for e,rate in zip(z['e'],z['g'])]
            loss=sum(float(e)*(1-math.exp(-float(rate)*t)) for e,rate in zip(z['e'],z['g']))
            E=sum(et); P=sum(float(rate)*e for rate,e in zip(z['g'],et))
            mu=sum(float(x)*e for x,e in zip(z['x'],et))/E
            check('trajectory energy accounting',math.isclose(E+loss,float(z['E']),abs_tol=1e-12))
            check('trajectory nonnegative energy and loss',min(et)>=0 and loss>=0)
            trajectories.append({'field':field,'pattern':pattern,'time':t,'retained_energy':E,'outward_power':P,
                                 'environment_gain':loss,'excitation_centroid':mu,'mass_centroid':1.0})

def trajectory(field,pattern,time):
    return next(r for r in trajectories if r['field']==field and r['pattern']==pattern and r['time']==time)
check('affine matched initial summary gives different future energy',
      not math.isclose(trajectory('affine','center',1.0)['retained_energy'],trajectory('affine','ends',1.0)['retained_energy'],rel_tol=1e-10))
check('inverse selective loss moves excitation centroid without mass motion',
      trajectory('inverse_conduction','ends',1.0)['excitation_centroid']>1.0)
for t in CFG['time_points']:
    check('constant field null: matched energy evolution',
          math.isclose(trajectory('constant','center',t)['retained_energy'],trajectory('constant','ends',t)['retained_energy'],abs_tol=1e-12))
    check('constant field null: fixed excitation centroid',
          math.isclose(trajectory('constant','ends',t)['excitation_centroid'],1.0,abs_tol=1e-12))

scale_rows=[r for r in rows if r['center']==1.0 and r['pattern']=='ends' and r['field'] in ['inverse_conduction','contact_step']]
for row in scale_rows:
    R=f(row['radius_over_H'])
    if row['field']=='inverse_conduction':
        check('symmetric inverse centroid relative error R^2/4', math.isclose(row['relative_errors']['excitation_centroid'],float(R*R/4),abs_tol=1e-12))
        check('symmetric inverse variance relative error R^4/16', math.isclose(row['relative_errors']['centroid_and_variance'],float(R**4/16),abs_tol=1e-12))
    else:
        check('contact discontinuity defeats size-only convergence',math.isclose(row['relative_errors']['excitation_centroid'],9/11,abs_tol=1e-12))

summary=[]
for field in CFG['couplings']:
    group=[r for r in rows if r['field']==field]
    for model in ['geometric_center','excitation_centroid','centroid_and_variance']:
        errors=[r['relative_errors'][model] for r in group if r['relative_errors'][model] is not None]
        if errors: summary.append({'field':field,'summary':model,'cases':len(errors),'maximum_relative_error':max(errors),'zero_error_cases':sum(e==0 for e in errors)})

result={'status':'passed','scope':CFG['status'],'seed':None,'grid_cases':len(rows),'check_count':len(CHECKS),
        'configuration_sha256':hashlib.sha256((ROOT/'configuration.json').read_bytes()).hexdigest(),
        'protocol_sha256':hashlib.sha256((ROOT/'protocol.md').read_bytes()).hexdigest(),
        'script_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        'summary':summary,'matched_pairs':matched,'affine_initial_power_slopes':list(map(str,initial_slopes)),
        'scale_series':scale_rows,'trajectories':trajectories,'checks':CHECKS,
        'nonclaims':CFG['claims_excluded']}
(ROOT/'results.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
(ROOT/'grid.json').write_text(json.dumps(rows,indent=2)+'\n',encoding='utf-8')
with (ROOT/'grid.csv').open('w',newline='',encoding='utf-8') as stream:
    fields=['field','center','radius_over_H','pattern','energy','excitation_centroid','variance','power','geometric_center_error','centroid_error','variance_error']
    writer=csv.DictWriter(stream,fieldnames=fields);writer.writeheader()
    for row in rows:
        flat={k:row[k] for k in fields if k in row}
        flat.update(geometric_center_error=row['relative_errors']['geometric_center'],centroid_error=row['relative_errors']['excitation_centroid'],variance_error=row['relative_errors']['centroid_and_variance'])
        writer.writerow(flat)
print(json.dumps({'status':'passed','grid_cases':len(rows),'checks':len(CHECKS),
                  'matched_pair_powers':[(p['label'],p['left']['power_exact'],p['right']['power_exact']) for p in matched],
                  'inverse_centroid_after_1':trajectory('inverse_conduction','ends',1.0)['excitation_centroid'],
                  'scope':CFG['status']},indent=2))
