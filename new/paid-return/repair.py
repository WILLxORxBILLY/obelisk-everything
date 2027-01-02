import sys
sys.path.insert(0,'../observable-loop')
from gate import *
t=6
def graph(W):
 D={t:0}
 for k in range(1,5):
  for x in list(D):
   for a in W:
    if B(x,a):D.setdefault(x^a,k)
 choices={x:{a for a in W if B(x,a) and D[x^a]<D[x]} for x in D if x!=t}
 return D,choices
X=list(range(256))
bits=[1<<i for i in range(8)]
q=lambda x:int(x in U)
def derive():
 cols={'p'+str(i):[B(a,x) for x in X] for i,a in enumerate(bits)}
 cols.update(charged=list(map(q,X)),done=[int(x==t) for x in X])
 probes=list(cols)[:8]
 native('Class',cols,[(True,'derive('+vec(probes)+',charged)')]+[(False,'covers('+vec([y for y in probes if y!=p])+',done)') for p in probes])
 import ast
 formula=json.load(open(out/'Class.json'))['payload']['result']['judgments'][0]['evidence']['formula']
 def interpret(n):
  if isinstance(n,ast.Constant):return n.value
  return {'other':xor,'change':int.__and__,'bit':lambda k:k*((1<<256)-1),
   'read':lambda k:sum(b<<i for i,b in enumerate(cols[probes[k]]))}[n.func.id](*(interpret(z) for z in n.args))
 mask=interpret(ast.parse(formula,mode='eval').body)
 Q=[mask>>i&1 for i in X]
 assert Q==cols['charged']
 return Q
def span(rows):
 S={0}
 for x in rows:S|={x^v for v in S}
 return S
def basis(pool):
 v=[]
 for a in pool:
  if a not in span(v):v.append(a)
 return v
def compile_bank(Q,wide):
 assert Q[t]==0
 W=[x for x in X if Q[x]]+[t]
 D,C=graph(W)
 assert len(D)==255 and max(D.values())==3 and len(graph(W[:-1])[0])==135
 direct=sorted(x^t for x in D if D[x]==1)
 cold={x for x in C if not B(t,x)}
 cross={x for x in C if B(t,x) and Q[x]}
 assert all(C[x]=={t} for x in cross)
 assert all(C[x]=={a for a in direct if B(a,x)} for x in cold)
 b=basis(direct)
 assert len(b)==8
 b=basis([t]+b)[1:]
 half=sorted(x for x in cold if B(b[0],x))
 half+=sorted(x for x in cold if not any(B(u,x) for u in b[:6]))
 if wide:
  c=b[0]^b[1]
  half=sorted(x for x in cold if not B(c,x))
 M={}
 def match(a,seen):
  for x in half:
   if a in C[x] and x not in seen:
    seen.add(x)
    if x not in M or match(M[x],seen):M[x]=a;return True
  return False
 for a in direct:match(a,set())
 assert set(M)==set(half)
 arms=[]
 def arm(a,S,kind):
  x=min(S)
  rows=basis([a]+[u for u in W if all(not B(u,x^y) for y in S)])
  lits=[[u,B(u,x)] for u in rows]
  assert lits[0]==[a,1]
  assert S=={y for y in X if all(B(u,y)==v for u,v in lits)}
  assert all(a in C[y] for y in S)
  z=next(z for z in U if B(a,z) and not S.intersection(span([a,z])) and (a==t or a^z in U))
  arms.append(dict(actor=a,z=z,guards=lits[1:],states=sorted(S),kind=kind))
 for x,a in sorted(M.items()):arm(a,{x,t^a},'return')
 if wide:
  for a in sorted(set(direct)-set(M.values())):arm(a,{t^a},'single')
  for a in b[:2]:arm(a,{x for x in cold if B(c,x) and B(a,x)},'residual')
 for i in ([] if wide else range(1,6)):
  arm(b[i],{x for x in cold if B(b[i],x) and not any(B(u,x) for u in b[:i])},'residual')
 # quotient of the cold hyperplane by t, lift isotropic cosets to q=1
 L=[t]
 for u in X:
  if u not in span(L) and not any(B(u,v) for v in L):L.append(u)
 assert len(L)==4
 while cross:
  x=min(cross)
  S={x^y for y in span(L)}&cross
  assert len(S)==8
  arm(t,S,'flip');cross-=S
 table={x:[i for i,a in enumerate(arms) if x in a['states']] for x in X}
 assert len(arms)==77-3*wide and max(len(a['guards']) for a in arms)==6+wide
 assert all(len(table[x])==int(x in C) for x in X)
 paths=[]
 for x in X:
  path=[x]
  while table[x]:
   a=arms[table[x][0]]['actor']
   assert B(a,x) and D[x^a]+1==D[x]
   x^=a;path.append(x)
  assert x==0 or x==t
  paths.append(path)
 # Obelisk repair against the compiled selector, including both idle grades
 rec=core('selector'+wide*'Wide',[0]*256,[0 if not table[x] else table[x][0]+1 for x in X],
         probes=[[B(a,x)for x in X] for a in bits])
 assert rec['repair']['minimum']==8
 print('classes',Counter(D.values()),'arms',Counter((a['kind'],len(a['guards'])) for a in arms))
 save('arms'+wide*'Wide'+'.json',dict(paths=paths,arms=arms,form=form,q=Q,basis=b))
 return arms,paths
def native_bank(arms,paths,suffix):
 L=head+['case input = '+vec(expr(x) if x else 'other(p0,p0)' for x in X),
    'read zero = '+vec([0]*256),'read one = '+vec([1]*256)]
 for i,a in enumerate(arms):
  e='compare('+expr(a['actor'])+',input)'
  for w,g in a['guards']:
   v='compare('+expr(w)+',input)'
   e='change('+e+','+(v if g else 'other(one,'+v+')')+')'
  L+=['read enabled%d = '%i+e,'read want%d = '%i+vec(int(x in a['states']) for x in X),
      'read gap%d = other(enabled%d,want%d)'%(i,i,i),'prove force(zero,0,gap%d,0)'%i]
 call('Enable'+suffix,L)
 def path_term(p):
  e=expr(p[0])
  for x,y in zip(p,p[1:]):e='turn('+expr(x^y)+','+e+')'
  return e
 L=head+['case home = '+vec(path_term(p) for p in paths[1:]),'read zero = '+vec([0]*255)]
 for i in range(8):
  L+=['read hit%d = compare(p%d,home)'%(i,i),'prove force(zero,0,hit%d,%d)'%(i,B(1<<i,t))]
 call('Home'+suffix,L)
if __name__=='__main__':
 Q=derive()
 for w in (0,1):native_bank(*compile_bank(Q,w),w*'Wide')
