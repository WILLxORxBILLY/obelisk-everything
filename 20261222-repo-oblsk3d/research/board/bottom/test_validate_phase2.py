#!/usr/bin/env python3
"""Exercise the map validator against deliberate defects in isolated fixtures."""
import json, pathlib, shutil, subprocess, tempfile
P=pathlib.Path(__file__).resolve().parent
base=json.loads((P/'MAP.json').read_text())
cases={
 'height_at_apex':lambda m: m['moments'][0]['coordinates'][0].update(h=1),
 'negative_departure':lambda m: m['moments'][0]['coordinates'][0].update(d=-0.1),
 'wrong_azimuth':lambda m: m['moments'][0]['coordinates'][0].update(theta_deg=360),
 'bad_cartesian':lambda m: m['moments'][0]['coordinates'][0].update(x=500),
 'missing_cell':lambda m: m['moments'][0]['coordinates'].pop(),
 'duplicate_cell':lambda m: m['moments'][0]['coordinates'].append(m['moments'][0]['coordinates'][0]),
 'wrong_story':lambda m: m['moments'][0].update(story='injected mismatch'),
 'unkeyed_transition':lambda m: m['moments'][1]['coordinates'][1].update(h=.5),
}
results=[]
with tempfile.TemporaryDirectory(prefix='validation-test-',dir=P) as td:
 root=pathlib.Path(td); p=root/'bottom'; p.mkdir(); (root/'pair-input').mkdir()
 shutil.copy(P.parent/'pair-input'/'WORKING-STORY.json',root/'pair-input'/'WORKING-STORY.json')
 for name in ['validate_phase2.py','STORY-AGREEMENT.json','PHASE1.json','STORY-SEED.json']: shutil.copy(P/name,p/name)
 for name, mutate in cases.items():
  m=json.loads(json.dumps(base)); mutate(m); (p/'MAP.json').write_text(json.dumps(m))
  run=subprocess.run(['python3',str(p/'validate_phase2.py')],capture_output=True,text=True)
  try: result=json.loads((p/'VALIDATION.json').read_text()); detected=run.returncode!=0 and result['status']=='fail' and len(result['errors'])>0
  except Exception: detected=False
  results.append({'case':name,'caught':detected,'exit_code':run.returncode})
 # A genuine surface point is valid: modify both the initial keyframe and the
 # sole M11 expanded record for C15, maintaining Cartesian consistency.
 import math
 m=json.loads(json.dumps(base)); c=next(c for c in m['cells'] if c['id']=='C15'); c['initial_h_theta_d'][2]=0
 point=next(q for q in m['moments'][-1]['coordinates'] if q['cell']=='C15'); point['d']=0; point['r']=1-point['h']; point['x']=round(point['r']*math.cos(math.radians(point['theta_deg'])),10); point['z']=round(point['r']*math.sin(math.radians(point['theta_deg'])),10)
 (p/'MAP.json').write_text(json.dumps(m)); run=subprocess.run(['python3',str(p/'validate_phase2.py')],capture_output=True,text=True)
 results.append({'case':'allowed_cone_surface','caught':run.returncode==0 and json.loads((p/'VALIDATION.json').read_text())['status']=='pass','exit_code':run.returncode})
print(json.dumps({'mutation_tests':results,'all_caught':all(r['caught'] for r in results)},indent=2))
if not all(r['caught'] for r in results): raise SystemExit(1)
