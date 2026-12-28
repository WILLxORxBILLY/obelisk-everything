from review import *
import subprocess,hashlib,collections
a=json.load(open('manifest.json'));lookup={x['id']:x for x in a['records']}
def stream(p):
 if p.endswith('.zst'):return subprocess.Popen(['zstd','-dc',p],stdout=subprocess.PIPE).stdout
 return open(p,'rb')
for x in lookup.values():
 with stream(x['segments'][0][0]) as f:b=json.loads(f.readline())['payload']
 parent=b.get('forked_from_id')
 if not parent:continue
 stop=b.get('forked_from_ordinal_exclusive')
 x['parent']=parent;x['stop']=stop
 if parent not in lookup:print('missing',parent);continue
 last=0;seen=0
 for j,(p,n,h) in enumerate(lookup[parent]['segments']):
  sha=hashlib.sha256()
  with stream(p) as f:
   for i,l in enumerate(f,1):
    if i>n:break
    sha.update(l)
    if b'"item_completed"' not in l[:350]:continue
    z=json.loads(l);q=z['payload']['item']
    if q.get('type') in ['UserMessage','AgentMessage']:
     seen+=1
     if z['ordinal']<stop:last=seen
  assert sha.hexdigest()==h
 assert seen==sum(lookup[parent]['counts'].values())
 x['inherited']=last
 print(x['name'],last,rows(parent)[last-1][:4] if last else '')
json.dump(a,open('lineage.json','w'),indent=1)
