#!/usr/bin/env python3
"""Execute exactly PROOF.md Theorem 10, not the neighboring worker-08 model.

All values are synthetic mathematical inputs. Decimal evaluations supplement the
written proof; sampled geometry is not certification of an entire surface.
"""
from decimal import Decimal as D, getcontext
from itertools import combinations
from pathlib import Path
import csv
import json
import math

getcontext().prec=90
ROOT=Path(__file__).resolve().parent
checks=[]
def check(name,condition):
    assert condition,name
    checks.append({'name':name,'passed':True})
def sigmoid(x): return D(1)/(D(1)+(-x).exp())
def allocation(ret): return (sigmoid(ret-D(2)/5)+sigmoid(4*(ret-D(2)/5)))/2

B=('p','n','r')
C={frozenset(),frozenset({'p'}),frozenset({'n'}),frozenset({'r'}),frozenset({'p','r'}),frozenset({'n','r'})}
regions={b:{A for A in C if b in A} for b in B}
queries=[]
for n in range(len(B)+1):
    for fs in combinations(B,n):
        F=frozenset(fs)
        joint={A for A in C if F<=A}
        check('joint_compatibility_'+','.join(fs),(F in C)==bool(joint))
        queries.append({'package':list(fs),'nonrejected':F in C,'world_count':len(joint)})
check('incompatible_p_and_n',bool(regions['p']) and bool(regions['n']) and not regions['p']&regions['n'])

rates=[D('2'),D('1'),D('0.5'),D('0.25')]
thresholds=[2/r for r in rates]
check('exact_threshold_indices',thresholds==list(map(D,('1','2','4','8'))))
bayes_rows=[]
for i,r in enumerate(rates):
    row={'subject':i,'gain':str(r),'threshold_index':str(thresholds[i]),'target_token':('p','n','p','n')[i]}
    for z in (D(2),D(4)):
        odds=(r*z-2).exp()
        posterior=odds/(1+odds)
        lh=D(1)/2
        ln=(-r*z).exp()/2
        channel_odds=(-D(2)).exp()*(lh/ln)
        check(f'valid_channel_{i}_{z}',0<lh<=1 and 0<ln<=1)
        check(f'bayes_odds_{i}_{z}',abs(channel_odds-odds)<D('1e-75'))
        row['posterior_at_'+str(z)]=str(posterior)
        row['adopted_at_'+str(z)]=(r*z-2)>=0
    bayes_rows.append(row)
check('endorsement_not_reversed',all(not row['adopted_at_2'] or row['adopted_at_4'] for row in bayes_rows))
next_increment_initial=min(c-D(2) for c in thresholds if c>2)
next_increment_review=min(c-D(4) for c in thresholds if c>4)
check('selected_frontier_cost_multiplier',next_increment_review/next_increment_initial==2)

q0=D(1)
tau=D(3)
delta=D(3)/10
k0,k1=D(1),D(2)
a0=allocation(q0/k0)
log_rate0=delta-a0/k0
q1=q0*(tau*log_rate0).exp()
a1=allocation(q1/k1)
log_rate1=delta-a1/k1
q2=q1*(tau*log_rate1).exp()
a2=allocation(q2/k1)
check('phase_0_contracts',a0>D(1)/2>delta and log_rate0<0 and 0<q1<q0)
check('exact_bound_for_review',1+D(3)/5>D(5)/4 and q1<D(4)/5)
check('allocation_falls',a1<a0 and a1<D(1)/2)
check('phase_1_expands',log_rate1>D(1)/20 and q2>q1>0)
check('later_desired_allocation_recovers',a2>a1)
work_errors=[]
work=[]
for phase,start,end,a,k in [(0,q0,q1,a0,k0),(1,q1,q2,a1,k1)]:
    gross=a*tau
    displacement=k*(start/end).ln()
    reopening=k*delta*tau
    error=abs(gross-displacement-reopening)
    work_errors.append(error)
    check('gross_work_identity_'+str(phase),error<D('1e-75') and gross>0)
    work.append({'phase':phase,'productive_work':str(gross),'net_displacement_potential':str(displacement),'reopening_work':str(reopening),'identity_error':str(error)})

