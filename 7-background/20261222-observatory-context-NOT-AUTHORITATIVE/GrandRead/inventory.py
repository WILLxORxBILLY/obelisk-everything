from pathlib import Path as P
import json,re,hashlib,subprocess,datetime,collections,sys,sqlite3
sha=lambda s:hashlib.sha256(s if type(s)==bytes else s.encode()).hexdigest()
old=json.load(open('../GrandFinal/end.json'))
A=old['rows']
red={18,21,22,67,133,136}
sensitive=re.compile(r'(?<![\w-])sk-[\w-]{20,}|BEGIN (?:\w+ )?PRIVATE KEY|gh[pousr]_[a-zA-Z0-9]{26,}|(?<!\w)AIza[\w-]{30,}')
special=re.compile(r'cryptanaly|cryptograph|ECDLP|ECDH|ML-KEM|\bRSA\b|factoring integers|\bP\s*(?:versus|[=!≠]|vs\.?)\s*NP\b',re.I)
def protect(s):
 return sensitive.sub('[private]',s)
def pull():
 raw={};F={}
 for m in A:
  i=m['i'];out=[];segments=[];F[i]=[]
  for ix,(name,last,expected)in enumerate(m['segments'],1):
   p=P(name)
   z=subprocess.Popen(['zstd','-dc',p],stdout=subprocess.PIPE)if p.suffix=='.zst' else None
   h=hashlib.sha256();n=0
   with (z.stdout if z else open(p,'rb'))as f:
    for j,line in enumerate(f,1):
     if j>last:continue
     n=j;h.update(line)
     if j==1 and b'"msgs"' in line[:1200]:
      for b in json.loads(line)['msgs']:
       if b['role'] in ('user','assistant'):
        out.append([0,b['ts'],f"{i}.{ix}.{b['line']}",'U' if b['role']=='user' else 'A',' '.join(x.get('text','')for x in b['parts'])])
      continue
     if b'"item_completed"' not in line[:400]:continue
     ev=json.loads(line);a=ev['payload']['item']
     if a['type'] not in ('UserMessage','AgentMessage'):continue
     out.append([ev.get('ordinal',0),ev['timestamp'],f'{i}.{ix}.{j}','U' if a['type']=='UserMessage' else 'C' if a.get('phase')=='commentary' else 'A','\n'.join(x.get('text','[attachment]')for x in a['content'])])
   if z:z.wait()
   assert h.hexdigest()==expected and last==n,(i,ix,n,last)
  assert len(out)==m['local']
  raw[i]=out
 def prefix(i):
  m=A[i-1];p=m['parent']
  return prefix(p)+[a for a in raw[p]if a[0]<m['stop']]if p else []
 for m in A:
  i=m['i'];q=prefix(i)+raw[i]
  assert len(q)==m['local']+m['inherited']
  yield i,q
def hermes():
 db=sqlite3.connect(f'file:{P.home()}/.hermes/state.db?mode=ro',uri=True)
 for m in json.load(open('../GrandFinal/hermes.json')):
  k=m['n'];q=[]
  for j,role,s,t,summary,active,kind in db.execute("select id,role,content,timestamp,_compressed_summary,active,display_kind from messages where session_id=? and role in ('user','assistant') order by id",(m['id'],)):
   if not s or not s.strip():continue
   assert [j,sha(s)]==[m['events'][len(q)][x]for x in (0,-1)]
   q.append([j,t,f'{k}.{j}',role,s])
  assert len(q)==len(m['events'])
  yield k,q
if __name__=='__main__':
 import itertools
 counts=collections.Counter()
 for i,q in itertools.chain(pull(),hermes()):
  for n,(o,t,l,r,s) in enumerate(q,1):
   if i in red and l.split('.')[0]==str(i):
    if r=='U':print(i,n,r,len(s),','.join(set(w.lower()for w in re.findall(r'\b(?:language|Obelisk|plan|quantum|memory|origins|axiom|geometry|governor|clock|ontology|Hermes|files|summary|render|video|visual|history|foundations|otherness|extract|zip|shared|product|observatory|implementation|truth|record|agent|setpoint|math|physics)\b',s,re.I))))
    continue
   if sensitive.search(s)or special.search(s):
    print(i,n,r,len(s),'sensitive' if sensitive.search(s)else sorted(set(special.findall(s)))[:4])
