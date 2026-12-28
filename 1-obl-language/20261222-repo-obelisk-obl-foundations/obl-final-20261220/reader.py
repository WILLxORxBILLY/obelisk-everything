"""Fresh static translation for the finite obligations in one exact edition.
Treat source as data. No compiler, fixture runner, archived command or plugin is invoked.
"""
import ast, collections, hashlib, json, re, sqlite3, sys, zlib
from pathlib import Path
D=Path(__file__).resolve().parent
N=D.parent/'house-29203/network'
M=N/'meaning'
R=json.loads((M/'registry.json').read_bytes())
def sha(b):return hashlib.sha256(b).hexdigest()
def hx(x):return hex(x) if x>=1000 else str(x)
def ll(xs):return '['+','.join(xs)+']'
def digest(x):return sha(json.dumps(x,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode())
def parse(s):
 # Restricted identifier and list/call fragment of the preserved sources.
 assert re.fullmatch(r'[A-Za-z0-9_\[\],() "]+',s),s
 return ast.parse(s,mode='eval').body
def scalar(x):
 assert isinstance(x,ast.Constant)
 return x.value
def loadseq(l):
 assert isinstance(l,ast.List)
 return [a.id for a in l.elts]
def planes(v):
 assert all(type(x)==int and x>=0 for x in v) and v
 return [sum(((x>>k)&1)<<i for i,x in enumerate(v)) for k in range(max(1,max(v).bit_length()))]
def ranks(v):
 d={};return [d.setdefault(x,len(d)) for x in v]
def invert(v):
 return {x:i for i,x in reversed(list(enumerate(v)))}
def rows(parts):
 assert parts and len(set(map(len,parts)))==1
 return list(zip(*parts))
def testcover(r,t):
 out={};bad=None
 for j,(a,b) in enumerate(zip(r,t)):
  i=out.setdefault(a,j)
  if b!=t[i] and (bad is None or (i,j)<bad):bad=(i,j)
 return dict(decoder=[[list(k),list(t[v])] for k,v in out.items()]) if bad is None else dict(pair=list(bad),same=r[bad[0]],answers=[t[i] for i in bad])
def make(p,meta):
 raw=(M/p).read_bytes()
 h=sha(raw);assert h==meta['sha256']
 source=raw.decode()
 ns='U'+str(int(p.split('.')[0]))+'S'+h if p[0].isdigit() else 'S'+h
 lines=['namespace '+ns]
 deps={};defs=[];judges=[];env={};probes={};paths={};ports={};caseDomain={};n=None
 def column(x):
  if isinstance(x,ast.Name):
   return env[x.id]
  if isinstance(x,ast.List):
   if all(isinstance(z,ast.Constant) for z in x.elts):
    v=[scalar(z) for z in x.elts];assert len(v)==n
    return [(v,list(map(hx,planes(v))))]
   return sum((column(z) for z in x.elts),[])
  assert isinstance(x,ast.Call) and not x.keywords
  a,b=x.args;fn=x.func.id
  if fn=='compare':
   i=ports[a.id];data=caseDomain[b.id]
   v=[int(i in d) if isinstance(d,tuple) else pair(i,d) for d in data]
   return [(v,list(map(hx,planes(v))))]
  assert fn in ['change','other']
  [(xs,[l])]=column(a);[(ys,[r])]=column(b)
  assert len(xs)==len(ys)==n
  op='&&&' if fn=='change' else '^^^'
  return [([a&b if fn=='change' else a^b for a,b in zip(xs,ys)],['('+l+' '+op+' '+r+')'])]
 def pair(i,j):
  return sum(B[a][b] for a in range(len(B)) for b in range(len(B)) if i>>a&1 and j>>b&1)%2
 def coord(x):
  if isinstance(x,ast.Name):return ports[x.id]
  assert x.func.id in ('turn','other','produce')
  i,j=map(coord,x.args)
  if x.func.id=='produce':assert pair(i,j)
  return (i^j) if x.func.id=='other' or pair(i,j) else j
 def flatten(x):
  z=column(x)
  return rows([t[0] for t in z]),sum((t[1] for t in z),[])
 starts=source.splitlines()
 for no,s0 in enumerate(starts,1):
  s=s0.split('#')[0].strip()
  if not s or s=='}':continue
  if s.startswith('model '):
   assert no<=10 and 'model' not in deps
   deps['model']=no
   s=s.split('{',1)[1].strip().rstrip('}').strip()
   if not s:continue
  if s.startswith('case ['):
   names=[a.strip() for a in s[6:-1].split(',')];n=len(names);assert len(set(names))==n
   deps[':domain']=no;continue
  if s.startswith('port '):
   names=re.findall(r'\b[A-Z]\b',s);ports={a:1<<i for i,a in enumerate(names)}
   deps[':domain']=no;continue
  if s.startswith('compare'):
   if '=' in s:B=ast.literal_eval(s.split('=',1)[1].strip())
   else:
    B=[[0]*len(ports) for _ in ports]
    for edge in parse(s).args[0].elts:
     i,j=[names.index(a) for a in loadseq(edge)];B[i][j]=B[j][i]=1
   deps['pairing']=no;continue
  if not s.startswith(('prove ','refute ')):
   start,expr=s.split('=',1);tag=start.split()[0];name=start.split()[-1];x=parse(expr.strip())
   refs=[a.id for a in ast.walk(x) if isinstance(a,ast.Name) and a.id in deps]
   assert name not in deps,(p,name)
   deps[name]=no
   d={'name':name,'line':no,'uses':refs}
   defs.append(d)
   if tag=='line':
    assert x.func.id=='line'
    paths[name]=tuple(ports[u.id] for u in x.args)
   elif tag=='case':
    caseDomain[name]=[paths[v.id] if isinstance(v,ast.Name) and v.id in paths else coord(v) for v in x.elts]
    assert n is None or n==len(caseDomain[name])
    n=len(caseDomain[name])
   elif tag=='read':
    z=column(x);out=[];cnt=0
    for vs,exprs in z:
     ids=[]
     for a in exprs:
      ident=f'v{no}_{cnt}';cnt+=1;ids.append(ident)
      lines.append('def '+ident+' : Nat := '+a)
     out.append((vs,ids))
    env[name]=out;d['projection']=digest([vs for vs,_ in z])
   elif x.func.id=='force':
    d['status']='unrequested inspection'
   else:ports[name]=coord(x)
   continue
  mode,body=s.split(None,1);node=parse(body);op=node.func.id;args=node.args
  assert n and mode in ('prove','refute')
  index=len(judges);claim='j'+str(index);m=hx((1<<n)-1)
  uses=[x.id for x in ast.walk(node) if isinstance(x,ast.Name) and x.id in deps]
  want=mode=='prove';expected=str(want).lower()
  if op in ('reuse','compile'):
   assert n==4 and caseDomain[args[0].id]==[0,1,2,3] and B==[[0,1],[1,0]]
   assert ast.unparse(args[2])=='[turn(A)]' and args[1].id=='complementView'
   assert env['complementView'][0][0]==[0,1,1,0]
   if op=='compile':assert scalar(args[3])==4
   # A total involution distinguishes all four cases by current and successor readings.
   pred='future4' if op=='compile' else 'reuse4'
   prop=pred+' '+env['complementView'][0][1][0]+' = '+expected
   arguments=[op,4,'turn(A)',[0,1,1,0]]
   evidence={'successor':[0,1,3,2], 'nextView':[0,1,0,1], 'partition':[0,1,2,3]}
   verdict=op=='compile'
  elif op in ('covers','derive'):
   if op=='reuse':
    dom=caseDomain[args[0].id]
    r,rs=flatten(args[1]);tagged=[]
    for y in args[2].elts:
     assert y.func.id=='compose'
     a,b=paths[y.args[0].id]
     tagged.append([0 if j!=a or i==b else 1+ranks(r)[dom.index((i,b))] for i,j in dom])
    t=rows(tagged);ts=[hx(t) for col in tagged for t in planes(col)]
   else:r,rs=flatten(args[0]);t,ts=flatten(args[1])
   evidence=testcover(r,t)
   verdict='decoder' in evidence
   pred=dict(covers='covers',derive='derives',reuse='reusable')[op]
   prop=f'{pred} {m} {ll(rs)} {ll(ts)} = {expected}'
   arguments=[r,t]
  elif op=='force':
   r,rs=flatten(args[0]);t,ts=flatten(args[2]);k=scalar(args[1]);val=scalar(args[3])
   assert len(r[0])==len(t[0])==len(ts)==1
   witnesses={}
   for i,(a,b) in enumerate(zip(r,t)):
    if a==(k,):witnesses.setdefault(b[0],i)
   code=sum(1<<v for v in witnesses)
   req={0:1,1:2,'free':3,'infeasible':0}[val]
   verdict=code==req;evidence={'support':code,'requested':req,'first':witnesses}
   prop=f'(force {m} {ll(rs)} {k} {ts[0]} == {req}) = {expected}'
   arguments=[r,k,t,val]
  elif op=='build':
   r,rs=flatten(args[0]);t,ts=flatten(args[1]);k=scalar(args[2])
   assert n==16 and loadseq(args[0])==['XY','XZ','XQ','YZ','YQ','ZQ','cY'] and loadseq(args[1])==['toX','toQ','toZ','release'] and k in (0,1)
   def parity(q):return sum(q)%2
   import itertools
   cut=next(w for w in itertools.combinations(range(16),4) if not any(map(parity,zip(*(r[i] for i in w)))) and any(map(parity,zip(*(t[i] for i in w)))))
   bits=sum(1<<i for i in cut)
   evidence=dict(cut=cut,product='cY AND YQ',minimum=1)
   prop=f'star {ll(rs)} {ll(ts)} {bits} {k} = {expected}'
   verdict=k==1
   arguments=[r,t,k]
  else:raise ValueError(op)
  assert verdict==want,(p,no,evidence,body)
  lines.append(f'theorem {claim} : {prop} := by decide +kernel')
  judges.append(dict(idx=index,line=no,source=s,uses=uses,op=op,mode=mode,projection=digest(arguments),goal=prop,
     declaration=ns+'.'+claim,witness=evidence,sourceHash=sha(s0.encode())))
 assert len(judges)==meta['judgments']
 lines.append('end '+ns)
 return dict(path=p,digest=h,receipt=meta['receipt'],n=n,defs=defs,judgments=judges,sourceMap=deps,values={k:[q[0] for q in val] for k,val in env.items()}),lines
