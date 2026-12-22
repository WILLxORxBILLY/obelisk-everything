from study import *
import sqlite3,json,re,glob
base='../obl-implementation-edition/evidence.sqlite'
db=sqlite3.connect('unified.sqlite')
db.execute("attach database ? as prior",('file:'+str(P(base).resolve())+'?mode=ro',))
db.executescript("""
DROP TABLE IF EXISTS slot;
DROP TABLE IF EXISTS node;
CREATE TABLE node(id text primary key,kind text,facts text);
CREATE TABLE slot(application text, pos integer, role text, target text, propagates integer, primary key(application,pos));
CREATE INDEX back ON slot(target,propagates);
CREATE TEMP VIEW objects AS SELECT * FROM prior.object UNION ALL SELECT * FROM node;
CREATE TEMP VIEW uses AS SELECT * FROM prior.operand UNION ALL SELECT * FROM slot;
""")
def record(key,kind,premises=(),**kw):
 db.execute('insert into node values(?,?,?)',(key,kind,json.dumps(kw,sort_keys=True)))
 for j,p in enumerate(premises):
  role,target,*flag=p;db.execute('insert into slot values(?,?,?,?,?)',(key,j,role,target,flag[0] if flag else 1))
record('unified.base','Binding',file=base,digest=sha(base))
for edition,uid,upto in [('main','01a294a0-bbcb-7770-878c-b70ac3780903',6721),('linked','01a29580-eb43-7032-baef-a5c4079e66b5',1334)]:
 file=next((P.home()/'.codex/sessions/2026/12/20').glob('*'+uid+'.jsonl'))
 last=None
 for i,x in enumerate(file.read_bytes().splitlines()[:upto],1):
  e=json.loads(x);r=e['payload']
  if e['type']!='response_item' or r.get('type')!='message' or r['role']!='user' and r.get('phase')!='final_answer':continue
  k='unified.'+edition+'.'+str(i)
  record(k,'Message',[('after',last,0)]if last else [],thread=uid,line=i,digest=hashlib.sha256(x).hexdigest(),role=r['role'],at=e['timestamp'])
  last=k
spec=P.home()/'ArkenOS/qntm-oblsk/obelisk/spec'
for line in (spec/'ORDER.tsv').read_text().splitlines()[1:]:
 key=line.split()[-1];path=spec/key/'text.md';record('unified.'+key,'Register',source=str(path),digest=sha(path),heading=path.read_text().splitlines()[0])
for k in ['Four.obl','Four.json','Resume.obl','Resume.json','Composition.lean','Composition.log','Planes.lean','Planes.log','decoder.json','bounds.json','review.py','review.log','compile.py','bind.py','study.py','extra.py','traces.json','successor.py','continuations.json','../obl-four-distinctions/TwoTurns.lean','../obl-complete-edition/Adder.obl','../obl-complete-edition/Adder.lean','../GrandRead/Duties.md']:
 record('unified.file.'+P(k).name,'FileVersion',file=k,digest=sha(k))
record('unified.frame','Convention',[('frame','unified.F5'),('names','unified.main.6490')],labels=['is','isn’t','is both','is neither'])
record('unified.inference','SemanticClaim',[('rule','unified.F16'),('recovery','unified.F15'),('derivation','unified.F17'),('request','unified.linked.1288'),('reading','unified.linked.1331'),('source','unified.file.Four.obl'),('receipt','unified.file.Four.json'),('lemma','unified.file.Composition.lean'),('check','unified.file.Composition.log')],claim='Disagreement forces joint false locally, and does not suffice globally')
record('unified.contract','Formulation',[('antecedent','diagnosis.85.21'),('definition','unified.F12'),('viability','current.04'),('transfer','current.20'),('related contract','unified.file.Duties.md',0),('continuation','unified.F22'),('trigger','unified.main.6558',0)],X=W,S='guarded private reports with at most one substitution',T='public answer and authorized complete checkpoint',A='21 followed by prefix-driven private probes',C='worst private calls',E='preserve all 4 next commands and successors')
record('unified.bounds','SearchResult',[('contract','unified.contract'),('procedure','unified.file.study.py'),('adaptive','unified.file.extra.py'),('check','unified.file.review.py'),('result','unified.file.bounds.json')],rows=read('bounds.json'))
record('unified.program','Translation',[('contract','unified.contract'),('generator','unified.file.compile.py'),('source','unified.file.Resume.obl'),('receipt','unified.file.Resume.json'),('bank','unified.D7')])
src=P('Resume.obl').read_text().splitlines();slots=read('slots.json')
for k,(i,parents) in slots.items():
 record('unified.read.'+k,'Read',[('in','unified.program',0)]+[(('left' if n==0 else 'right') if len(parents)>1 else 'alias','unified.read.'+p)for n,p in enumerate(parents)],line=i,text=src[i-1][:122],digest=hashlib.sha256(src[i-1].encode()).hexdigest())
goals=[]
for j,r in enumerate(read('Resume.json')['payload']['result']['judgments']):
 k='unified.goal.'+str(j);goals.append(('required',k));ln,v=[(l,x)for l,x in enumerate(src,1)if x.startswith('prove ')][j]
 z=re.search(r'other\((\w+),expected',v)[1]
 record(k,'BoundClaim',[('actual','unified.read.'+z),('expected','unified.read.expected'+z),('domain','unified.read.unit'),('source','unified.program'),('interpreter','unified.file.bind.py'),('formalization','unified.file.Planes.lean'),('proof log','unified.file.Planes.log'),('semantics','unified.inference'),('review','current.12')],ordinal=j,line=ln,expected=0,mode='prove',goal='check_'+z,status=r['verdict'])
record('unified.evidence','CheckedColumns',goals)
record('unified.bridge','RepresentationChange',[('old','diagnosis.85.21'),('conversion','unified.file.Composition.lean'),('proof','unified.file.Composition.log'),('outputs','unified.evidence'),('decoder','unified.file.decoder.json')])
record('unified.restart','Trial',[('conversion','unified.bridge'),('transition','unified.file.successor.py'),('runs','unified.file.traces.json'),('check','unified.file.review.log'),('returns','unified.file.continuations.json')],distinct=32,simulated=True)
record('unified.pilot','Recommendation',[('threshold','unified.bounds'),('private successor','unified.restart'),('public calibration','unified.frame'),('identity','current.01'),('gates','unified.base',0)],policy='conditional private pilot only',approved=False)
db.commit()
assert not db.execute('select id from node intersect select id from prior.object').fetchall()
assert not db.execute('select target from slot except select id from objects').fetchall()
def impact(k):
 return {r[0]for r in db.execute("WITH RECURSIVE affected(id) AS (SELECT ? UNION SELECT application FROM uses JOIN affected ON target=affected.id WHERE propagates=1) SELECT id FROM affected",(k,))}
affected=impact('unified.read.flipmask')
assert 'unified.restart' in affected and 'unified.pilot' in affected and 'unified.inference' not in affected and len([k for k in affected if k.startswith('unified.goal.')])==2
print('reverse impact',sorted(affected))
s={k:db.execute('select count(*) from '+k).fetchone()[0]for k in ['prior.object','prior.operand','node','slot','objects','uses','prior.claim_scope']}
print(s);dump('graph_stats.json',s)
print('questions',db.execute('select scope,count(*) from prior.claim_scope group by scope').fetchall())
db.close()
