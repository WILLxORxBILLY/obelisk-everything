"""Independent semantics and obstruction search. No imports from the generator."""
from pathlib import Path
from functools import lru_cache
from itertools import combinations,product
import json,re,sys,subprocess,hashlib,collections
def load(x):return json.loads(Path(x).read_text())
def sha(f):return hashlib.sha256(Path(f).read_bytes()).hexdigest()
def save(f,x):Path(f).write_text(json.dumps(x,sort_keys=True,separators=(',',':'))+'\n')
axes=range(4)
edges=list(combinations(range(5),2))
def coef(u,v):
 return sum(1<<i for i,(a,b) in enumerate(edges) if (((u>>a)&(v>>b))^((u>>b)&(v>>a)))&1)
def val(w,u):return bin(w&u).count('1')%2
basis=(1,2,4,8,16)
def fire(w,j):
 f=list(basis)
 if not val(w,coef(f[j],f[j+1])):return 0,w
 f[j],f[j+1]=f[j]^f[j+1],f[j]
 return 1,sum(val(w,coef(u,v))<<i for i,(u,v) in enumerate(combinations(f,2)))
steps={w:[fire(w,j) for j in axes] for w in range(1024)}
def path(w,word):
 bits=''
 for j in word:
  b,w=steps[w][int(j)];bits+=str(b)
 return bits,w
W=[726,1018,760,924,946,1016,916,734]
q=lambda x:x>>2&1
def worlds(b):return [w for w in W if q(w)==b]
def starts(p,b):return [path(w,p)[1] for w in worlds(b)]
def policies():
 for j in axes:
  if len({steps[w][j][0] for w in W})!=1:continue
  for k in axes:
   if all((path(x,[j,k])[0]==path(y,[j,k])[0])==(q(x)==q(y)) for x,y in combinations(W,2)):yield str(j)+str(k)
assert list(policies())==['12','21']
# No first contact alone separates both classes exactly.
assert all(any((steps[x][j][0]==steps[y][j][0])!=(q(x)==q(y)) for x,y in combinations(W,2)) for j in axes)
# Independent belief set consists of (original checkpoint, current matrix, unused fault).
def transition(S,j,what):
 out=collections.defaultdict(set)
 for start,w,left in S:
  bit,v=steps[w][j]
  out[bit].add((start,v,left))
  if left:out[1-bit if what=='flip' else 2].add((start,v,False))
 return {k:frozenset(v) for k,v in out.items()}
def independent(T,what):
 @lru_cache(None)
 def feasible(S,n):
  size=len(set(i for i,w,l in S))
  if size<2:return True
  if n==0:return False
  return any(all(feasible(U,n-1) for U in transition(S,j,what).values()) for j in axes)
 s=frozenset((x,x,what!='clean') for x in T)
 n=next(i for i in range(15) if feasible(s,i))
 feasible.cache_clear()
 return n
def count(T,d,n):
 # Prefix partition with clipped distances updated on real output columns.
 Q={(tuple(T),(0,)*6):1}
 for k in range(n):
  nxt=collections.Counter()
  for (C,dist),ways in Q.items():
   for j in axes:
    z=tuple(steps[w][j] for w in C)
    dd=tuple(min(d,a+int(u[0]!=v[0])) for a,(u,v) in zip(dist,combinations(z,2)))
    if min(dd)+n-k-1>=d:nxt[(tuple(y for x,y in z),dd)]+=ways
  Q=nxt
 return sum(Q.values())
costs=[]
for p,b in product(['12','21'],[0,1]):
 T=starts(p,b);B=p+str(b)
 for d,m in enumerate(['clean','erase','flip'],1):
  r=load('search.json')[B+str(d)];n=r['steps']
  a=independent(T,m)
  assert a==(load('adaptive.json')[B+m][0] if m!='clean' else n)
  assert count(T,d,n-1)==0 and count(T,d,n)==r['count']
  bits=[path(w,r['first'])[0] for w in T]
  assert min(sum(c!=z for c,z in zip(x,y)) for x,y in combinations(bits,2))>=d
  costs.append([p,b,m,a,n,r['count']])
