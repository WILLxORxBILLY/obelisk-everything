import json, math, pathlib, hashlib, re, itertools
R=pathlib.Path('/Users/founder/.hermes/artifacts/obelisk-system-cycles-20261031/checker-input')
O=pathlib.Path(__file__).parent
cases=['church','waco','board','brands','blm','kibbutz','fbi']
results={}; candidates={}; hashes={}
def walk(x,path='$'):
 if isinstance(x,dict):
  yield path,x
  for k,v in x.items(): yield from walk(v,path+'.'+k)
 elif isinstance(x,list):
  for i,v in enumerate(x): yield from walk(v,f'{path}[{i}]')
def numeric(v): return isinstance(v,(int,float)) and not isinstance(v,bool) and math.isfinite(v)
for case in cases:
 results[case]={}
 for side in ['bottom','top']:
  for filename in ['MAP.json','MATCHED-MAP.json']:
   p=R/case/side/filename
   if not p.exists():continue
   x=json.loads(p.read_text()); checks=[]; errors=[]; skipped=[]; paths=[]
   for path,obj in walk(x):
    theta=next((obj[k] for k in ['theta_degrees','theta_deg','theta'] if k in obj and numeric(obj[k])),None)
    h=obj.get('h'); d=obj.get('d')
    if numeric(h) and numeric(d) and theta is not None:
     n=len(checks); r=1-h+d; errs=[]
     if not 0<=h<1: errs.append('h outside [0,1)')
     if d<0: errs.append('negative d')
     if not 0<=theta<360: errs.append('theta outside [0,360)')
     if numeric(obj.get('r')) and abs(obj['r']-r)>2e-6:errs.append('r mismatch')
     if numeric(obj.get('x')) and abs(obj['x']-r*math.cos(math.radians(theta)))>2e-6:errs.append('x mismatch')
     if numeric(obj.get('z')) and abs(obj['z']-r*math.sin(math.radians(theta)))>2e-6:errs.append('z mismatch')
     checks.append(path)
     if errs:errors.append({'path':path,'errors':errs})
    elif 'h_theta_d' in obj and isinstance(obj['h_theta_d'],list) and len(obj['h_theta_d'])==3:
     h,t,d=obj['h_theta_d']; checks.append(path+'.h_theta_d')
     if not all(map(numeric,[h,t,d])) or not (0<=h<1 and 0<=t<360 and d>=0):errors.append({'path':path,'errors':['invalid h_theta_d']})
   moments=x.get('moments',x.get('moment_assessments',[])); ids=[m.get('id') for m in moments if isinstance(m,dict) and m.get('id')]
   results[case][side+'/'+filename]={'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'parsed_coordinate_objects':len(checks),'errors':errors,'moments_with_id':len(ids),'duplicate_moment_ids':sorted({i for i in ids if ids.count(i)>1})}
  p=R/case/side/'MATCHED-REPORT.md'; t=p.read_text(); bottom=R/case/'bottom'/'MAP.json'; bh=hashlib.sha256(bottom.read_bytes()).hexdigest(); hs=re.findall(r'\b[0-9a-f]{64}\b',t)
  hashes[case+'/'+side]={'bottom_map_sha256':bh,'bottom_hash_appears':bh in hs,'all_hashes_in_supplement':hs}
# formal opposition in explicitly displayed bottom moment coordinates, sample extremes and anchor pairs
for case in cases:
 p=R/case/'bottom'/('MATCHED-MAP.json' if case=='board' else 'MAP.json'); x=json.loads(p.read_text()); out=[]
 cells=x.get('cells',x.get('cell_vocabulary',[])); labels={str(c.get('id')):c.get('meaning',c.get('identity',c.get('label',''))) for c in cells if isinstance(c,dict)}
 for m in x.get('moments',[]):
  entries=m.get('coordinates',m.get('cells',m.get('present_cells',m.get('placements',m.get('points',[])))))
  if isinstance(entries,dict): entries=[dict(v,cell_id=k) for k,v in entries.items() if isinstance(v,dict)]
  if not isinstance(entries,list):continue
  good=[]
  for z in entries:
   if not isinstance(z,dict):continue
   h=z.get('h'); d=z.get('d'); t=next((z[k] for k in ('theta_degrees','theta_deg','theta') if k in z and numeric(z[k])),None); ident=z.get('cell_id',z.get('cell',z.get('id')))
   if numeric(h) and numeric(d) and t is not None and ident:
    r=1-h+d; a=math.radians(t); good.append((ident,(h,t,d),(r*math.cos(a),1-h,r*math.sin(a))))
  pairs=[]
  for a,b in itertools.combinations(good,2):
   dot=sum(v*w for v,w in zip(a[2],b[2]));
   if dot<0:pairs.append((dot,a,b))
  pairs.sort(key=lambda y:y[0])
  for dot,a,b in pairs[:2]:out.append({'moment':m.get('id'),'cell_a':a[0],'label_a':labels.get(str(a[0])), 'coordinate_a':a[1], 'cell_b':b[0],'label_b':labels.get(str(b[0])),'coordinate_b':b[1],'dot':round(dot,9)})
 candidates[case]=out
out={'method':'recursive scan of all JSON objects with h,d and theta_degrees/theta_deg/theta, plus h_theta_d arrays; Cartesian tol 2e-6; includes keyframes and repeated coordinates, excludes tuple schemas and nonnumeric fields. Opposition scan displayed bottom moment coordinate objects only; two most negative pairs per moment. Negative dot is formal geometric opposition, not in itself historical social hostility.', 'maps':results,'supplement_hashes':hashes,'negative_pair_samples':candidates}
(O/'EXECUTED-CHECKS.json').write_text(json.dumps(out,indent=2)+'\n')
for c in cases:
 print('\n',c, json.dumps(results[c]));print('samples',json.dumps(candidates[c][:4]))
 print('hash',json.dumps(hashes[c+'/top']))
