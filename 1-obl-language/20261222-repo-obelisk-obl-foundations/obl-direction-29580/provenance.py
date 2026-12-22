import hashlib,json
from pathlib import Path as P
def digest(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def read(p):return json.loads(P(p).read_bytes())
p=P('../fundamental-9d56c052')
q=P('../participation-trace/selector')
r=P('../../obelisk-v7')
A=P.home()/'ArkenOS/qntm-oblsk'
sources=[
(A/'.arkenos/exports/elemental-foundations-transcript/transcript.txt','239-272,1014,1167-1185,1455','authored separation of execution and selection, F22 scope and rollback'),
(p/'DICTIONARY.md','111-144','historical dictionary'),
(p/'rust/src/engine.rs','1341-1448','profile and graph forms of turn'),
(p/'rust/src/dictionary.rs','671-679,1020-1064','force and covers'),
(p/'rust/src/ast.rs','90-163','reserved words'),
(p/'.local/target/debug/obelisk-lang','binary','reference evaluator'),
(P('../obelisk-core/bin/obelisk-core'),'binary','native force and finite repair'),
(P('../obelisk-local/obelisk'),'launcher','local core_compile'),
(P('../obelisk-core/README.md'),'1-24','native receipt convention'),
(q/'Probe.lean','154-252','fixed and reverse seven-participant rules'),
(q/'states7.json','all','three graph rows and actions'),
(P('../participation-trace/reconstruction/Reconstruction.lean'),'1-26','graph, move, reverse, turn'),
(P('../port-contact-29580/check.py'),'1-28','two-port realization, parity and meeting'),
(r/'core/Obelisk/Recovery.lean','7-20','preservation'),
(r/'core/Obelisk/Readings/Games/PortGraph.lean','38-103','meeting and sharing exactly one port'),
(r/'CANON.md','14-71','method and native controls')]
for f in ['D4','D7','F1','F2','F3','F4','F5','F8','F13','F12','F14','F15','F16','F17','F18','F19','F20','F21','F22']:sources.append((A/'obelisk/spec'/f/'text.md','all',f))
for f in ['Fundamental','UnifiedDots','ForceDictionary']:
 a=p/('lean/'+f+'.lean')
 assert digest(a)==digest(P(f+'.lean'))
 sources.append((a,'all','rechecked in study'))
for a in sorted(q.glob('*checked.json')):sources.append((a,'all','native control'))
for a in sorted(P('.').glob('*.lean')):
 if a.stem not in ['Baseline','Probe','Reconstruction','Fundamental','UnifiedDots','ForceDictionary']:
  d=P('../participation-trace/onset/scratch')/a
  assert digest(d)==digest(a)
  sources.append((d,'all','selector prerequisite'))
d=P('../house-29203/network/sovereign')
for f in ['expression.py','kernel.py','runtime.py','worker.py','launch.py','Runtime.md','Local.swift','Admission.obl','Junctions.obl']:
 sources.append((d/f,'all','runtime source or contract'))
for f in [P('../participation-trace/selector/Probe.lean'),r/'core/Obelisk/Primitives.lean',r/'OPEN.md',r/'STATUS.md',r/'WALL.md',r/'engine/emergence/check.py']:
 sources.append((f,'selected','background checks and controls'))
with open('sources.tsv' ,'w') as out:
 print('source','lines','use','sha256',sep='\t',file=out)
 for a,l,n in sources:print(str(a.resolve()),l,n,digest(a),sep='\t',file=out)
assert len(read('dict.json')['payload']['result']['entries'])==32
assert sum(1 for l in P('check.log').read_text().splitlines() if l.startswith("'Direction."))==15
for f in P('.').glob('*.log'):
 assert not any(s in f.read_text() for s in ['sorryAx','error:','warning:']),f
print(len(sources),'sources pinned')
