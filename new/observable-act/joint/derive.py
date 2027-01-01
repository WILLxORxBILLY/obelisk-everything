"""Record -> conflicts -> Core repair -> continuation classes -> residuals."""
import json,os,subprocess,hashlib,itertools as it
from collections import Counter, defaultdict
from pathlib import Path
out=Path('data')
out.mkdir(exist_ok=True)
def save(name,x):
 (out/name).write_text(json.dumps(x,sort_keys=True,indent=1)+'\n')
def ids(xs):
 d={};return [d.setdefault(x,len(d)) for x in xs]
def core(tag,r,t,**options):
 request=dict(op='finite',input=dict(records=r,targets=t,**options))
 raw=subprocess.check_output([os.environ['FINITE']],input=json.dumps(request).encode()+b'\n')
 reply=json.loads(raw)
 save(tag+'.core.json',dict(request=request,reply=reply))
 return reply
def native(tag,cols,checks):
 def vec(z):return '['+','.join(map(str,z))+']'
 n=len(next(iter(cols.values())))
 assert all(len(c)==n for c in cols.values())
 lines=['model '+tag+' { case '+vec('c'+str(i) for i in range(n))+' }']+['read '+k+' = '+vec(v) for k,v in cols.items()]
 for flip in (0,1):
  name=tag+('Reverse' if flip else '')
  p=out/(name+'.obl')
  p.write_text('\n'.join(lines+[('prove ' if bool(b)^bool(flip) else 'refute ')+x for b,x in checks])+'\n')
  def run():
   a=subprocess.run([os.environ['OBL'],'run',str(p)],stdout=subprocess.PIPE)
   assert a.returncode==2*flip
   return a.stdout
  b=run();assert b==run()
  v=json.loads(b)['payload'];assert v['input']['source_sha256']==hashlib.sha256(p.read_bytes()).hexdigest()
  assert len(v['result']['judgments'])==len(checks) and all(j['satisfied']!=flip for j in v['result']['judgments'])
  p.with_suffix('.json').write_bytes(b)
def inv(h):
 return sum(a>b for a,b in it.combinations(h.replace('E',''),2))%2
def local(n,P,m):
 # Lowercase letters are indexed 0,...,n-1. -1 is a stationary issuance.
 def visit(h,c,k):
  yield h
  if k==m and len(h)==k:
   yield from visit(h+(-1,),c,k)
  elif k<2*n:
   for j in range(n):
    if c[j]<2 and ((j in P)^((k+c[j])%2)):
     yield from visit(h+(j,),c[:j]+(c[j]+1,)+c[j+1:],k+1)
 return visit((),(0,)*n,0)
