#!/usr/bin/env python3
"""Validate all serialized map records, axis conventions and keyframe schedules."""
import json, math, hashlib, itertools
from pathlib import Path
P=Path(__file__).resolve().parent
D=json.loads((P/'MAP.json').read_text())
A=json.loads((P/'STORY-AGREEMENT.json').read_text())
w=P.parent/'pair-input'/'WORKING-STORY.json'
errors=[]; checks={}; n=0

def ck(cond,msg):
 if not cond: errors.append(msg)

cells={c['id']:c for c in D['cell_vocabulary']}; ms=D['moments']
ck(len(cells)==len(D['cell_vocabulary'])==24,'cell IDs duplicate/count')
ck([m['id'] for m in ms]==['M%02d'%i for i in range(20)],'moment IDs not ordered M00–M19')
ck([m['lane_id'] for m in ms]==['C%02d'%i for i in range(10)]+['J%02d'%i for i in range(10)],'lane aliases')
ck([m['id'] for m in A['moments']]==[m['id'] for m in ms],'agreement IDs mismatch')
for am,mm in zip(A['moments'],ms):
 ck(am['title']==mm['title'] and am['story']==mm['story'],mm['id']+' agreement/story mismatch')
ck(A['status']=='agree_with_corrections','unexpected bottom reconciliation status')
sha=hashlib.sha256(w.read_bytes()).hexdigest(); ck(A['working_story_sha256']==sha,'working story hash mismatch')
ck(D['coordinate_convention']['theta_degrees']=={'global':0,'output':90,'local':180,'input':270},'axis mapping')
for deg,expected in [(0,(1,0)),(90,(0,1)),(180,(-1,0)),(270,(0,-1))]:
 t=math.radians(deg); ck(abs(math.cos(t)-expected[0])<1e-12 and abs(math.sin(t)-expected[1])<1e-12,'axis trigonometry '+str(deg))
seen_counts={i:0 for i in cells}; negative=[]; positive_wide=[]; transitions=0; births=0; exits=0
for index,m in enumerate(ms):
 lane='C' if index<10 else 'J'; ids=[s['cell_id'] for s in m['coordinates']]
 ck(len(ids)==len(set(ids)),m['id']+' duplicate coordinate')
 expected={ident for ident,c in cells.items() if m['id'] in c['present_moments']}
 ck(set(ids)==expected,m['id']+' presence mismatch')
 ck(m['previous_moment']==(None if index in (0,10) else 'M%02d'%(index-1)),m['id']+' predecessor wrong')
 ck(m['activation_L2'] is None,m['id']+' historical L2 not unknown')
 ck(set(m['conditional_shape'])=={'upper','middle','lower','sector_and_conditional_morphology','whole_gap_direction','status'},m['id']+' incomplete conditional morphology')
 ck(all(str(i) in D['sources_checked'] for i in m['evidence_source_ids']),m['id']+' missing evidence source binding')
 for s in m['coordinates']:
  n+=1; ident=s['cell_id']; c=cells[ident]; seen_counts[ident]+=1
  h,t,d,x,z=(s[k] for k in ('h','theta_deg','d','x','z'))
  ck(all(isinstance(v,(int,float)) and math.isfinite(v) for v in (h,t,d,x,z)),m['id']+' nonfinite '+ident)
  ck(0<=h<1 and d>=0 and 0<=t<360,m['id']+' domain '+ident)
  r=1-h+d; rx=r*math.cos(math.radians(t)); rz=r*math.sin(math.radians(t))
  ck(abs(x-rx)<1e-8 and abs(z-rz)<1e-8,m['id']+' cartesian '+ident)
  ck(math.hypot(x,z)>=1-h-1e-8,m['id']+' interior '+ident)
  ck(c['lane']==lane,m['id']+' cross-lane '+ident)
  ck(set(s['axis_rationale'])=={'h','theta','d'},m['id']+' missing rationale '+ident)
  keys={k:v for k,v in c['keyframe_overrides'].items() if k<=m['id']}
  if keys:
   latest=max(keys); expected_tuple=keys[latest]
  else:
   latest=c['birth']; expected_tuple=c['base_h_theta_d']
  ck(s['carried_from']==latest and [h,t,d]==expected_tuple,m['id']+' bad carry '+ident)
 for a,b in itertools.combinations(m['coordinates'],2):
  dot=a['x']*b['x']+(1-a['h'])*(1-b['h'])+a['z']*b['z']
  diff=abs((a['theta_deg']-b['theta_deg']+180)%360-180)
  item={'moment':m['id'],'cells':[a['cell_id'],b['cell_id']],'azimuth_difference_degrees':diff,'A_centered_dot':round(dot,9)}
  if dot<0: negative.append(item)
  if diff>=150 and dot>0: positive_wide.append(item)
for c in cells.values():
 present=c['present_moments']; ck(bool(present),c['id']+' no presence')
 ix=[int(x[1:]) for x in present]; ck(ix==list(range(ix[0],ix[-1]+1)),c['id']+' noncontiguous presence')
 ck(c['birth']==present[0] and c['last_present']==present[-1],c['id']+' birth/last mismatch')
 ck(all(k in present for k in c['keyframe_overrides']),c['id']+' keyframe outside interval')
 births+=1; exits+=c['after_last']=='absent'
for i in list(range(1,10))+list(range(11,20)):
 prev={s['cell_id']:s for s in ms[i-1]['coordinates']}; curr={s['cell_id']:s for s in ms[i]['coordinates']}
 transitions+=len(set(prev)&set(curr))
 for ident in set(prev)&set(curr):
  a,b=prev[ident],curr[ident]
  if b['carried_from']!=ms[i]['id']:
   ck(all(a[k]==b[k] for k in ('h','theta_deg','d','x','z')),ms[i]['id']+' changed without keyframe '+ident)
surface_opposite_dot=(.5*(-.5))+((1-.5)*(1-.5))
ck(abs(surface_opposite_dot)<1e-12,'opposite azimuth surface dot should be zero')
a19={s['cell_id']:(s['h'],s['theta_deg'],s['d'],s['x'],s['z']) for s in ms[18]['coordinates']}
b19={s['cell_id']:(s['h'],s['theta_deg'],s['d'],s['x'],s['z']) for s in ms[19]['coordinates']}
ck(a19==b19,'M18/M19 configuration not identical as report claims')
checks={'moment_count':len(ms),'cell_count':len(cells),'coordinate_count':n,'presence_records_per_cell':seen_counts,'checked_common_cell_transitions':transitions,'birth_intervals':births,'scheduled_exits_within_window':exits,'checked_pole_directions':4,'conditional_morphology_records':len(ms),'surface_180_degree_dot':surface_opposite_dot,'M18_M19_configuration_equal':a19==b19,'negative_dot_examples_count':len(negative),'large_angle_positive_dot_examples_count':len(positive_wide),'negative_dot_example':negative[0] if negative else None,'large_angle_positive_dot_example':positive_wide[0] if positive_wide else None,'working_story_sha256':sha,'errors':errors,'result':'PASS' if not errors else 'FAIL','limits':'Checks arithmetic and serialization, not empirical validity, placeability, source support or selection of drawing.'}
(P/'VALIDATION.json').write_text(json.dumps(checks,indent=2,ensure_ascii=False)+'\n')
print(json.dumps(checks,indent=2,ensure_ascii=False))
raise SystemExit(bool(errors))
