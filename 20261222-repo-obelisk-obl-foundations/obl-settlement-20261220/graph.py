"""An edition-local, rebuildable, private graph projection. IDs scoped by manifest."""
import hashlib,sqlite3,collections,json,csv,zlib
from pathlib import Path
D=Path(__file__).resolve().parent
N=D.parent/'house-29203/network'
def sha(b):return hashlib.sha256(b).hexdigest()
def get(f):return json.loads((D/f).read_bytes())
links=get('bridge/links.json')
checked=get('bridge/checked.json')
bank={m['module']:m for m in checked['banks']}
reg=json.loads((N/'meaning/registry.json').read_bytes())
assert links['registry']==sha((N/'meaning/registry.json').read_bytes())
db=sqlite3.connect((N/'capture.db').as_uri()+'?mode=ro&immutable=1',uri=True)
g=sqlite3.connect(':memory:')
g.executescript('''
pragma foreign_keys=on;
create table object(id text primary key,kind text,facts text);
create table operand(application text references object, pos integer, role text, target text references object, propagates integer check(propagates in (0,1)), primary key(application,pos));
create index consumers on operand(target,propagates);
create view arcs as select application,kind,pos,role,target,propagates from operand join object on application=id;
''')
def new(key,tag,inputs=(),**facts):
 g.execute('insert into object values(?,?,?)',(key,tag,json.dumps(facts,separators=(',',':'),ensure_ascii=False)))
 for pos,(role,dep,*prop) in enumerate(inputs):g.execute('insert into operand values(?,?,?,?,?)',(key,pos,role,dep,prop[0] if prop else 1))
 return key
new('registry','manifest',sha=links['registry'])
new('kernel','finite rules',sha=checked['lib']['file_hash'])
new('host','static translation',sha=checked['files']['bind.py'])
new('verifier','independent parse',sha=get('bridge/second-check.json')['verifier'])
steps={}
def defs(key,lines,program):
 # Preserve spelling order and repetitions. This is a lexical dependency index.
 import re
 names={}
 for d in program['defs']:
  src=lines[d['line']-1]
  args=re.findall(r'[A-Za-z_][A-Za-z_0-9]*',src.split('=',1)[1])
  args=[('reference',names[t]) for t in args if t in names]
  names[d['name']]=new(key+'.'+d['name'],'definition',[('scope',key)]+args,line=d['line'],name=d['name'],sha=sha(src.encode()))
 return names
for i,p in enumerate(links['programs']):
 key='p'+str(i)
 steps[p['path']]=key
 src=(N/'meaning'/p['path']).read_bytes()
 assert sha(src)==p['digest']
 new(key,'program',path=p['path'],sha=p['digest'],rows=p['n'])
 names=defs(key,src.decode().splitlines(),p)
 for j in p['judgments']:
  import re
  refs=[('reference',names[t]) for t in re.findall(r'[A-Za-z_][A-Za-z_0-9]*',j['source']) if t in names]
  jid=new(key+'#'+str(j['idx']),'ordered question',[('scope',key)]+refs,line=j['line'],statement=j['source'],mode=j['mode'],argument_digest=j['projection'])
  claim=new(jid+'L','translated claim',[('question',jid),('translation','host'),('rules','kernel')],goal=j['goal'],declaration=j['declaration'])
  chk=bank[p['module']]
  new(jid+'K','kernel check',[('subject',claim)],file=p['module'],line=j['leanLine'],module_sha=chk['file_hash'],lean=checked['lean'],axioms=chk['axioms'][j['declaration']])
  new(jid+'V','correspondence check',[('subject',claim),('source',key),('second reader','verifier')],witness=j['witness'])
res={int(r['registry_id']):r for r in csv.DictReader(open(D/'authority/residuals.tsv'),delimiter='\t')}
spans={}
for i,c in enumerate(reg['cases']):
 u=c['uid'],c['digest'],c['start'],c['end']
 raw,=db.execute('select text from version where uid=? and digest=?',u[:2]).fetchone()
 assert zlib.decompress(raw).decode()[u[2]:u[3]]==c['claim']
 if u not in spans:spans[u]=new('s'+str(i),'source occurrence',uid=u[0],digest=u[1],begin=u[2],end=u[3],slice_sha=sha(c['claim'].encode()))
 args=[('catalogue','registry'),('source',spans[u])]
 if c['path']:args.append(('candidate scope',steps[c['path']]))
 cid=new('c'+str(i),'interpretation',args,claim=c['claim'],interpretation=c['interpretation'],historical=c['status'],proof_of_prose=False)
 if i in res:new('review'+str(i),'residual review',[('target',cid)],decision=res[i]['decided_now'],obligation=res[i]['remaining_map_or_obligation'])
new('protocol','frozen task contract',sha=sha((D/'inquiry/Protocol.md').read_bytes()))
new('translator','policy unroller',sha=sha((D/'inquiry/compile.py').read_bytes()))
certs={x['task']:x for x in get('inquiry/run.json')['programs']}
policies=get('inquiry/policies.json')
for i,t in enumerate(get('inquiry/tasks.json')):
 key=new('t'+str(i),'task',[('contract','protocol')],cases=t)
 pol=new(key+'P','synthesis result',[('task',key)],issued=policies[i])
 if i in certs:
  c=certs[i];d=new(key+'O','new .obl',[('tree',pol),('compiler','translator')],sha=c['sha256'])
  new(key+'R','native evaluation',[('program',d)],binary=links['engine'],response=c['rawRun'],correct=c['correct'],rows=64)
  new(key+'K','new kernel check',[('program',d),('translation','host'),('rules','kernel')],declaration=c['declaration'],scope='eight declared examples')
  new(key+'A','analogy',[('instance',d,0),('other instance','p0',0)],reason='Same pinned evaluator, no proof dependency')
assert not g.execute('pragma foreign_key_check').fetchall()
def impacted(k):
 return dict(g.execute('''with recursive changed(id) as
 (values(?) union select a.application from changed c join operand a on a.target=c.id where a.propagates=1)
 select kind,count(*) from changed join object using(id) group by kind''',(k,)))
stats=dict(objects=dict(g.execute('select kind,count(*) from object group by kind')),slots=g.execute('select count(*) from operand').fetchone()[0],impact={k:impacted(k) for k in ['p0','p0#0','kernel','s0','t63','t63O']})
assert stats['impact']['kernel']['kernel check']==3936 and stats['impact']['p0#0']['kernel check']==1 and 'analogy' not in stats['impact']['p0']
assert stats['impact']['t63O']['new kernel check']==1 and 'kernel check' not in stats['impact']['t63O']
assert len(res)==99 and len(certs)==57
g.commit()
out=sqlite3.connect(D/'graph.sqlite');g.backup(out);out.close()
(D/'graph.json').write_text(json.dumps(stats,indent=1)+'\n')
print(sum(stats['objects'].values()),stats['slots'],stats['impact']['p0'])

