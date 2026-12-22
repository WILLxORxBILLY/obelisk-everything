"""Build two source-bound examples of evidence links. No input programs executed."""
from pathlib import Path
from hashlib import sha256
import sqlite3,json
H=Path.home();D=Path(__file__).resolve().parent; W=D.parent;N=W/'house-29203/network';A=H/'ArkenOS/qntm-oblsk/obelisk/spec'; T=W/'active-01a2915b'
def sha(x):return sha256(x).hexdigest()
def canon(x):return json.dumps(x,sort_keys=True,ensure_ascii=False,separators=(',',':')).encode()
def ident(domain,x):return sha(domain.encode()+b'\x00'+canon(x))
def load(p):return json.loads(p.read_bytes())
nodes={};edges=[]
def node(key,kind,path,locator,scope,**kw):
 body={'kind':kind,'path':str(path),'file_sha256':sha(path.read_bytes()),'locator':locator,'scope':scope,**kw}
 nodes[key]=dict(body,revision=ident('example/node/v1',body))
def edge(verb,sources,target,reason):
 d=dict(kind=verb,inputs=[nodes[s]['revision'] for s in sources],output=nodes[target]['revision'],reason=reason,authority='study annotation')
 edges.append(dict(d,revision=ident('example/relation/v1',d)))
reg=load(N/'meaning/registry.json');e=reg['cases'][34];meta=reg['programs'][e['path']]
p=next((H/'.codex/sessions/2026/12/18').glob('*01a288cc-d32f*_*jsonl'))
with p.open('rb') as f:raw=next(line for n,line in enumerate(f,1) if n==1934)
m=json.loads(raw);body=m['payload']['content'][0]['text']
assert sha(body.encode())==e['digest'] and body[e['start']:e['end']]==e['claim']
node('origin','assistant passage',p,'continuation line 1934, Unicode [8360,8903)','Finite derivability, preceding the separate author register.',uid=e['uid'],text_digest=e['digest'],span_digest=sha(e['claim'].encode()),time=m['timestamp'])
node('F17','author register',A/'F17/text.md','F17','Finite, jointly available Boolean reads with constants and controlled product.')
edge('parallel formulation',['origin'],'F17','Related statements. Chronology alone does not confer author approval.')
node('candidate','theorem source',W/'fundamental-9d56c052/lean/ForceDictionary.lean','L677 deriveFormula_sound_complete','Constructive formula or collision. No proof of Rust translation here.')
edge('supports',['F17'],'candidate','The selected Lean statement supplies a corresponding constructive result under its types.')
node('example','program',N/'meaning'/e['path'],'L5–14','Four ordered cases, two bits and their product.')
assert nodes['example']['file_sha256']==meta['sha256']
node('entry','translation register',N/'meaning/registry.json','cases[34]',e['interpretation'],status=e['status'],receipt=meta['receipt'],engine=reg['engine'])
edge('tested instance',['origin','example'],'entry','This finite case cannot discharge the universal statement.')
q=N/'meaning/words/results.json';assert load(q)['Derivation.obl']['receipt']==meta['receipt']
node('saved','reported output',q,'Derivation.obl','Receipt identifier matched only.')
edge('same receipt',['entry'],'saved','Identical stored identifier.')
db=sqlite3.connect((N/'formal/proofs.db').as_uri()+'?mode=ro&immutable=1',uri=True)
assert not db.execute('select 1 from run where digest=?',(meta['sha256'],)).fetchone()
node('claim','written argument',T/'Proof.md','L55–74','The two starts lose the initial state in the retained pair. The general argument has extra hypotheses.')
node('program','program',T/'Return.obl','L4–22','Two-case witness. Judgment 0 refutes recovery and judgment 1 tests adding y.')
edge('realized instance',['claim'],'program','The finite calculation addresses the displayed example only.')
h=nodes['program']['file_sha256'];meta=load(N/'formal/native'/(h+'.json'))
for name,key in [('Return.json','run'),('Return.cert.json','certificate')]:
 p=T/name;r=load(p)
 assert sha(canon(r['payload']))==r['sha256'] and r['payload']['input']['source_sha256']==h
 assert r['payload']['result']['judgments'][0]['evidence']['collision']==[0,1]
 assert r['payload']['result']['judgments'][1]['verdict']=='proved'
 if key=='run':assert r['sha256']==meta['receipt']
 node(key,'archived '+key,p,'payload.result.judgments[0:2]','Canonical payload digest rechecked. No re-execution.',payload_digest=r['sha256'])
edge('reports',['program'],'run','Exact source digest in native receipt.')
node('lean','generated statement',T/'Return.lean','L7–18','Covers on two numeric columns. Source semantics to column translation remains a separate obligation.')
assert meta['emitted']==nodes['lean']['file_sha256']
assert meta['emitted']==load(T/'Return.cert.json')['payload']['result']['lean_kernel']['certificate_sha256']
edge('checked output reported',['program','lean'],'certificate','Five declarations in the preserved certificate. The report is historical.')
rows=list(db.execute("""select j.id,t.id,t.title,t.flag,r.state from arc a join item j on j.id=a.a join item t on t.id=a.b join run r on r.fid=j.fid where r.digest=? and a.r='judgment to generated theorem' order by j.id""",(h,)))
assert len(rows)==5 and rows[0][2]=='Cert_Return.j_0_covers_refuted' and rows[1][2]=='Cert_Return.j_1_covers_proved'
node('index','formal incidence',N/'formal/proofs.db','run.digest = '+h,'Program to emitted declaration index, five links.',rows=rows)
edge('indexes',['run','lean','certificate'],'index','Exact stored references. No new proof run.')
assert len(set(x['revision'] for x in nodes.values()))==len(nodes)
print(json.dumps({'scope':'Study example, not a product encoding. File hashes bind this snapshot. Paths are local evidence locators. No approved semantic bridge is implied.', 'nodes':nodes,'edges':edges},ensure_ascii=False,indent=2))
