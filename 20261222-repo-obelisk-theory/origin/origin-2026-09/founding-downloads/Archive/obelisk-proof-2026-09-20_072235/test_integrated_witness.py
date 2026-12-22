#!/usr/bin/env python3
"""Acceptance test for the exact instance stated in PROOF.md Theorem 10."""
from pathlib import Path
import json
import math

root=Path(__file__).resolve().parent
path=root/'integrated_witness.json'
assert path.exists(), 'Theorem 10 has no matching executable output yet'
d=json.loads(path.read_text())
assert d['theorem']=='PROOF.md Theorem 10'
assert d['allocation_sensitivities']==['1','4']
assert d['likelihood_gains']==['2','1','0.5','0.25']
assert d['threshold_indices']==['1','2','4','8']
assert d['belief_tokens']==['p','n','r']
assert d['new_conversion_baseline']=='evidence index 2; thresholds 1 and 2 already satisfied'
assert d['interpretation']=='synthetic conditional realization, not observations'

def sig(x): return 1/(1+math.exp(-x))
def F(R): return (sig(R-0.4)+sig(4*(R-0.4)))/2

a0=F(1)
q1=math.exp(3*(0.3-a0))
a1=F(q1/2)
q2=q1*math.exp(3*(0.3-a1/2))
for key,value in [('a0',a0),('q1',q1),('a1',a1),('q2',q2)]:
    assert abs(float(d['endpoints'][key])-value)<2e-14,(key,d['endpoints'][key],value)
assert 0<q1<1 and q2>q1 and a1<a0
assert a0>0.5 and a1<0.5
assert float(d['rates']['first'])<0<float(d['rates']['second'])
assert float(d['max_contact_sum_error'])<1e-14
assert float(d['max_work_identity_error'])<1e-50
assert d['geometric_marker_checks_passed']
assert d['compatibility_queries_passed']==8
assert d['declared_bridge']=='rho(u)=kappa/u; observational index is not the productive work budget'
assert all(c['passed'] for c in d['checks'])
print('PASS: integrated Theorem 10 parameters, endpoints, contact geometry, compatibility, and work accounting match its executed artifact')
