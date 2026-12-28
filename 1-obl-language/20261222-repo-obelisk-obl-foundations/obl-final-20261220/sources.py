"""Fingerprint edition inputs and address primary author statements. No dialogue bodies exported."""
import json,hashlib,csv,collections,subprocess,os,re,sys,sqlite3
from pathlib import Path
D=Path(__file__).resolve().parent
G=D.parent/'Grand150';R=D.parent/'obl-reconciliation-20261220';A=D.parent/'obl-a1-a2-derivation'
def get(p):return json.loads(Path(p).read_bytes())
def sha(b):return hashlib.sha256(b).hexdigest()
def save(p,x):Path(D/p).write_text(json.dumps(x,ensure_ascii=False,indent=1)+'\n')
def verify():
 for d in [R,D.parent/'obl-settlement-20261220',D.parent/'obl-blueprint-20261220']:
  ok=[];fail=[]
  for l in (d/'SHA256SUMS').read_text().splitlines():
   h,k=l.split(maxsplit=1);p=d/k
   if p.is_file() and sha(p.read_bytes())==h:ok.append(k)
   else:fail.append(k)
  yield d.name,len(ok),fail
def bodies(p):
 if p.suffix=='.zst':
  z=subprocess.Popen(['zstd','-qdc',p],stdout=subprocess.PIPE)
  with z.stdout as f:yield from f
  assert z.wait()==0
 else:
  with open(p,'rb')as f:yield from f
if __name__=='__main__':
 reg=get(G/'close.json');summary={'cut':reg['cut'],'manifests':list(verify())}
 print(summary['manifests'].__str__()[:350],flush=True)
 snips=[];out=[];messages=[]
 for x in reg['rows']:
  i=x['i'];f=G/'src'/str(i);end=G/f'close-{i}'
  body=f.read_bytes()+(end.read_bytes() if end.exists()else b'')
  assert sha(body)==x['hash']
  for j,(p,n,h) in enumerate(x['segments']):
   t=hashlib.sha256();hit=0
   for line,b in enumerate(bodies(Path(p)),1):
    if line>n:continue
    t.update(b)
    if i==3 and b'"item_completed"' in b[:400]:
     ev=json.loads(b);q=ev['payload']['item']
     if q['type'] in ('UserMessage','AgentMessage'):
      messages.append(dict(role=q['type'],phase=q.get('phase'),line=line,sha=sha(b),date=ev['timestamp']))
    if line==n:assert t.hexdigest()==h;hit=1
   assert hit;out.append([i,x['id'],j,p,n,h,x['hash']])
 with open(D/'ranges.tsv','w') as f:
  w=csv.writer(f,delimiter='\t');w.writerow(['slot','thread','segment','path','length','prefix','reading_hash']);w.writerows(out)
 rows=reg['rows']
 summary.update(histories=len(rows),ranges=len(out),lines=sum(x[4]for x in out),**{k:sum(x[k] for x in rows)for k in ['local','inherited','masked']})
 handles=collections.Counter()
 for f in (G/'notes').glob('*.md'):
  k=f.stem
  if k in ['18','21','22','67','133','136']:continue
  t=f.read_text().lower()
  flags=[topic for topic,rgx in {'foundation':r'otherness|primitive|axiom|recursion','dynamics':r'select|admission|action|execut|order|contact','observer':r'memory|continu|receipt|recover|future|preserv','authority':r'counter|withdraw|assum|proof|obligation|control','mapping':r'compiler|interpretation|language|\.obl|translation','physics':r'phase|coherent|field|geometry|quantum'}.items() if re.search(rgx,t)]
  handles.update(flags);snips.append([k,sha(f.read_bytes()),flags])
 save('note-index.json',sorted(snips))
 summary.update(topic_counts=handles,notes=len(snips),hermes=len(get(G/'hermes.json')),letta=len(get(G/'letta.json')))
 print({k:v for k,v in summary.items()if k!='manifests'},flush=True)
 user=[m for m in messages if m['role']=='UserMessage'];print([m['line']for m in user])
 if len(user)<6:
  p=Path(reg['rows'][2]['segments'][0][0])
  for j,b in enumerate(p.open('rb'),1):
   if j==4520:
    assert json.loads(b)['payload']['item']['type']=='UserMessage'
    messages.append(dict(role='UserMessage',phase=None,line=j,sha=sha(b),date=json.loads(b)['timestamp']))
 save('thread.json',messages);save('coverage.json',summary)

