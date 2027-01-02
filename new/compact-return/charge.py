"""Force a short event and cut record by deleting the witnessed conflicts."""
from event import *
def pack(x,h):
 i=(h&-h).bit_length()-1
 if x>>i&1:x^=h
 return (x&((1<<i)-1))|((x>>(i+1))<<i)
def synth():
 r=json.load(open(out/'adaptive.json'))['paths']
 P=json.load(open(out/'event.json'))['resume']
 y=[(view(P,z),q(z[0])) for p in r.values() for z in p]
 M=[(view(P,z),int(z[0]==6)) for z in [(0,0)]+[(x,0)for x in U+[t]]+[(0,x) for x in U+[t]]]
 # Opposite-charge pairs ban exactly one offset. Within each charge require injectivity.
 bad=set()
 for rows0 in [y,M]:
  for k in (0,1):
   assert len({a for a,j in rows0 if k==j})==sum(j==k for a,j in rows0)
  bad.update(a^b for a,k in rows0 if k for b,l in rows0 if not l)
 can=sorted(set(range(32768))-bad)
 for u in can:
  V=[a^k*u for a,k in y];W=[a^k*u for a,k in M]
  rest=sorted(set(range(32768))-{i^j for T0 in [V,W] for i in T0 for j in T0})
  if rest:break
 assert rest
 h=rest[0]
 print('charge lifts',len(can),'offset',u,'further blind direction',h)
 cols=[]
 for j in range(14):
  m=reduce(xor,(p for i,p in enumerate(P) if pack(1<<i,h)>>j&1),0)
  cols.append(m)
 U0=pack(u,h)
 def read(z):return view(cols,z)^(q(z[0])*U0)
 labels={};moves=[(0,0)]+[(x,0) for x in U+[t]]+[(0,x) for x in U+[t]]
 for i,z in enumerate(moves):
  diff=view(cols,z)^(int(z[0]==t)*U0)
  assert diff==pack(W[i],h) and diff not in labels
  labels[diff]=list(z)
 # Recheck actual derivatives on every possible touched grade.
 tests=0
 for j in (0,1):
  for x in X[1:]:
   for a in U+[t]:
    if B(x,a):
     z=[t,t];z[j]=x;v=read(z);z[j]^=a;v^=read(z)
     assert labels[v][j]==a
     tests+=1
 cuts=[];ids0=set()
 for x,p in r.items():
  for i,z in enumerate(p):
   w=read(z)
   assert w not in ids0
   ids0.add(w)
   move=0 if i+1==len(p) else w^read(p[i+1])
   assert labels[move]==([0,0] if not move else [l^k for l,k in zip(z,p[i+1])])
   cuts.append([z,w,int(x),i,move])
 assert len(ids0)==1255 and tests==30976
 print('cuts',len(ids0),'events',len(labels),'tests',tests)
 save('charge.json',dict(rows=cols,chargeMask=U0,offset=u,drop=h,event=labels,cuts=cuts,tests=tests))
def check():
 d=json.load(open(out/'charge.json'))
 masks=d['rows'];Q=d['chargeMask'];C=d['cuts']
 terms=['b'+str(i)for i in range(8)]
 def delta(a,b):return 'other('+a+','+b+')'
 qexpr=reduce(delta,terms+['change(b%d,b%d)'%(i,j)for i in range(8)for j in range(i)if B(1<<i,1<<j)])
 for part in range(4):
  S=C[part::4]
  L=head+['case left = '+vec(expr(z[0][0]) for z in S),'case right = '+vec(expr(z[0][1]) for z in S),'read zero = '+vec([0]*len(S))]
  for i in range(8):
   u=next(x for x in X if all(B(x,1<<j)==int(j==i)for j in range(8)))
   L+=['read b%d = compare('%i+expr(u)+',left)']
  L+=['read polarbit = '+qexpr]
  for i,m in enumerate(masks):
   e=reduce(delta,['compare('+expr(a)+','+role+')' for a,role in zip(divmod(m,256),['left','right'])if a])
   if Q>>i&1:e=delta(e,'polarbit')
   L+=['read v%d = '%i+e,'read want%d = '%i+vec(z[1]>>i&1 for z in S),
     'read gap%d = other(v%d,want%d)'%(i,i,i),'prove force(zero,0,gap%d,0)'%i]
  call('Record'+str(part),L)
 V={f'r{i}':[z[1]>>i&1 for z in C]for i in range(14)}
 names=list(V)
 V['ticket']=list(range(len(C)))
 V['bare']=[view(masks,z[0]) for z in C]
 V['qleft']=[q(z[0][0]) for z in C]
 native('Record',V,[(True,'covers('+vec(names)+',ticket)'),(False,'covers(bare,ticket)'),
      (True,'covers([bare,qleft],ticket)')]+[(False,'covers('+vec([v for v in names if v!=n])+',ticket)')for n in names])
 # Swift Core minimum repair of the untranslated linear record
 ix=next((i,j)for i in range(len(C))for j in range(i)if V['bare'][i]==V['bare'][j])
 sel=list(ix)+[x for x in range(254) if x not in ix]
 def get(k):return [V[k][i] for i in sel]
 cr=core('lift',get('bare'),get('ticket'),probes=[get('qleft')])
 assert cr['repair']['minimum']==1
if __name__=='__main__':
 synth();check()
