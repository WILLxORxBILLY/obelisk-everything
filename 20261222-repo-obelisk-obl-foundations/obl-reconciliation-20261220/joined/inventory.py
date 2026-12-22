from pathlib import Path
import hashlib,sqlite3,subprocess,json,csv,collections,concurrent.futures,sys,re,datetime,contextlib
D=Path(__file__).resolve().parent
H=Path.home()
plan=json.loads((D/'../../Pass62/manifest.json').read_bytes())['records']
segments={a:(b,c,r['name']) for r in plan for a,b,c in r['segments']}
def digest(b):return hashlib.sha256(b).hexdigest()
tags={k:re.compile(v,re.I) for k,v in dict(
 language=r'\.obl\b|\bD7\b|\bF(?:1[89]|2[01234])\b|obelisk[^\n]{0,45}language|language is|recursive otherness',
 owner=r'context window|singular context|each expression|expression is|private session|only one session|session (?:is|per|forever)',
 policy=r'schedul|trigger|arbitrat|tie.break|clockless|global clock|autonomous|admissib|enactment|invocation|self.start',
 proof=r'proof (?:term|object|graph)|theorem|formaliz|kernel|assumption|conjecture|refut|countermodel|counterexample|control group|preregis',
 mapping=r'ground|canonical|semantic|ontology|causal|dependenc|provenance|joint record|trace|incidence|lineage|supersed|permission|recoverab|anonym|identity|witness|determin',
 resource=r'cost|budget|bounded|gate|efficien|capacity|burden|finite.state|zero.bit|rank.64|halt|universality|turing',
 theory=r'composition|continuation|contact|distinction|positive pair|participation|invariant|boundary|feedback|setpoint|symmetr|phase|coheren|measurement|field|memory|emerge|metric|geometry|otherness',
 correction=r'\b(?:no|wrong|reject|mistake|correction|withdraw|undo|never|rollback|incorrect|instead|actually|stop|revert|premature|false|must)\b',
 project=r'obelisk|obeliskal|rulio|qntm.oblsk|palomar|otherness|factspace|\.obl\b|recursive comparison').items()}
def read(p):
 z=subprocess.Popen(['zstd','-qdc',str(p)],stdout=subprocess.PIPE) if p.suffix=='.zst' else None
 with z.stdout if z else open(p,'rb') as f:yield from f
 if z and z.wait():raise ValueError('zstd')
def body(m):
 v=m.get('content','')
 return '\n'.join(o.get('text','') for o in v if isinstance(o,dict) and o.get('type') in ('input_text','output_text','text')) if isinstance(v,list) else v if type(v)==str else ''
def screen(f):
 p,store=f;sz=p.stat().st_size
 if store=='codex' and '01a294a0-bbcb' in p.name:return None
 h=hashlib.sha256();cnt=collections.Counter();hits=collections.Counter();turns=[];sid='';first=last='';ln=0;errs=0;old=segments.get(str(p));match=''
 for ln,b in enumerate(read(p),1):
  h.update(b)
  if old and ln==old[0]:match='match' if h.hexdigest()==old[1] else 'different'
  if b'"message"' not in b and ln!=1:continue
  try:
   j=json.loads(b)
   if ln==1:sid=j.get('id') or j.get('payload',{}).get('id','')
   q=j.get('message',{}) if j.get('type')=='message' else j.get('payload',{}) if j.get('type')=='response_item' else {}
   if not isinstance(q,dict) or q.get('role') not in ('user','assistant'):continue
   t=body(q)
   if not t:continue
   role=q['role'];date=j.get('timestamp','')
   first=first or date;last=date
   if role=='user' and t.startswith(('<environment_context>','# AGENTS.md instructions','<instructions>','<turn_aborted>','<permissions instructions>')):role='context'
   if role=='assistant' and q.get('phase')=='commentary':role='commentary'
   cnt[role]+=1
   if role=='context':continue
   flags=[k for k,v in tags.items() if v.search(t)]
   hits.update(flags)
   if role=='user' or 'language' in flags or old:turns.append((ln,date,role,len(t),digest(t.encode()),','.join(flags)))
  except (KeyError,ValueError,AttributeError,TypeError):errs+=1
 return (store,str(p.relative_to(H)),str(sid),sz,ln,h.hexdigest(),first,last,*[cnt[x] for x in ('user','assistant','commentary','context')],errs,old[2] if old else '',match,*(hits[k] for k in tags)),turns
if __name__=='__main__':
 paths=[(p,'arken') for p in (H/'Library/Application Support/arkenOS/agent/sessions').rglob('*.jsonl')]+[(p,'codex') for d in ('sessions','archived_sessions') for p in (H/'.codex'/d).rglob('*.jsonl*') if p.name.endswith(('.jsonl','.jsonl.zst'))]
 with open(D/'inventory.tsv','w') as o,open(D/'positions.tsv','w') as q,concurrent.futures.ProcessPoolExecutor(4) as pool:
  a=csv.writer(o,delimiter='\t');b=csv.writer(q,delimiter='\t')
  a.writerow(['n','store','path','session','bytes_at_open','records','stream_sha','first','last','user','assistant','commentary','context','errors','roster','prefix']+list(tags))
  b.writerow(['n','line','time','role','chars','body_sha','topics'])
  for i,y in enumerate(pool.map(screen,paths,chunksize=5)):
   if not y:continue
   row,turns=y;a.writerow([i,*row])
   if row[-1] or row[13] or 'qntm-oblsk' in row[1]:b.writerows((i,*u) for u in turns)
   if i%100==0:o.flush();q.flush()
 print('done',len(paths),datetime.datetime.now())