def derive():
 src=json.load(open('../Atlas/src/contract.json')); form=src['form']
 B=lambda a,x:sum((t&x).bit_count() for i,t in enumerate(form) if a>>i&1)%2
 masks=[36,96,67,99,100];v=dict(zip('ABCDE',masks))
 assert all(B(a,b)==(a!=b) for a in masks for b in masks)
 P={j for j,a in enumerate(masks) if B(a,128)}
 raw=[''.join('ABCDE'[a] for a in h) for h in local(4,P,4)]
 words=[h for h in raw if len(h)==9];assert words==src['cases']
 trace={}
 for h in raw:
  x=128;grade=[]
  for a in h:
   assert B(v[a],x)==(a!='E')
   if a!='E':x^=v[a]
   grade.append(x)
  trace[h]=grade
 q=list(map(inv,words));w=len(q)
 taps=[(1,36),(2,68),(2,103),(3,103),(6,68),(6,103),(7,68)]
 cols=[[B(p,trace[h][t-1]) for h in words] for t,p in taps]
 first=core('panel',[0]*w,q,probes=cols)['repair']
 chosen=[taps[i] for i in first['probes']]
 bitrows=[tuple(cols[i][j] for i in first['probes']) for j in range(w)]
 assert len(chosen)==4
 split=[(2*a+b,2*c+d) for a,b,c,d in bitrows]
 assert len(set(zip(split,q)))==len(set(split))==16
 mat=dict(zip(split,q)); rows=[[mat[x,y] for y in range(4)] for x in range(4)]
 classes=[]
 for k in (1,2):
  L=list(it.product(range(4),repeat=k));N=len(L)
  z=[sum(mat[i,j] for i,j in zip(x,y))%2 for x in L for y in L]
  # The late operations overwrite the entire suffix. One request per frame if >12 probes.
  acts=[[i*N+b for i in range(N) for j in range(N)] for b in range(N)]
  res=core('joint'+str(k),z,z,actions=acts)['memory']
  key=res['ids'][::N];classes.append(key)
  assert ids(key)==ids(tuple(z[i*N:(i+1)*N]) for i in range(N))
  if k==2:
   native('Response',dict(jointID=key,individualID=list(range(N)),shape=ids(tuple(z[i*N+j]^z[i*N] for j in range(N)) for i in range(N)),phase=z[::N]),[(0,'covers(jointID,individualID)'),(1,'covers([shape,phase],jointID)'),(0,'covers(shape,jointID)'),(1,'covers(jointID,phase)')])
 norm=[tuple(z^r[0] for z in r) for r in rows]
 types=ids(norm)
 shape=core('shape',[0]*4,types,probes=list(map(list,zip(*norm))))['repair']
 # Enumerate the original context incidence by factoring all legal words in all ways.
 G=defaultdict(dict)
 for h,b in zip(words,q):
  for i in range(10):
   for j in range(i,10):G[h[i:j]][h[:i],h[j:]]=b
 contexts=defaultdict(set); cells=defaultdict(list)
 for h,vals in G.items():
  s=tuple(sorted(vals));b=vals[s[0]]
  for x in s:contexts[x].add(s)
  cells[s].append((h,b,tuple(vals[x]^b for x in s)))
 assert all(len(x)==1 for x in contexts.values())
 assert all(len({v[2] for v in z})==1 for z in cells.values())
 counts=[sorted([sum(b==t for h,b,_ in z) for t in [0,1]],reverse=True) for z in cells.values()]
 # Equality of entire invisible traces, then repair: no D claim supplied to solver.
 patterns={}
 for a in [p for t,p in chosen]+list(range(256)):
  z=tuple(B(a,v[c]) for c in 'ABCD')
  if any(z):patterns.setdefault(z,a)
 def stream(h,panel):
  changes=[tuple(B(a,x^y) for a in panel) for x,y in zip([128]+trace[h],trace[h])]
  return tuple(d for d in changes if any(d))
 good=[]
 for size in (1,2):
  for panel in it.combinations(patterns.values(),size):
   x=[stream(h,panel) for h in words]
   if len(set(zip(x,q)))==len(set(x)):good.append(panel)
  if good:break
 panel=good[0]; logs=[stream(h,panel) for h in raw];finish=[int(len(h)==9) for h in raw]
 # Count-only channels read number of nonzero changes at A, B, C, D or E actors as event tags.
 tally=[[h.count(a) for h in raw] for a in 'ABCDE']
 need=core('success',ids(logs),finish,probes=tally)['repair']
 # Genuine comparison-channel counters, even if issued letter tags are unavailable.
 sensors=[[len(stream(h,[p])) for h in raw] for p in masks]
 detect=core('monitor',ids(logs),finish,probes=sensors)['repair']
 extra=core('history',ids(stream(h,panel) for h in words),list(range(w)),probes=[[h[j] for h in words] for j in range(9)])['repair']
 goodlogs=Counter(stream(h,panel) for h in words)
 save('derived.json',dict(chosen=chosen,rows=rows,types=types,firstPhase=[r[0] for r in rows],keys=classes,shapeTaps=shape['probes'],counts=counts,
    histories=words,multiplicity=[[split.count((i,j)) for j in range(4)] for i in range(4)],streamPair=panel,goodPairs=good,patterns=list(patterns.values()),streamWidths=sorted(goodlogs.values()),countsNeeded=need['probes'],monitor=detect['probes'],positionTaps=extra['probes'],raw=raw,successful=finish,log=ids(logs)))
 print('panels',chosen,'classes',list(map(lambda v:len(set(v)),classes)),'types',types,'monitors',panel,need['probes'],detect['probes'],'positions',extra['probes'])
 print('factors',len(G),len(counts),sum(map(max,counts)),max(map(max,counts)))
if __name__=='__main__':derive()
