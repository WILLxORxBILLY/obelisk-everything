import os,subprocess,json,gzip,re,hashlib,collections
from pathlib import Path
H=Path.home()
counts=collections.Counter()
seen=set()
with open('sessions.tsv','w') as f,gzip.open('answers.gz','wt') as a:
 for root in ['.codex/sessions','.codex/archived_sessions','.claude/projects']:
  for p in (H/root).rglob('*.jsonl*'):
   if not p.name.endswith(('.jsonl','.jsonl.zst','.jsonl.gz')):continue
   codex='codex' in root
   hit='obelisk' in str(p).lower()
   n=t=bad=0
   answers=[]
   z=None
   if p.suffix=='.zst':z=subprocess.Popen(['zstd','-qdc',str(p)],stdout=subprocess.PIPE);s=z.stdout
   else:s=(gzip.open if p.suffix=='.gz' else open)(p,'rb')
   with s:
    for n,b in enumerate(s,1):
     if not hit and b'obelisk' in b.lower() and b'developer' not in b[:120]:hit=True
     if codex and (b'"response_item"' not in b[:110] or b'"assistant"' not in b[:260] or b'"message"' not in b[:220]):continue
     if not codex and b'"assistant"' not in b[:550]:continue
     try:r=json.loads(b)
     except:bad+=1;continue
     m=r['payload'] if codex else r.get('message',{})
     if not isinstance(m,dict) or m.get('role')!='assistant' or m.get('phase')=='commentary':continue
     body='\n'.join(j.get('text','') for j in m.get('content',[]) if type(j)==dict)
     if len(body)>100 and re.search('theorem|proof|proved|conjectur|hypothes|first known|novel|publishable|sharp|counterexample|tight bound|lemma|proposition|held.out|lower bound|upper bound',body,re.I):answers.append([str(p),n,r.get('timestamp'),body])
   if z and z.wait():bad+=1
   print(p,n,len(answers),int(hit),bad,sep='\t',file=f)
   counts[root]+=1
   if hit:
    for row in answers:
     if row[-1] in seen:continue
     seen.add(row[-1]);print(json.dumps(row,ensure_ascii=False),file=a)
print(counts,len(seen))
