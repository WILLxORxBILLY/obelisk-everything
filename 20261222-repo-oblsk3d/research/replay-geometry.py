"""Replay worker geometry functions read-only, then give all seven maps a common CONDITIONAL tent diagnostic.
Not a selected drawing, empirical reconstruction, L3/V calculation or governing dynamics simulation.
"""
import ast,hashlib,json,math,time
from pathlib import Path
import numpy as np
ROOT=Path(__file__).parent
OUT=ROOT/'parent-replay';OUT.mkdir(exist_ok=True)
started=time.monotonic()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def extract(p,name):
 tree=ast.parse(p.read_text());f=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name==name)
 ns={'math':math,'np':np};exec(compile(ast.Module(body=[f],type_ignores=[]),str(p)+'::'+name,'exec'),ns);return ns[name]
def dump(name,x):(OUT/name).write_text(json.dumps(x,indent=2))
def sign(x,tol=1e-5):return 'up' if x>tol else 'down' if x< -tol else 'same_within_tolerance'
profile=extract(ROOT/'checker-receipts/fbi/build_top_map.py','profile')
calc=extract(ROOT/'checker-receipts/brands/pair-match.py','calc')
# Independent sector-column replay for church; no original output is modified.
m=json.loads((ROOT/'church/bottom/MAP.json').read_text());ret=json.loads((ROOT/'checker-receipts/church/BOTTOM-SECTOR-COMPARISON.json').read_text());church=[]
for row,old in zip(m['moments'],ret['moments']):
 g=0
 for lo,hi in [(0,1/3),(1/3,2/3),(2/3,1)]:
  for sec in range(4):
   ps=[p for p in row['placements'] if lo<=p['h']<hi and int(((p['theta_deg']+45)%360)//90)==sec]
   if not ps:continue
   radius=max(1-p['h']+p['d'] for p in ps);start=max(lo,1-radius)
   if start<hi:g+=math.pi/4*(radius**2*(hi-start)-((1-start)**3-(1-hi)**3)/3)
 church.append({'id':row['id'],'replayed_gap':g,'reported_gap':old['gap'],'absolute_difference':abs(g-old['gap'])})
dump('church-sector-replay.json',{'source_sha256':sha(ROOT/'church/bottom/MAP.json'),'max_absolute_difference':max(x['absolute_difference'] for x in church),'moments':church})
print('CHURCH_SECTOR_REPLAY',max(x['absolute_difference'] for x in church),flush=True)
# Brands' hard-max radial tent is NOT the cone-to-cell shadow. Replay it separately.
b=json.loads((ROOT/'brands/bottom/MAP.json').read_text());ret=json.loads((ROOT/'checker-receipts/brands/MATCHED-ENVELOPE.json').read_text());byid={x['id']:x for x in ret['moments']};brands=[];last=None;last_coarse=None
for m in b['moments']:
 coarse=calc(m['coordinates'],120,360);fine=calc(m['coordinates'],240,720)
 if m['id'] not in ['M00','M10']:
  delta=fine['whole']-last['whole'];old=byid[m['id']];brands.append({'id':m['id'],'delta':delta,'reported_delta':old['delta'],'absolute_difference':abs(delta-old['delta'])})
 last=fine;last_coarse=coarse
dump('brands-radial-replay.json',{'source_sha256':sha(ROOT/'brands/bottom/MAP.json'),'drawing':'hard-max radial polar tents, NOT the per-cell shadow rule','max_absolute_delta_difference':max(x['absolute_difference'] for x in brands),'moments':brands})
print('BRANDS_RADIAL_REPLAY',max(x['absolute_difference'] for x in brands),flush=True)
# Apply exactly one named candidate (separate cone-to-cell shadow union) to every normalized bottom map.
allrows=[];summary=[]
for case in ['church','waco','board','brands','blm','kibbutz','fbi']:
 p=ROOT/'normalized'/(case+'.json');packet=json.loads(p.read_text());rows=[]
 for i,m in enumerate(packet['moments']):
  known=[x for x in m['points'] if 'h' in x];unknown=[x for x in m['points'] if 'h' not in x]
  # No coordinate points at the fire are an unknown historical configuration, NEVER a zero-gap endpoint.
  if not known:
   row={'id':m['id'],'known_positions':0,'unplaced_rows':len(unknown),'fine':None,'coarse':None,'direction':'unreadable_unknown_configuration'};rows.append(row);continue
  fine=profile(known,72,216,60);coarse=profile(known,48,144,40)
  row={'id':m['id'],'known_positions':len(known),'unplaced_rows':len(unknown),'fine':fine,'coarse':coarse,'status':'partial_illustrative_footprint_not_full_state' if unknown else 'finite_illustrative_configuration_not_empirical'}
  prev=rows[-1] if rows else None
  if case=='brands' and m['id']=='M10':prev=None
  if prev is None:row['direction']='baseline'
  elif prev['fine'] is None:row['direction']='unreadable_prior_configuration'
  else:
   fd=fine['total']-prev['fine']['total'];cd=coarse['total']-prev['coarse']['total'];row.update(delta=fd,coarse_delta=cd,direction=sign(fd) if sign(fd)==sign(cd) else 'grid_sensitive',bands={k:sign(fine['bands'][k]-prev['fine']['bands'][k]) for k in fine['bands']},sectors={k:sign(fine['sectors'][k]-prev['fine']['sectors'][k]) if sign(fine['sectors'][k]-prev['fine']['sectors'][k])==sign(coarse['sectors'][k]-prev['coarse']['sectors'][k]) else 'grid_sensitive' for k in fine['sectors']})
  rows.append(row)
 output={'case':case,'normalized_input_sha256':sha(p),'bottom_map_sha256':packet['source_map_sha256'],'drawing':'union of separate conv(reference cone, each single cell) shadows; no bridge between distinct cells','method':'worker FBI profile function extracted by AST and executed read-only; polar midpoint heights/angles, discrete lambda search','fine_grid':[72,216,60],'coarse_grid':[48,144,40],'limits':['No rigorous error bound or formal convergence claim.','Conditional geometry of an illustrative finite map, not historical measurement, L3 or V.','Unknown cells omitted only for an explicitly partial footprint, not silently marked absent.','Births/exits and point trajectories are supplied scenario inputs, not a governing dynamics law.','Common drawing supplied for comparison in this package, NOT adopted as universal theory.'],'moments':rows}
 dump(case+'-common-shadow.json',output);summary.append({'case':case,'moments':len(rows),'directions':[{'id':x['id'],'direction':x['direction'],'partial':x.get('status','').startswith('partial')} for x in rows]})
 print('COMMON_SHADOW_COMPLETED',case,len(rows),flush=True)
 if case=='fbi':
  expected=json.loads((ROOT/'checker-receipts/fbi/MATCHED-SHADOW.json').read_text());diffs=[]
  assert expected['bottom_map_sha256']==packet['source_map_sha256']
  for a,b in zip(rows,expected['moments']):
   assert a['id']==b['id'];diffs.append(abs(a['fine']['total']-b['fine']['total']))
  dump('fbi-replay.json',{'input_hash_matches':True,'max_absolute_total_difference':max(diffs),'moments':len(diffs)})
  print('FBI_REPLAY',max(diffs),flush=True)
result={'elapsed_seconds':time.monotonic()-started,'cases':len(summary),'moments':sum(x['moments'] for x in summary),'church_sector_replay_max_diff':max(x['absolute_difference'] for x in church),'brands_radial_replay_max_diff':max(x['absolute_difference'] for x in brands),'summary':summary}
dump('SUMMARY.json',result)
print(json.dumps({'elapsed_seconds':result['elapsed_seconds'],'cases':result['cases'],'moments':result['moments'],'output':str(OUT)}),flush=True)
