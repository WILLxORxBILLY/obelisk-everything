from inventory import *
E=Path('/Volumes/Canonicle-Eval-Backup/exports')
R=E/'obelisk-record-20261007T2248Z'
def parse(x):
 p=R/'stage'/x['unit'];counts=collections.Counter();n=0
 try:
  b=p.read_bytes();sha=digest(b)
 except Exception as e:return [x['id'],x['store'],x['unit'],x['bytes'],-1,'',str(type(e))]
 if p.name.endswith('.jsonl'):
  for line in b.splitlines():
   n+=1
   try:
    j=json.loads(line)
    if not isinstance(j,dict):continue
    m=j.get('message',j.get('payload',{}))
    if not isinstance(m,dict):continue
    role=j.get('role') or m.get('role') or j.get('type')
    if role not in ('assistant','user'):continue
    t=body(m)
    if not t:continue
    counts[role]+=1
    if role=='user' and ('<user_query>' in t or 'read-only reader' in t or 'You are' in t[:100]):counts['possiblyDelegated']+=1
    if re.search('obelisk|otherness|qntm.oblsk|\\.obl\\b|factspace',t,re.I):
     counts['context']+=1
     counts.update(k for k,v in tags.items() if v.search(t))
   except:counts['exceptions']+=1
 else:
  n=b.count(b'\n')+1;t=b.decode('utf8','replace')
  if re.search('obelisk|otherness|qntm.oblsk|\\.obl\\b|factspace',t,re.I):
   counts['context']+=1;counts.update(k for k,v in tags.items() if v.search(t))
 return [x['id'],x['store'],x['unit'],x['bytes'],len(b),sha,counts['exceptions'],n,counts['user'],counts['assistant'],counts['possiblyDelegated'],counts['context'],*(counts[k] for k in tags)]
if __name__=='__main__':
 with open(D/'rulings.tsv','w') as o:
  t=csv.writer(o,delimiter='\t')
  t.writerow(['line','id','date','subject','kind','line_sha256','answer_sha256'])
  for i,l in enumerate(open(R/'RULINGS.jsonl','rb'),1):
   z=json.loads(l)
   t.writerow([i,z['ruling_id'],z.get('time'),z['topic'],z.get('kind'),digest(l),digest(z.get('answer_verbatim','').encode())])
 paths=[json.loads(l) for p in sorted((R/'index').glob('agents-*.jsonl')) for l in open(p)]
 with concurrent.futures.ProcessPoolExecutor(3) as pool,open(D/'october.tsv','w') as f:
  w=csv.writer(f,delimiter='\t');w.writerow(['key','store','stageUnit','rawSourceBytes','stageBytes','stageDigest','errors','records','user','assistant','possiblyDelegated','project_context']+list(tags))
  for i,r in enumerate(pool.map(parse,paths,chunksize=10)):
   w.writerow(r)
   if i%100==0:f.flush()
 print(len(paths))
