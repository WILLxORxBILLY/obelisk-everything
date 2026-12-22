import json,hashlib,csv,collections,pathlib
P=pathlib.Path
f=next((P.home()/'.codex/sessions/2026/12/20').glob('*01a294a0-bbcb-*.jsonl'))
def sha(b):return hashlib.sha256(b).hexdigest()
msgs=[];counts=collections.Counter();order=0
for i,b in enumerate(f.open('rb'),1):
 j=json.loads(b);p=j['payload']
 if j['type']=='response_item' and p.get('type')=='message' and p.get('role') in ('user','assistant'):
  s=' '.join(z.get('text','') for z in p['content'])
  role='context' if i==11 else 'request' if p['role']=='user' else p.get('phase','other')
  order+=role=='request';counts[role]+=1
  msgs.append(dict(turn=order,role=role,line=i,time=j['timestamp'],digest=sha(s.encode()),body=s))
if __name__=='__main__':
 print(i,counts)
 with open('thread.tsv','w') as out:
  w=csv.writer(out,delimiter='\t');w.writerow(['turn','role','line','utc','sha256'])
  for m in msgs:w.writerow(list(m.values())[:-1])
 P('thread.json').write_text(json.dumps(dict(path=str(f),sha256=sha(f.read_bytes()),records=i,counts=counts)))
