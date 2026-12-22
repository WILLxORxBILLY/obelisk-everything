from migrate import *
from itertools import combinations,product
A=get('migrate.json')
active=[r['i'] for r in A if r['future']>1]
assert active==[7,10,55,56,62]
Z={};M={};Q={};U={}
def demands(i):
 vals=cards[i-1]['values']
 for x,y in dem[i-1]['demands']:
  yield [r for k in re.findall(r'\w+',x)for r in vals[k]]
def bounds(i,t):
 w,q,ds,L=read(i)
 tasks=[]
 for r,(x,y) in zip(demands(i),ds):
  for keep in combinations(r,max(0,len(r)-t)):
   tasks.append((rank(zip(*keep))if keep else (0,)*len(q),y))
 E={(min(q[a],q[b]),max(q[a],q[b]))for x,y in tasks for a,b in combinations(range(len(q)),2)if x[a]==x[b] and y[a]!=y[b]}
 n=width(q)
 return n if len(E)==n*(n-1)//2 else width(search(q,tasks,1)[0])
for r in A:
 i=r['i'];w,q,ds,L=read(i);z=r['first']
 md=z if i==7 else q
 assert [bounds(i,t)for t in range(3)]==[width(z),width(md),width(q)]
 Q[i]=q;Z[i]=z;M[i]=md
 U[i]={t:z[j] for j,t in enumerate(q)}
 assert len(set(zip(q,z)))==len(U[i])
tree=defaultdict(lambda:defaultdict(list))
for x in product(*(range(width(Q[i]))for i in active)):
 z=tuple(U[i][j]for i,j in zip(active,x));m=(z[0],)+x[1:]
 tree[z][m].append(x)
table={};pages=[];second={};first={}
for z,node in sorted(tree.items()):
 for j,(m,leaves)in enumerate(sorted(node.items())):
  if j%4==0:pages.append(z)
  idx=len(pages)-1
  first[idx]=z;second[(idx<<2)+(j%4)]=m
  assert len(leaves)<=4
  for l,x in enumerate(leaves):
   table[x]=(idx<<4)+4*(j%4)+l
back={v:k for k,v in table.items()}
assert len(back)==len(table)==6000
rest=[i for i in Q if i not in active]
B=math.prod(width(Q[i])for i in rest)
def encode(x):
 a=0
 for i in rest:
  assert 0<=x[i-1]<width(Q[i]);a=a*width(Q[i])+x[i-1]
 v=table[tuple(x[i-1]for i in active)]
 return ((a*len(pages)+(v>>4))<<4)+(v%16)
def decode(e,stage):
 assert stage in range(3) and 0<=e<(1<<(98+2*stage))
 a,b=divmod(e,len(pages)*(4**stage));assert a<B
 out=[0]*62
 for i in reversed(rest):a,out[i-1]=divmod(a,width(Q[i]))
 for i,y in zip(active,(first,second,back)[stage][b]):out[i-1]=y
 return tuple(out)
def report():
 minima=[math.prod(width(y)for y in d.values()) for d in [Z,M,Q]]
 bits=[(x-1).bit_length() for x in minima]
 assert bits==[98,100,102] and len(pages)*B<=2**98
 assert all(tuple(range(width(Q[i])))==tuple(U[i].keys()) and all(j==u for j,u in U[i].items()) for i in rest)
 tests=0
 for x,v in table.items():
  for a in [0,B-1]:
   e=((a*len(pages)+(v>>4))<<4)+v%16
   src=decode(e,2)
   assert encode(src)==e and tuple(src[i-1]for i in active)==x
   for t in range(3):
    claim=decode(e>>(4-2*t),t)
    want=tuple(U[i][u]if t==0 or (t==1 and i==7)else u for i,u in enumerate(src,1))
    assert want==claim
    tests+=1
 stats=dict(minima=minima,bits=bits,active=active,inactiveProduct=B,degreeCounts=Counter(len(v)for v in tree.values()),pages=len(pages),firstStates=len(pages)*B,capacity=2**98,tests=tests)
 print(stats);Path('prefix.json').write_text(json.dumps(stats,indent=1))
if __name__=='__main__':report()
