"""Machine-readable example for a private research record. No external grant is created.
A canonical encoding convention for this finite example only."""
from sources import *
from copy import deepcopy
def wire(z):return (json.dumps(z,ensure_ascii=True,sort_keys=True,separators=(',',':'),allow_nan=False)+'\n').encode('ascii')
artifacts=['Futures.obl','Return85.obl','FuturesCheck.lean','Postcondition.lean','Acquire85.obl','Resume85.obl','Handoff.lean','Handoff.json','Handoff.log','Kernel.lean','Conservation.lean','Conservation.log','First.lean','First.log','Rigidity.lean','Rigidity.log','reader.py','continuation.py','handoff.py','handoff85.json']
def envelope():
 task=get('public.json')[85]
 H=get('Handoff.json')
 return dict(edition=1,scope='private finite simulation',authorization='example only',question='inquiry.85.original.0-3',formulation={
  'X':dict(worldOrder=task['menu'],edges='lexicographic pairs i<j over 0..4, least significant bit first'),
  'S':dict(public=['menu','initial adjacent readings','public replies'],custodian=['public inputs','private replies before loss'],successor=['known decoder','answer','private label','fresh request'],unit=1),
  'T':dict(originalBit=2,after='all guarded replies from the state immediately after public word [1,2]'),
  'A':dict(guard='B(x,y)',one=['x+y','x'],zero=['x','y'],edge='j,j+1',public=[1,2],decode='complement second reply',private=get('handoff85.json')['word'],acceptedDuty='answer and retain left availability'),
  'C':dict(publicRequests=2,privateDiagnosticRequests=8,publicDataBits=1,privateLabelBits=2,excluded=['fixed menu and decoder','optional diagnostic inverse','custody and event overhead']),
  'E':dict(public='equal answer iff equal public request and reply sequence on this prior',continuation='all ten table bits at checkpoint, then every guarded future',physical='no physical transfer assertion')},
  process=dict(left='guard 1 at sites 1,2',ignore=['time','price','serial metadata'],effects='simulated',receipt='pinned evaluator response digest',checker='Lean 4.36.0',axioms=['propext']),
  evidence=[dict(path=x['path'],sha=x['digest'],receipt=x['receipt'],goals=[dict(ordinal=j,line=y['line'],decl=y['declaration'],projection=y['projection'])for j,y in enumerate(x['claims'])])for x in H],
  ledger=['trial.85','orders.85','resume.85','Handoff.Acquire85.review','Handoff.Resume85.review','gate.2'],
  privateFiles={s:sha((D/s).read_bytes()) for s in artifacts})
def verify(record):
 # This checker is a strictly pinned conformance comparison. It never grants access.
 if record['scope']!='private finite simulation' or record['authorization']!='example only':return 'scope'
 if wire(record['formulation'])!=wire(gold['formulation']):return 'formulation'
 if wire(record['evidence'])!=wire(gold['evidence']):return 'binding'
 if record['privateFiles']!=gold['privateFiles']:return 'version'
 if wire(record)!=wire(gold):return 'edition'
 return 'match'
gold=envelope()
blob=wire(gold);(D/'Task85.json').write_bytes(blob)
assert verify(json.loads(blob))=='match' and wire(json.loads(blob))==blob
db=sqlite3.connect('file:'+str(D/'ledger.sqlite')+'?mode=ro&immutable=1',uri=True)
for x in gold['ledger']:assert db.execute('select 1 from object where id=?',[x]).fetchone()
for x in gold['evidence']:
 assert x['sha']==gold['privateFiles'][x['path']]
 for g in x['goals']:
  oid='Handoff.'+Path(x['path']).stem+'#'+str(g['ordinal'])
  facts,proof=[json.loads(db.execute('select facts from object where id=?',[node]).fetchone()[0])for node in [oid,oid+'.lean']]
  assert facts['projection']==g['projection'] and facts['line']==g['line'] and proof['decl']==g['decl']
print('canonical bytes',len(blob),'sha256',sha(blob))
for kind in ['scope','formulation','binding','version','edition']:
 x=deepcopy(gold)
 if kind=='scope':x['authorization']='publish'
 if kind=='formulation':x['formulation']['A']['public'].reverse()
 if kind=='binding':x['evidence'][0]['goals'].reverse()
 if kind=='version':del x['privateFiles']['Resume85.obl']
 if kind=='edition':x['edition']+=1
 assert verify(x)==kind;print('rejected',kind)
