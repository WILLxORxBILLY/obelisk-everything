from pathlib import Path
import csv,collections,re,os,hashlib
out=Path(__file__).resolve().parent
b=out.parent.parent; d=out.parent/'sources'
v=Path.home()/'.codex/visualizations/2026/12'
pats=['forcing','minimum-recovery','gravity-cells','gravity-collisions','gravity-complexity','gravity-record-dynamics','gravity-record-pulse','gravity-recovery','gravity-scale','parity-transition','parity-frontier','fusion-turn','otherness','light-inquiry','lean-walk/control','one-law','disagreement-bridge','inevitability','obelisk-native','charge-recovery','invariant-reduction','a-theorem','axiom-backend']
files=[p for name in pats for p in (b/name).rglob('*.lean') if not set(('repo','tmp','build','.lake','archive','scratch','verification')).intersection(p.relative_to(b).parts)]
files+=[p for p in v.glob('11/*/**/*.lean') if p.relative_to(v).parts[2] in ['native-cost','words','repeat','pairings','overlap','pair-geometry','square','one-other','kernel','one','pairing-audit-12','gravity','area'] and not set(['.lake','scratch','tmp','build']).intersection(p.parts)]
files=sorted(set(files)); ids={p:hashlib.sha256(p.read_bytes()).hexdigest() for p in files}; keys={}; opts=collections.defaultdict(list)
for p in files:
 k=(p.stem,ids[p]); keys.setdefault(k,p)
for p in keys.values(): opts[p.stem].append(p)
kinds=collections.defaultdict(set)
for p in keys.values():
 for u in re.findall(r'^(?:public )?import +([\w.]+)',p.read_text(),re.M):
  if u.split('.')[0] in ['Std','Lean','Mathlib','Batteries','ObeliskV6','Obelisk','Init','Aesop','Qq','Lake','Plausible','Physlib']:continue
  if len(opts[u])!=1 and not (p.parent/(u+'.lean')).exists():kinds[u].add(p.parent.name)
print(len(files),len(keys));print('\n'.join(str((k,sorted(val),[i.parent.name for i in opts[k]])) for k,val in kinds.items()))
import json,shutil
choices={'Incidence':'geometry','Join':'exact','Names':'reduction','Partner':'consequences','Word':'recursion','Pauli':'focusing','Detector':'composition','Threshold':'duplication','Fiber':'composition','Device':'disagreement-bridge','Pairs':'inevitability','Bridge':'gravity-complexity','Selection':'selection','Parity':'origin','Counts':'counts','Balance':'from-otherness','Terms':'recursive-otherness'}
special={('axiom-backend','Incidence'):'combinatorial',('composition','Names'):'duplication',('dynamics','Pauli'):'second'}
def deps(p):
 for u in re.findall(r'^(?:public )?import +([\w.]+)',p.read_text(),re.M):
  if u not in opts:continue
  ch=p.parent/(u+'.lean')
  if ch in ids:yield keys[u,ids[ch]];continue
  if len(opts[u])==1:yield opts[u][0];continue
  place=special.get((p.parent.name,u),choices.get(u,''))
  pick=[k for k in files if k.stem==u and k.parent.name==place]
  if not pick:print('MISSING CHOICE',p,u);continue
  yield keys[u,ids[pick[0]]]
ordered={}
def include(p):
 if p in ordered:return
 sub=list(deps(p))
 for q in sub:include(q)
 ordered[p]=sub
for p in sorted(keys.values(),key=lambda p:(next((i for i,tag in enumerate(('reciprocity','calculus','critical-cover','realization','native-cost','reduction','execution','dynamics','focusing','gravity','composition','computation','control','words','reverse','geometry')) if tag==p.parent.name),99),str(p))):
 if p.name in ['Extract.lean','Drop.lean','Replay.lean','Verify.lean','Targets.lean','Main.lean','All.lean','Extension.lean','Original.lean'] or p.parent.name in ['development','input','verification','test']:continue
 include(p)
def fn(p):return ids[p][:16]+'/'+p.name
manifest={}
for p,sub in ordered.items():
 t=out/'input'/fn(p);t.parent.mkdir(exist_ok=True,parents=True);shutil.copyfile(p,t)
 manifest[fn(p)]={'original':str(p),'sha256':ids[p],'deps':[fn(q) for q in sub]}
(out/'plan.json').write_text(json.dumps(manifest,indent=1))
print(len(manifest))
