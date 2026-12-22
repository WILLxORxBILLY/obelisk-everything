from entries import *
sys.path.insert(0,str(I))
from threads import main,users,messages,root
manifest={x['source']:x for x in read(I/'sources.csv')}
sources={}
def addfile(p):
 if not p or p in sources:return
 if p.startswith('http'):sources[p]=manifest[p];return
 f=Path(p);assert f.exists(),p
 prev=manifest.get(p,{})
 h=digest(f);before=prev.get('sha256','')
 ext=f.suffix.lower()
 unit=prev.get('unit') or ('page' if ext=='.pdf' else 'document' if ext in ['.docx','.rtf'] else 'line')
 size=sum(1 for _ in f.open('rb')) if unit=='line' else prev.get('extent','')
 sources[p]=dict(source=p,unit=unit,extent=size,sha256=h,prior_sha256=before,comparison=('unchanged' if before==h else 'new' if not before else 'changed since earlier snapshot'))
def addlinks(data):
 for x in data:
  for key in ('source','companion'):addfile(x[key])
  f=sources[x['source']]
  if f['unit']=='line':assert 0<int(x['line'])<=f['extent'],x['id']
addlinks(added)
# Public conversation text only, limited to completed responses
tlog=read(I/'Thread.csv');thread=[];scores=[]
for i,ts,k,t in messages(main):
 if k!='task_complete' or i<=9235 or i>9632:continue
 if i==9632:
  for z in t.splitlines():
   if z.startswith('| ') and z.count('|')==6 and '10' in z:
    v=[x.strip().strip('*')for x in z.strip('|').split('|')]
    if all(x.isdigit() for x in v[1:]):scores.append(dict(zip(['program','Novelty','Depth','External importance','Obelisk importance'],v)))
 chunks=re.split('(?m)^## ',t)
 report=len(tlog)+1
 for j,z in enumerate(chunks):
  head,_,body=z.strip().partition('\n')
  if not j:head,body='Main thread response '+str(report),z
  if not body.strip():continue
  body=re.sub(r'(?m)^:codex-file-citation.*','',body).strip()
  thread.append(record(collection='Thread reports',id=f'T{report:02d}.{j:02d}',title=head,statement=body,evidence='Historical response',scope='Use the research sources for proofs. Assessments are provisional.',source=main,line=i,companion=K/'book.md' if i==9632 else '',section='Sessions'))
 tlog.append(dict(turn=report,stage='Foundations correction' if i==9632 else 'Further revision',source=main,line=i,utc=ts,sections=sum(x['line']==str(i)for x in thread)))
assert len(scores)==7
save('Thread.csv',tlog);save('Foundation-scores.csv',scores)
addlinks(thread)
print('Thread',len(tlog),len(thread),tlog[-1])
oldarchive=[x for x in lib if x['wave']=='A']
groups={'Record and entropy':'MS129 MS131 P07 P08','Geometric observation':'MS130 MS154 MS155','Quantum extension':'MS043 MS117 MS118','Clifford estimates':'MS050 MS054 MS056','Original premise':'MS138 ARC-001 ARC-004 ARC-005 ARC-015 P31 P32','Exchange and operations':'MS025 MS032 MS034 P14 P15 P20','Earlier publication boundary':'MS010 MS016 MS149','Gadget conventions':'MS011','Private research draft':'MS145 MS147 MS148','Earlier special case':'MS146 CONV-20','Earlier gauging work':'MS013 MS015'}
routing={}
for z in Path('routing.txt').read_text().splitlines():
 keys,refs,note=z.split('|')
 for id0 in keys.split():routing[id0]=(refs,note)
review=[]
for x in oldarchive:
 key=x['id']
 group=next((g for g,v in groups.items() if key in v.split()),'Unresolved')
 act='Cross-linked' if key in related else ('Keep internal' if group=='Private research draft' else 'Retain earlier scope' if group!='Unresolved' else 'Needs individual comparison')
 review.append(dict(id=key,title=x['title'],action=act,topic=group,restored=' '.join(related.get(key,[])),comparison=routing.get(key,('',''))[0],review_note=routing.get(key,('',''))[1],previous=x['decision'],statement=x['statement'],source=x['source'],line=x['line']))
print('archive',collections.Counter(x['action']for x in review))
save('Archive.csv',review)
for x in old:
 if x['section']=='Library' and x['id'] in routing:
  keys,note=routing[x['id']];x['decision']='Review pending. '+note+(' Compare '+keys+'.' if keys else '')
 if x['section']=='Library' and x['id'] in related:
  x['decision']='Review with '+', '.join(related[x['id']])+'. Earlier disposition was “'+x['decision']+'”.'
  x['wave']=''
 if x['section']=='Selections' and x['id'] in related:
  x['scope']+=' See also '+', '.join(related[x['id']])+'.'
# Full statement bodies, with no reclassification as papers or proof checks
formal=[]
for name,tag in [('WALL','W'),('PROVED-archive','A')]:
 rr=read(E/('guards-'+name+'.csv'));p=Path(rr[0]['source']);bdy=p.read_text().splitlines()
 for j,x in enumerate(rr,1):
  n=int(x['line']);assert x['name'] in bdy[n-1] and bdy[n+1].strip().startswith(chr(96)*3)
  end=n+2
  while not bdy[end].strip().startswith(chr(96)*3):end+=1
  t='\n'.join(l[2:] for l in bdy[n+2:end]).strip();assert t
  formal.append(record(collection=name,id=f'G{tag}{j:05d}',title=x['name'],statement=t,source=p,line=n,evidence='Recorded Lean statement',scope='Listed assumptions · '+x['assumptions'].removesuffix(')'),section='Formal'))
addlinks(formal)
print('formal',len(formal),len(set(x['title'] for x in formal)))
notes=[]
frozen=set(Path("note-ids.txt").read_text().split())
for p in sorted((W/'GrandRead/notes').glob('*.md')):
 if p.stem not in frozen:continue
 if p.stem in ['133','21']:continue
 line=p.read_text().splitlines()[0].lstrip('# ').split(' · ',1)[-1]
 if re.search('(?i)crypt|malware|rsa attack|discrete log|password',line):continue
 notes.append(record(collection='GrandRead notes',id='GR-'+p.stem,title=line,statement='Private review note. Use the original for its chronology, scope and omissions.',source=p,line=1,companion=W/'GrandRead/Verification.md',section='Reviews',evidence='Locator only'))
addlinks(notes)
print('notes',len(notes))
save('sources.csv',list({**manifest,**sources}.values()))
save('Restored.csv',added)
data=added+thread+old+notes+formal
save('register.csv',data)
v=[x for x in old if x['section']=='Selections']
order={(x['collection'],x['id']):i for i,x in enumerate(sel)}
v.sort(key=lambda x:order[x['collection'],x['id']])
save('Selections.csv',added+v)
save('Library.csv',[x for x in old if x['section']=='Library'])
save('Sessions.csv',[x for x in data if x['section']=='Sessions'])
print('total',len(data),'manifest',len({**manifest,**sources}),'selected',len(added)+len(v))
