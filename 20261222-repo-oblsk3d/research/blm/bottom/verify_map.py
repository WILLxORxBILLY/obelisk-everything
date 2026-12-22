#!/usr/bin/env python3
"""Independent read-back checks of MAP.json; mutation probes never touch map."""
import copy, json, math, hashlib
from pathlib import Path
D=Path(__file__).resolve().parent
M=json.loads((D/'MAP.json').read_text()); A=json.loads((D/'STORY-AGREEMENT.json').read_text())
W=D.parent/'pair-input'/'WORKING-STORY.json'; digest=hashlib.sha256(W.read_bytes()).hexdigest()
ids=[f'M{i:02}' for i in range(10)]; cells={c['id']:c for c in M['cells']}

def check(mp):
 errors=[]; total=0; interp=0
 if len(mp['cells'])!=len({c['id'] for c in mp['cells']}): errors.append('cell id duplicate')
 if [m['id'] for m in mp['moments']]!=ids: errors.append('moment id mismatch')
 for i,m in enumerate(mp['moments']):
  present={p['cell_id']:p for p in m['coordinates']}
  if len(present)!=len(m['coordinates']): errors.append(f"{m['id']} duplicate coordinates")
  for c in mp['cells']:
   cid=c['id']; a=ids.index(c['birth']); b=ids.index(c['last_present']); should=a<=i<=b
   if (cid in present)!=should: errors.append(f'{m["id"]}/{cid}: presence')
   if not should or cid not in present: continue
   p=present[cid]; total+=1; h=p['h']; d=p['d']; t=p['theta_degrees']; x=p['x']; z=p['z']
   if not(0<=h<1 and 0<=t<360 and d>=0): errors.append(f'{m["id"]}/{cid}: domain')
   if abs(math.hypot(x,z)-(1-h+d))>2e-9: errors.append(f'{m["id"]}/{cid}: cone or radius')
   angle=math.radians(t); r=1-h+d
   if abs(x-r*math.cos(angle))>2e-9 or abs(z-r*math.sin(angle))>2e-9: errors.append(f'{m["id"]}/{cid}: axes')
   kk=c['keyframes']; left=max((k for k in kk if ids.index(k['moment_id'])<=i), key=lambda k: ids.index(k['moment_id'])); right=min((k for k in kk if ids.index(k['moment_id'])>=i), key=lambda k: ids.index(k['moment_id']))
   li=ids.index(left['moment_id']); ri=ids.index(right['moment_id']); f=0 if li==ri else (i-li)/(ri-li)
   def expect(field): return left[field]+f*(right[field]-left[field])
   expected_angle=(left['theta_degrees']+f*((right['theta_degrees']-left['theta_degrees']+180)%360-180))%360
   if abs(h-expect('h'))>1e-8 or abs(d-expect('d'))>1e-8 or abs((t-expected_angle+180)%360-180)>1e-8: errors.append(f'{m["id"]}/{cid}: interpolation')
   interp+=1
  if set(present)-set(cells): errors.append(f'{m["id"]}: unknown cell')
 return errors,total,interp

errors,count,ninterp=check(M)
if A['working_story_sha256']!=digest: errors.append('agreement hash mismatch')
if [m['id'] for m in A['moments']]!=ids: errors.append('agreement ids')
if any(m['story']!=a['story'] for m,a in zip(M['moments'],A['moments'])): errors.append('map/agreement story mismatch')
probes={}
for name, mutate in [('h_outside',lambda x:x['moments'][0]['coordinates'][0].update(h=1.0)),('negative_d',lambda x:x['moments'][0]['coordinates'][0].update(d=-0.1)),('wrong_cartesian',lambda x:x['moments'][0]['coordinates'][0].update(x=99)),('missing_cell',lambda x:x['moments'][0]['coordinates'].pop()),('wrong_interpolation',lambda x:x['moments'][1]['coordinates'][0].update(theta_degrees=30))]:
 bad=copy.deepcopy(M); mutate(bad); e,_,_=check(bad); probes[name]=bool(e)
 if not e: errors.append('mutation probe did not fail: '+name)
out={'status':'pass' if not errors else 'fail','working_story_sha256':digest,'coordinates_read_back':count,'coordinate_interpolations_or_anchors_checked':ninterp,'mutation_probes_detected':probes,'errors':errors}
(D/'VALIDATION-INDEPENDENT.json').write_text(json.dumps(out,indent=2)+'\n'); print(json.dumps(out,indent=2)); raise SystemExit(bool(errors))
