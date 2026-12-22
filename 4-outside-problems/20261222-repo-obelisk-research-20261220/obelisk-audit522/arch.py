from mine import *
if True:
 archives=[]
 for x in ar:
  p=Path('P35.md' if x['id']=='P35' else x['source']);h=digest(p);line=int(x['line']);t=''
  if p.name=='style.tex' or x['id']=='MS144':
   p=p.with_name({'MS090':'shell.tex','MS144':'content.tex'}.get(x['id'],'bound.tex'))
   h=digest(p);x=dict(x,source=str(p),line='1')
  if x['id']!='MS158':
   if p.suffix=='.jsonl':
    r=json.loads(next(z for i,z in enumerate(p.open(),1) if i==line));r=r.get('payload',r.get('message',r))
    t=r.get('text','') or r.get('last_agent_message','') or (' '.join(z.get('text','')for z in r.get('content',[])if isinstance(z,dict) and z.get('type') in ['output_text','text']) if r.get('role')=='assistant' else '')
   else:t=content(p)
  words=lambda q:set(re.findall('[a-z]{4,}',q.lower()))
  ps=[clean(q) for q in t.split('\n\n')if len(q)>50]
  best=max(ps,key=lambda q:len(words(q[:1100])&words(x['statement'])),default='')
  archives.append(dict(**x,sha256=h,chars=len(t),anchor=best[:750],proof_markers=len(re.findall(r'(?i)\bproof\b',t)),citations=' '.join(dict.fromkeys(re.findall(r'https?://[^\s)}\]]+',t[:200000])))[:900]))
 save('ArchiveSource.csv',archives)
 print([x['id'] for x in archives if not x['chars']])
