import os,pathlib as L,subprocess as S,json,re,collections,concurrent.futures as C
h=L.Path.home()
targets=['01a29203-e7','01a288cc-d3','01a289f0-00']
rx=re.compile(rb'(?i)\.obl\b|obelisk (?:language|compiler|runtime|programming|DSL)|32[- ]word|qntm-oblsk|recursive comparison language|obelisk-v8\b|obl (?:language|grammar|runtime|compiler)')
def scan(p):
 proc=S.Popen(['zstd','-qdc',str(p)],stdout=S.PIPE) if p.suffix=='.zst' else None
 data=proc.stdout if proc else open(p,'rb')
 n=u=a=err=0
 out=[]; t=next((s+('_cont' if '_' in p.name else '') for s in targets if s in p.name ),None)
 for i,b in enumerate(data,1):
  if b'"message"' not in b and 'claude' not in str(p):continue
  if not (t or rx.search(b)):continue
  try:
   d=json.loads(b);q=d.get('payload',{})
   if d['type']=='response_item' and q.get('type')=='message' and q.get('role') in ('user','assistant'):role=q['role'][0];body=' '.join(z.get('text','') for z in q['content']);phase=q.get('phase','')
   elif d['type'] in ['assistant','user']:
    role=d['type'][0];body=d['message']['content'];phase=''
    if isinstance(body,list):body=' '.join(x['text'] for x in body if x['type']=='text')
   else:continue
   if t:out.append([i,d['timestamp'],role,phase,body])
   hits=len(rx.findall(body.encode()))
   if hits:n+=hits;u+=role=='u';a+=role=='a'
  except Exception:err+=1
 data.close()
 if proc and proc.wait():err+=1
 if t:print(t,len(out),'role records')
 return [str(p),n,u,a,err]
paths=sorted([p for r in ['.codex/sessions','.codex/archived_sessions','.claude/projects'] for p in (h/r).rglob('*.jsonl*') if p.name.endswith(('.jsonl','.jsonl.zst')) and '01a294a0-bbcb' not in p.name],key=lambda p:not any(s in p.name for s in targets))
with C.ThreadPoolExecutor(5) as pool,open('coverage.tsv','w') as f:
 for row in pool.map(scan,paths):print(*row,sep='\t',file=f,flush=True)
