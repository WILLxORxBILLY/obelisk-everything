from pathlib import Path
import json,hashlib,collections,subprocess,csv
m=json.load(open('manifest.json'));n=0;ids=[];stat={}
for k,s in m['sessions'].items():
 ts=json.load(open('source/'+k+'.json'));rows=[r for t in ts for r in t]
 close=Path('source/'+k+'-close.json');end=json.loads(close.read_text()) if close.exists() else []
 actual=[];orig=[];receipts=[];j=0
 for file,length,sha in s['sources']:
  h=hashlib.sha256();last=-1;prefix=hashlib.sha256()
  for i,line in enumerate(open(file,'rb'),1):
   if i>length and (not end or j>=len(end)):break
   h.update(line)
   r=json.loads(line);p=r['payload']
   assert last<0 or r['ordinal']==last+1
   last=r['ordinal']
   if i<=length:prefix.update(line);n+=1
   if p.get('type')!='item_completed' or p['item']['type'] not in ['UserMessage','AgentMessage']:continue
   z=p['item'];rr=dict(o=last,time=r['timestamp'],turn=p['turn_id'],role='U' if z['type']=='UserMessage' else ('C' if z.get('phase')=='commentary' else 'A'),text='\n'.join(c.get('text','[attachment '+c['type']+']') for c in z['content']))
   if i<=length:actual.append(rr)
   elif rr['turn']==rows[-1]['turn']:
    assert rr==end[j];j+=1
  assert prefix.hexdigest()==sha
  receipts.append([last,h.hexdigest()])
 assert actual==rows and j==len(end)
 assert set(s['statuses'])==set(r['turn'] for r in rows)
 stat[k]=dict(entries=len(ts),runs=len(s['statuses']),visible=collections.Counter(r['role'] for r in rows),extra=collections.Counter(r['role'] for r in end),prefixes=receipts)
 ids.extend(k+str(i+1).zfill(3) for i in range(len(ts)))
assert n==95312
assert [r['id'] for r in csv.DictReader(open('Ledger.tsv'),delimiter='\t')]==ids
for f in sorted(Path('receipts').glob('*.json')):
 o=json.loads(f.read_text())
 assert json.loads(subprocess.check_output(['../obelisk-core/obelisk','run'],input=json.dumps(o['request']).encode()))==o['result']
 print(f.name,o['result']['sha256'])
Path('verification.json').write_text(json.dumps(stat,indent=1));print(n,len(ids),sum(q['runs'] for q in stat.values()))
