from pathlib import Path
import json,re,hashlib,subprocess,datetime,collections,sys
A=json.load(open('../ActiveObservatory/scope.json'))['rows']
K={r['id']:i for i,r in enumerate(A,1)}
F=collections.defaultdict(list)
for d in ('sessions','archived_sessions'):
 for p in (Path.home()/'.codex'/d).rglob('rollout-*.jsonl*'):
  if p.name[28:64] in K and p.name.endswith(('.jsonl','.jsonl.zst')):F[K[p.name[28:64]]].append(p)
cut=datetime.datetime.now(datetime.timezone.utc).isoformat(timespec='milliseconds').replace('+00:00','Z')
tag=sys.argv[1];M=[];R={}
red={18,21,22,67,133,136}
for i,r in enumerate(A,1):
 out=[];segments=[]
 def add(t,o,role,s):
  if i in red or re.search(r'cryptanaly|cryptograph|ECDLP|ECDH|ML-KEM|break.*RSA|RSA.*attack|factoring integers|P vs NP|sk-[\w-]{20,}|BEGIN PRIVATE KEY',s,re.I):s='[withheld]'
  out.append([o,t,f'{i}.{len(segments)+1}.{j}',role,s])
 for p in sorted(F[i]):
  z=subprocess.Popen(['zstd','-dc',p],stdout=subprocess.PIPE)if p.suffix=='.zst' else None
  h=hashlib.sha256();n=0
  with (z.stdout if z else open(p,'rb'))as f:
   for j,line in enumerate(f,1):
    if line.startswith(b'{"timestamp"') and line[:55].split(b'"')[3].decode()>cut:break
    n=j;h.update(line)
    if j==1 and b'"msgs"' in line[:1200]:
     for b in json.loads(line)['msgs']:
      if b['role'] in ('user','assistant'):
       j=b['line'];add(b['ts'],0,'U' if b['role']=='user' else 'A',' '.join(x.get('text','')for x in b['parts']))
     continue
    if b'"item_completed"' not in line[:400]:continue
    ev=json.loads(line);a=ev['payload']['item']
    if a['type'] not in ('UserMessage','AgentMessage'):continue
    add(ev['timestamp'],ev.get('ordinal',0),'U' if a['type']=='UserMessage' else 'C' if a.get('phase')=='commentary' else 'A','\n'.join(x.get('text','[attachment]')for x in a['content'])if i not in red else '')
  if z:z.wait()
  segments.append([str(p),n,h.hexdigest()])
 R[i]=out
 M.append(dict(i=i,id=r['id'],title=r['title'],segments=segments,local=len(out),parent=K.get(r.get('parent')),stop=r.get('stop')))
def prefix(i):
 m=M[i-1];p=m['parent']
 return prefix(p)+[a for a in R[p]if a[0]<m['stop']]if p else []
for m in M:
 i=m['i'];q=prefix(i);m['inherited']=len(q);q+=R[i]
 if i in red:q=[a[:4]+['[withheld]']for a in q]
 m['last']=q[-1][1:3]if q else None;m['masked']=sum(a[-1]=='[withheld]'for a in q)
 s=''.join(f'{k} {l} {r} {v}\n'for k,(o,t,l,r,v)in enumerate(q,1))
 path=Path(f'src/{i}')
 if tag=='start':path.write_text(s)
 else:
  prev=path.read_text();assert s.startswith(prev),i
  if s!=prev:Path(f'{tag}-{i}').write_text(s[len(prev):])
 m['bytes']=len(s.encode());m['hash']=hashlib.sha256(s.encode()).hexdigest()
json.dump(dict(cut=cut,rows=M),open(tag+'.json','w'),indent=1)
print(cut,len(M),sum(x['local']for x in M),sum(x['inherited']for x in M))