print('public and private optima:',costs);save('bounds.json',costs)
# Reconstruct the whole read DAG and bit planes. No access to the generated policy.
V={};parents={};ofs={};stack=[];N=1024
res=load('Resume.json')['payload'];assert res['input']['source_sha256']==sha('Resume.obl')
for i,line in enumerate(Path('Resume.obl').read_text().splitlines(),1):
 if i==1:
  assert re.findall(r'r[0-9]+',line)==['r'+str(n) for n in range(N)]
  continue
 if line.startswith('prove '):
  a=re.fullmatch(r'prove force\(unit,1,other\((\w+),expected\1\),0\)',line)[1]
  assert V[a]==V['expected'+a]
  stack.append(a);continue
 k,rhs=line[5:].split(' = ');assert k not in V
 ofs[k]=i
 if rhs.startswith('['):
  v=json.loads(rhs);parents[k]=[]
  assert len(v)==N and set(v)<={0,1}
  a=sum(x<<l for l,x in enumerate(v))
 elif rhs in V:a=V[rhs];parents[k]=[rhs]
 else:
  assert re.fullmatch(r"(other|change)\((\w+),(\w+)\)",rhs),(i,k,rhs[:50])
  op,x,y=re.fullmatch(r'(other|change)\((\w+),(\w+)\)',rhs).groups()
  parents[k]=[x,y]
  a=(V[x]^V[y]) if op=='other' else (V[x]&V[y])
 V[k]=a
 assert res['result']['values'][k]==[(a>>i)&1 for i in range(N)]
assert len(stack)==len(set(stack))==32 and len(V)==len(res['result']['values'])
inputs=['answer']+['obs'+str(i) for i in range(9)]
for j,k in enumerate(inputs):assert all(V[k]>>i&1==i>>(9-j)&1 for i in range(N))
assert V['unit']==(1<<N)-1
@lru_cache(None)
def leaves(k):
 if not parents[k]:return {k}
 return set.union(*(leaves(x) for x in parents[k]))
for k in stack:
 t=re.match(r'^(ask|lo|hi)(\d)$',k)
 assert leaves(k)<=set(inputs[:1+int(t[2])] if t else inputs)|{'unit'}
def get(i,k):return V[k]>>i&1
def request(i,j):return get(i,'lo'+str(j))+2*get(i,'hi'+str(j))
def code(i):return str(i>>9)+str(get(i,'left'))+str(get(i,'right'))
pin=sha('Resume.obl')
decoder={'000':750,'011':488,'001':678,'010':744,'111':404,'100':665,'101':657,'110':412}
assert all(decoder[''.join(map(str,x['record']))]==x['checkpoint'] for x in load('../obl-implementation-edition/taps.json'))
# Independently check all prefixes, including impossible replies, using dynamic candidate sets.
for i in range(N):
 b=i>>9;S=frozenset((x,x,True)for x in starts('21',b))
 for j in range(9):
  needed=len({x for x,_,_ in S})>1
  assert get(i,'ask'+str(j))==needed
  if needed:S=transition(S,request(i,j),'flip').get(i>>(8-j)&1,frozenset())
 assert len({x for x,_,_ in S})<=1 and get(i,'valid')==bool(S)
 if S:
  w0=next(iter(S))[0]
  assert decoder[code(i)]==w0
  assert get(i,'tag0')+2*get(i,'tag1')==starts('21',b).index(w0)
assert len(stack)==32
save('decoder.json',dict(schema='private-21-one-report-error-v1',source=pin,words=decoder,public='21'))
out=[];cases=[]
for w,fault in product(W,range(-1,9)):
 b=q(w);pub,checkpoint=path(w,'21');v=checkpoint;i=b<<9;s='';obs='';real=''
 for j in range(9):
  if not get(i,'ask'+str(j)):break
  k=request(i,j);z,v=steps[v][k];u=z^(fault==j)
  i|=u<<(8-j);s+=str(k);obs+=str(u);real+=str(z)
 assert get(i,'valid') and decoder[code(i)]==checkpoint
 cases.append(dict(w=w,pub=pub,q=b,checkpoint=checkpoint,word=s,true=real,got=obs,fault=fault,key=code(i)))
 out.extend((code(i),j) for j in axes)
save('traces.json',cases)
save('slots.json',{k:[ofs[k],parents[k]]for k in V})
save('requests.json',out)
expected=[[decoder[k],*steps[decoder[k]][j]]for k,j in out]
a=subprocess.check_output([sys.executable,'-I','-S','successor.py',sha('decoder.json')],input=json.dumps(out).encode())
assert json.loads(a)==expected
print('new process results',len(expected),'unique',len(set(out)), 'fault trials',len(cases),'distinct runs',len(set((x['w'],x['got']) for x in cases)))
print('all outputs',len(stack)*N,'all read cells',len(V)*N,'valid padded',bin(V['valid']).count('1'),'refused',N-bin(V['valid']).count('1'))
print('visible violation',cases[0],cases[30])
print('depth',collections.Counter(map(lambda x:len(x['got']),cases)))
save('continuations.json',expected)
