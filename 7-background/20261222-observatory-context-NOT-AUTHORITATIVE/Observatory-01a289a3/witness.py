import json,sys,subprocess,hashlib,collections
from itertools import product
from pathlib import Path
sys.path.insert(0,'../house-29203/network/sovereign')
import expression as E
import kernel
def run():
 out=Path('cases');out.mkdir(exist_ok=True)
 states=list(product((-1,0,1),repeat=4));M={};receipts=[]
 for t in states:
  s=E.initial()
  for i,b in enumerate(t):
   if b>=0:s=E.extend(s,'observe',i,b)
  z=E.Expression(s,'.')
  k=''.join('u01'[v+1] for v in t)
  (out/(k+'.obl')).write_text(s)
  M[t]=sum(1<<i for i,b in enumerate(z.fibre) if b)
  assert [z.at(i) for i in range(4)]==[None if v<0 else v for v in t]
  assert bin(M[t]).count('1')==2**t.count(-1)
  p=z.publication('.')
  if p:(out/(k+'-derived.obl')).write_text(p[0]['source'])
  receipts.append([k,M[t],z.receipt,p[0]['receipt'] if p else None])
 assert len(set(M.values()))==81 and sum(bool(r[3]) for r in receipts)==16
 twice=E.extend((out/'1uuu.obl').read_text(),'observe',0,1)
 (out/'repeat.obl').write_text(twice)
 z=E.Expression(twice,'.');assert z.fibre==E.Expression((out/'1uuu.obl').read_text(),'.').fibre
 assert z.receipt!=E.Expression((out/'1uuu.obl').read_text(),'.').receipt
 pairs=list(product(states,repeat=2))
 hist=collections.Counter(M[x]&M[y] for x,y in pairs)
 assert len(hist)==82 and hist[0]==4160
 for t in states:assert hist[M[t]]==3**(4-t.count(-1))
 # Each target is the full public result of pooling. The two coordinate projections retain named owners.
 def ids(v):
  d={};return [d.setdefault(x,len(d)) for x in v]
 pairs=[(x,y) for x,y in pairs if x[1:]==y[1:]==(-1,-1,-1)]
 pool=ids(M[x]&M[y] for x,y in pairs)
 first=ids(x for x,y in pairs);second=ids(y for x,y in pairs)
 inp={'steps':[{'op':'finite','input':dict(records=pool,targets=list(range(len(pool))),probes=[first,second])}],'outputs':[0]}
 exe='../obelisk-core/obelisk'
 def native():return json.loads(subprocess.check_output([exe,'run'],input=json.dumps(inp).encode()))
 res=native();inp['expected']=res['sha256'];assert native()==res
 assert res['results'][0]['value']['repair']['minimum']==2
 Path('native.json').write_text(json.dumps([inp,res]))
 Path('evidence.json').write_text(json.dumps(dict(pin=kernel.PIN,repeat=z.receipt,expressions=receipts,classes=len(hist),conflicts=hist[0],multiplicities=sorted(collections.Counter(hist.values()).items()),native=res['sha256']),indent=1))
 print(len(hist),hist[0],collections.Counter(hist.values()),res['sha256'])
run()