samples=[]
max_contact_error=0.0
geometry_ok=True
H=3/math.pi # radius=1, so reference volume pi*H/3 is one.
o=H/4
for i in range(301):
    t=D(i)/50
    if t<tau:
        q=q0*(t*log_rate0).exp(); a=a0; k=k0; rate=log_rate0
    else:
        q=q1*((t-tau)*log_rate1).exp(); a=a1; k=k1; rate=log_rate1
    tf,qf=float(t),float(q)
    lam=(1+qf)**(1/3)
    weights=[]
    for token,phase in [('p',0.0),('n',math.pi),('r',math.pi/2)]:
        theta=tf+phase
        x,y,z=lam*math.cos(theta),lam*math.sin(theta),o*(1-lam)
        # The inverse homothety lies on the reference base rim.
        x0,y0,z0=x/lam,y/lam,(z-o)/lam+o
        geometry_ok &= z<0 and abs(z0)<1e-14 and abs(x0*x0+y0*y0-1)<1e-14
        contact=(1+math.cos(theta))/2
        if token!='r': weights.append(contact)
        else: geometry_ok &= 0*contact==0
    max_contact_error=max(max_contact_error,abs(sum(weights)-1))
    check('sample_positive_'+str(i),q>0)
    samples.append((str(t),str(q),str(a),str(k),str(rate)))
check('outer_scaffold_marker_geometry',geometry_ok)
check('antipodal_contact_measure',max_contact_error<1e-14)

out={'theorem':'PROOF.md Theorem 10','interpretation':'synthetic conditional realization, not observations','allocation_sensitivities':['1','4'],'likelihood_gains':[str(x) for x in rates],'threshold_indices':[str(x) for x in thresholds],'belief_tokens':list(B),'compatibility_queries_passed':len(queries),'compatibility_queries':queries,'bayes_rows':bayes_rows,'new_conversion_baseline':'evidence index 2; thresholds 1 and 2 already satisfied','declared_bridge':'rho(u)=kappa/u; observational index is not the productive work budget','review_hold_law':'qdot=q(3/10-a_n/kappa_n); allocations held on [0,3) and [3,6]','one_way_kappa_switch':['1','2'],'endpoints':{'q0':str(q0),'a0':str(a0),'q1':str(q1),'a1':str(a1),'q2':str(q2),'a2':str(a2)},'rates':{'first':str(log_rate0),'second':str(log_rate1)},'work':work,'max_work_identity_error':str(max(work_errors)),'max_contact_sum_error':max_contact_error,'geometric_marker_checks_passed':bool(geometry_ok),'decimal_precision':getcontext().prec,'sample_count':len(samples),'check_count':len(checks),'checks':checks}
(ROOT/'integrated_witness.json').write_text(json.dumps(out,indent=2)+'\n')
with (ROOT/'integrated_trajectory.csv').open('w',newline='') as f:
    w=csv.writer(f);w.writerow(['time','gap_volume_q','allocation','kappa','log_gap_rate']);w.writerows(samples)

width,height,pad=960,390,55
coords=[]
for ts,qs,*_ in samples:
    x=pad+(width-2*pad)*float(ts)/6
    y=height-pad-(height-2*pad)*float(qs)/1.1
    coords.append(f'{x:.3f},{y:.3f}')
switch=width/2
svg=f'''<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}">
<rect width="100%" height="100%" fill="white"/>
<text x="{width/2}" y="25" text-anchor="middle" font-family="sans-serif" font-size="17">Theorem 10: exact formulas, synthetic gap trajectory</text>
<line x1="{pad}" y1="{height-pad}" x2="{width-pad}" y2="{height-pad}" stroke="#333"/>
<line x1="{pad}" y1="{pad}" x2="{pad}" y2="{height-pad}" stroke="#333"/>
<line x1="{switch}" y1="{pad}" x2="{switch}" y2="{height-pad}" stroke="#888" stroke-dasharray="5 5"/>
<polyline points="{' '.join(coords)}" fill="none" stroke="#2563a6" stroke-width="3"/>
<text x="250" y="70" font-family="sans-serif">Growth: shrinking gap</text>
<text x="585" y="70" font-family="sans-serif">Decay: expanding gap</text>
<text x="{switch+8}" y="100" font-family="sans-serif" font-size="12">Review; cost multiplier 1 to 2</text>
<text x="{width/2}" y="{height-12}" text-anchor="middle" font-family="sans-serif">time, 0 to 6</text>
<text x="18" y="195" transform="rotate(-90 18 195)" text-anchor="middle" font-family="sans-serif">positive residual volume q</text>
</svg>'''
(ROOT/'integrated_trajectory.svg').write_text(svg)
print(json.dumps({'status':'passed','theorem':out['theorem'],'check_count':len(checks),'endpoints':out['endpoints'],'max_work_identity_error':out['max_work_identity_error'],'max_contact_sum_error':max_contact_error},indent=2))
