import json,csv,sys,sqlite3,hashlib,collections,re,contextlib,base64
from pathlib import Path
D=Path(__file__).resolve().parent;sys.path.insert(0,str((D.parent/"obl-reconciliation-20261220")))
from grok import inventory as G
from cursor import scan as C
def ledger(k):return {r['session'] for r in csv.DictReader(((D.parent/"obl-reconciliation-20261220")/k).open(),delimiter='\t')}
sets={'grok':ledger('grok/Coverage.tsv'),'cursor':ledger('cursor/sessions.tsv')}
rx=re.compile(r'\.obl\b|program a language|recursive otherness|each expression|language is the logic|A1/A2|singular context|force.?logic|F23.?F24',re.I)
proj=re.compile(r'obelisk|qntm.oblsk|factspace|palomar|otherness',re.I)
counts=collections.defaultdict(collections.Counter);anchors=[];errors=[]
def key(surface,sid):
 tag=surface.split('.')[0];k=(surface,sid,int(sid in sets[tag]));counts[k]['units']+=1
 return k
seen=collections.defaultdict(set)
def add(k,role,t,anchor):
 if not isinstance(t,str) or not t.strip():return
 seen[k[0],k[1]].add((role in ('user','author',1),hashlib.sha256(t.strip().encode()).digest()))
 z=counts[k];z['rows']+=1
 z['user']+=int(role in ('user','author',1))
 l=bool(rx.search(t));q=bool(proj.search(t))
 z['direct']+=l;z['named']+=q
 if l or q:anchors.append([*k,role,anchor,int(q),int(l),hashlib.sha256(t.encode()).hexdigest()])
for p in sorted((G.HOST/'sessions').glob('*/session.sqlite')):
 k=key('grok.sqlite',p.parent.name)
 with contextlib.closing(sqlite3.connect(p.as_uri()+'?mode=ro',uri=True)) as db:
  for loc,v in db.execute("""select key,cast(value as text) from cursorDiskKV where key glob 'agentKv:blob:*' and substr(cast(value as text),1,1)='{' and json_valid(cast(value as text)) and json_extract(cast(value as text),'$.role') in ('user','assistant')"""):
   d=json.loads(v)
   add(k,d['role'],G.public_text(G.text_blocks(d.get('content'))),loc)
for surface,base in [('grok.jsonl',G.HOST/'projects'),('cursor.jsonl',C.PROJECTS)]:
 for p in base.glob('*/agent-transcripts/**/*.jsonl'):
  k=key(surface,p.stem)
  for i,l in enumerate(p.open('rb'),1):
   try:
    j=json.loads(l);role=j.get('role')
    if role not in ('assistant','user'):continue
    add(k,role,G.public_text(G.text_blocks(j.get('message',{}).get('content',j.get('content')))),i)
   except Exception as e:errors.append((surface,p.stem,i,type(e).__name__))
for surface,path in [('grok.bot',G.BOT),('grok.rescue',G.RESCUE)]:
 for p in (path.glob('*.blob') if path==G.BOT else path.glob('transcript-*.json')):
  if path==G.BOT:
   try:m=G.BOT_TRANSCRIPT.search(base64.b32decode(p.stem.upper()+'='*(-len(p.stem)%8)).decode())
   except Exception:continue
   if not m:continue
   sid=m[1]
  else:sid=p.stem.removeprefix('transcript-')
  k=key(surface,sid);G.BOT_SCOPE[sid[:8]]='screen'
  G.walk_bot(surface,sid,p)
  for loc,role,t,_,_ in G.events[(surface,sid)]:add(k,role,t,loc)
with contextlib.closing(C.connect(C.GLOBAL/'state.vscdb')) as db:
 ids={x for x, in db.execute('select composerId from composerHeaders')}
 ids.update(x.split(':',1)[1] for x, in db.execute("select key from cursorDiskKV where key >= 'composerData:' and key < 'composerData;'"))
 ks={sid:key('cursor.native',sid) for sid in ids}
 sql="""with rows as (select key,cast(value as text) j from cursorDiskKV where key>='bubbleId:' and key<'bubbleId;')
 select key,json_extract(j,'$.type'),json_extract(j,'$.text') from rows where json_valid(j) and json_extract(j,'$.type') in (1,2) and json_type(j,'$.toolFormerData') is null and lower(coalesce(json_extract(j,'$.capabilityType'),'')) not like '%think%'"""
 for loc,role,t in db.execute(sql):
  sid=loc.split(':')[1]
  if sid not in ks:ks[sid]=key('cursor.native',sid)
  add(ks[sid],role,t,loc)
summary=collections.defaultdict(collections.Counter)
with open(D/'providers.tsv','w') as o:
 w=csv.writer(o,delimiter='\t');w.writerow(['source','id','inFirstLedger','units','rows','user','named','direct'])
 for k,v in sorted(counts.items()):
  w.writerow([*k,*[v[a] for a in ('units','rows','user','named','direct')]])
  summary[k[0]].update(v);summary[k[0]]['extra_direct']+=int(v['direct']>0 and not k[2])
with open(D/'discovery.tsv','w') as o:
 w=csv.writer(o,delimiter='\t');w.writerow(['source','id','inFirstLedger','role','locator','named','direct','sha']);w.writerows(anchors)
(D/'providers.json').write_text(json.dumps(dict(sources=summary,errors=errors),indent=1))
print(summary,len(errors))
cross=collections.Counter()
with open(D/'mirrors.tsv','w') as o:
 w=csv.writer(o,delimiter='\t');w.writerow(['cursor','grok','grok_sql','cursor_native','cursor_file','common_role_text','common_user_role_text'])
 for z in csv.DictReader(open((D.parent/"obl-reconciliation-20261220")/'cursor/sessions.tsv'),delimiter='\t'):
  a=z['session'];b=a.removeprefix('bc-')
  x=seen['cursor.native',b];y=seen['cursor.jsonl',b];r=seen['grok.sqlite',b]
  common=(x|y)&r
  if r:cross['has_grok']+=1
  if common:cross['common']+=1
  cross['common_pairs']+=len(common)
  w.writerow([a,b,len(r),len(x),len(y),len(common),sum(u for u,h in common)])
print(cross)
