import json,sqlite3,re,subprocess,hashlib,collections,datetime
from pathlib import Path
base=Path.home()/'.codex'
db=sqlite3.connect(f'file:{base}/state_5.sqlite?mode=ro',uri=True)
old={r['id']:i for i,r in enumerate(json.load(open('../Pass62/manifest.json'))['records'],1)}
names={r['id']:r['thread_name']for r in map(json.loads,open(base/'session_index.jsonl'))}
q=list(db.execute("select id,title,updated_at,archived from threads where source='vscode' order by updated_at desc"))
ids={k for k,t,u,a in q if not a}|set(old)
cut='2026-12-20T20:10:00.000Z'
F=collections.defaultdict(list)
for d in ('sessions','archived_sessions'):
 for p in (base/d).rglob('rollout-*.jsonl*'):
  k=p.name[28:64]
  if k in ids and p.name.endswith(('.jsonl','.jsonl.zst')):F[k].append(p)
out=[];log=open('positions.tsv','w');snips=open('/dev/null','w')
for k,t,u,a in q:
 if k not in ids:continue
 title=names.get(k,t[:52]).replace('\n',' ')
 skip=old.get(k) in (3,55,56) or re.search('crypt|hardest open|biology–',title,re.I)
 rec=dict(id=k,title=title,prior=old.get(k),archived=a,segments=[],counts=collections.Counter(),terms=collections.Counter())
 last='';end='';entry=0
 for p in sorted(F[k]):
  z=subprocess.Popen(['zstd','-dc',p],stdout=subprocess.PIPE) if p.suffix=='.zst' else None
  h=hashlib.sha256();n=0
  with (z.stdout if z else open(p,'rb')) as f:
   for j,line in enumerate(f,1):
    if line.startswith(b'{"timestamp"') and line[:55].split(b'"')[3].decode()>cut:break
    n=j;h.update(line)
    if j==1:
     obj=json.loads(line)
     m=obj.get('payload',{})
     if 'msgs' in obj:
      rec['export']=True
      for b in obj['msgs']:
       if b['role'] not in ('user','assistant') or b['ts']>cut:continue
       role='U' if b['role']=='user' else 'C' if b.get('phase')=='commentary' else 'A'
       entry+=role=='U';rec['counts'][role]+=1
       print(k,len(rec['segments']),b['line'],'export',entry,role,b['ts'],sep='\t',file=log)
      continue
     if m.get('forked_from_id'):rec.update(parent=m['forked_from_id'],stop=m.get('forked_from_ordinal_exclusive'))
    if b'"item_completed"' not in line[:400]:continue
    ev=json.loads(line);i=ev['payload']['item']
    if i['type'] not in ('UserMessage','AgentMessage'):continue
    role='U' if i['type']=='UserMessage' else 'C' if i.get('phase')=='commentary' else 'A'
    entry+=role=='U';rec['counts'][role]+=1
    print(k,len(rec['segments']),j,ev.get('ordinal'),entry,role,ev['timestamp'],sep='\t',file=log)
    if skip:continue
    s=' '.join(' '.join(b.get('text','')for b in i['content']).split())
    if re.search(r'crypt|ECDLP|ECDH|ML-KEM|factoring|RSA\b|P vs NP|sk-[\w-]{22,}',s,re.I):continue
    for topic,exp in {'revision':'correct|retract|withdraw|misstat|mistake|counterexample|refut|falsif','acquisition':'acqui|restor|access|sensor','handoff':'handoff|continuation|successor|receiver','control':'matched|baseline|held.out|ablation','proof':'lean|certificate|budget','geometry':'cone|orientation|phase|hilbert','language':r'\.obl\b'}.items():
     if re.search(exp,s,re.I):rec['terms'][topic]+=1
    if role=='A':last=str(j)+' '+s[:260]
    if role=='U':end=str(j)+' '+s[:105]
  if z:z.wait()
  rec['segments'].append([str(p),n,h.hexdigest()])
 print(k[:12],title[:35],end,last,sep='\t',file=snips)
 out.append(rec)
json.dump(dict(cut=cut,rows=out),open('scope.json','w'),indent=1)
print(len(ids),len(out),sum(len(x['segments'])for x in out),sum(sum(x['counts'].values())for x in out))
print([(x['title'],x['prior'])for x in out if not x['counts'] or x['archived']])
