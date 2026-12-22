"""Labelled model-native follow-up, separate from the predeclared transport batch.

Expected: averaging two admissible expression points preserves their mean
bilinear pairing with a query point, but not the statement 'no member opposes'.
This tests existing geometry only. It does NOT map physical kernel parts to
expressions, select activation weights, or adopt an activation-to-shape law.
"""
import hashlib
import importlib.util
import json
import math
from fractions import Fraction as F
from pathlib import Path
ROOT=Path(__file__).parent
source=Path('package/src/obelisk/geometry.py')
before=hashlib.sha256(source.read_bytes()).hexdigest()
# Load the inspected, dependency-free geometry source without requiring an
# installed distribution's metadata. This is not a package-installation test.
spec=importlib.util.spec_from_file_location('kernel_probe_geometry',source)
assert spec is not None and spec.loader is not None
geometry=importlib.util.module_from_spec(spec)
spec.loader.exec_module(geometry)
Place=geometry.Place
pairing_b=geometry.pairing_b
opposes=geometry.opposes
reference_cone_contains=geometry.reference_cone_contains
is_expression_position=geometry.is_expression_position
q=(F(-1,4),F(0),F(1,2))
p1=(F(1,2),F(0),F(1,2))
p2=(F(13,10),F(0),F(1,2))
pbar=tuple((x+y)/2 for x,y in zip(p1,p2))
def exact_pair(a,b): return a[0]*b[0]+a[1]*b[1]+(1-a[2])*(1-b[2])
exact=[exact_pair(q,p) for p in [p1,p2,pbar]]
query=Place(*map(float,q)); places=[Place(*map(float,p)) for p in [p1,p2,pbar]]
assert reference_cone_contains(query)
assert all(is_expression_position(p) for p in places)
actual=[pairing_b(query,p) for p in places]
assert all(math.isclose(x,float(y),abs_tol=1e-12) for x,y in zip(actual,exact))
assert exact[2]==(exact[0]+exact[1])/2
assert exact==[F(1,8),F(-3,40),F(1,40)]
assert [opposes(query,p) for p in places]==[False,True,False]
assert before==hashlib.sha256(source.read_bytes()).hexdigest()
result={
 'status':'passed','scope':'Model-native representation counterexample, not a selected physical bridge',
 'query':[str(v) for v in q], 'expression_points':[[str(v) for v in p] for p in [p1,p2]],
 'mean_point':[str(v) for v in pbar], 'pairings_exact':list(map(str,exact)),
 'existing_API_opposition':[opposes(query,p) for p in places],
 'mean_pairing_preserved':True, 'all_members_nonopposing_preserved':False,
 'source':str(source),'source_sha256_unchanged':before,
 'conclusion':'A centroid can preserve a mean linear response while losing a constraint-sensitive distinction. Under the existing point-opposition operation, replacing the pair by its mean removes one opposition.',
 'limits':'No claim that a physical kernel must be represented by all of its internal points, that its mean is forbidden, or that activation influences or is independent of shape. The result constrains a lossless-compression claim for this particular geometric predicate.'
}
(ROOT/'native-geometry-results.json').write_text(json.dumps(result,indent=2)+'\n',encoding='utf-8')
print(json.dumps(result,indent=2))
