#!/usr/bin/env python3
"""Regression: a package marginal cannot identify the reviewed frontier."""
from pathlib import Path
import json,subprocess,sys
from fractions import Fraction as F
r=Path(__file__).resolve().parent
w=r/'workstreams/22-unified-realization'
subprocess.run([sys.executable,str(w/'check_unified.py')],check=True,stdout=subprocess.DEVNULL)
v=json.loads((w/'CHECK_OUTPUT.json').read_text())
assert 'typed_controller' in v, 'Controller must retain typed review state and exposure, not only the package marginal'
x=v['typed_controller']; reviews={F(t['exposure']):t for t in x['reviews']}
assert set(reviews)=={F(2),F(3),F(4)}
assert reviews[F(2)]['package_marginal']==reviews[F(3)]['package_marginal']
assert F(reviews[F(2)]['frontier_increment'])==2
assert F(reviews[F(3)]['frontier_increment'])==1
assert F(reviews[F(4)]['frontier_increment'])==4
for e,record in reviews.items():
 assert len(record['types'])==4
 assert sum(F(t['weight']) for t in record['types'])==1
 remaining=[F(t['cost'])-e for t in record['types'] if t['target'] not in t['package']]
 assert min(remaining)==F(record['frontier_increment'])
 assert all((F(t['cost'])<=e)==(t['target'] in t['package']) for t in record['types'])
assert v['parameters']['kappa']==[1.0,2.0]
print(json.dumps({'status':'passed','same_marginal_different_frontier':'proved by exact witness','controller_inputs':'typed state plus exposure'}))
