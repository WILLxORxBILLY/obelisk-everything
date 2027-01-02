"""Compile a stationary return map by matching orbits of available intermediate states."""
from layers import *
import os,subprocess
def shade(f):return (f[1].bit_length()-1).bit_count()%2
def options(D,c,B,G,odd,kind,count,mask=None):
 # The two shores are physical symbols, exchanged by colour-reversing isometries.
 tag=lambda f,i:i^shade(f)if kind=='shore'else i
 choices={}
 for C in odd:
  x=C[0];choices[x]={}
  for z in X:
   if B(z,c) or not B(x,z):continue
   for i in range(count):
    if mask is not None and i!=mask[x]:continue
    d={f[x]:(f[z],tag(f,i))for f in G}
    if any(d[f[x]]!=(f[z],tag(f,i))for f in G)or len(set(d.values()))!=len(C):continue
    key=min(d.values())
    choices[x].setdefault(key,d)
 return choices
def match(choices):
 slots={}
 def add(x,seen):
  for slot in sorted(choices[x]):
   if slot in seen:continue
   seen.add(slot)
   if slot not in slots or add(slots[slot],seen):
    slots[slot]=x;return True
  return False
 for x in choices:add(x,set())
 return {x:q for q,x in slots.items()}
def compile_map(c,B,G,odd,choices,matching,kind):
 # State (odd,-1) has no tag, every hidden state is (even,t).
 F={}
 for C in odd:
  a=C[0]
  for x in C:
   if a not in matching:F[x,-1]=(x^c,-1);continue
   q=choices[a][matching[a]][x]
   assert q not in F
   F[x,-1]=q;F[q]=(x^c,-1)
 assert set(F)==set(F.values())
 for f in G:
  def tr(q):
   x,i=q
   return f[x],(i^shade(f) if i!=-1 and kind=='shore' else i)
  for q,S in F.items():assert F[tr(q)]==tr(S)
 for (x,i),(z,j)in F.items():
  assert B(x,z) and (x^z==c)==(i==j==-1)
  if i==-1:
   if j!=-1:assert F[z,j]==(x^c,-1)
   else:assert z==x^c
 cycles=[];left=set(F)
 while left:
  x=min(v for v,i in left if i==-1);q=(x,-1);row=[]
  while q in left:
   left.remove(q);row.append(q);q=F[q]
  assert q==(x,-1)
  cycles.append(row)
 return dict(options=[dict(x=x,slots=sorted(L))for x,L in choices.items()],
       matching=matching,cycles=cycles,direct=sum(i==j==-1 for (x,i),(y,j)in F.items()),contexts=len(F))
def main():
 D,c,B=load();g=[D['rows'][a]for a in E];G=symmetry(D)
 left=sum(p for p in E if (p.bit_length()-1).bit_count()%2==0)
 right=c^left
 assert (left,right)==(105,150)
 assert all(shade(f)==(1 if f[1]&right else 0)for f in G)
 assert all(f[left]==[left,right][shade(f)]for f in G)
 mask={x:B(right,x)for x in X if B(c,x)}
 assert all(B([left,right][i],x)==1 for x,i in mask.items())
 odd=sorted({tuple(sorted({f[x]for f in G}))for x in X if B(c,x)})
 result={'odd':odd}
 for kind,k in [('plain',i)for i in range(5)]+[('shore',2)]:
  key=kind+str(k)
  choices=options(D,c,B,G,odd,kind,k,mask if kind=='shore'else None)
  M=match(choices)
  u=result[key]=compile_map(c,B,G,odd,choices,M,kind)
  assert u['direct']==(128-32*k if kind=='plain'else 0)
  print(key,'direct',u['direct'],'states',u['contexts'],'cycle lengths',dict(Counter(map(len,u['cycles']))))
  # Native evaluation of every transition and the first return on every odd mask.
  h=head(g);ts=[]
  for cycle in u['cycles']:
   for i,(x,t)in enumerate(cycle):
    y,j=cycle[(i+1)%len(cycle)]
    a=x^y
    ts.extend([(True,eq(f'turn(a{a},a{x})',f'a{y}')),(False,eq(f'turn(a{a},a{x})',f'a{x}'))])
    if t==-1 and j!=-1:
     b=y^x^c
     ts.append((True,eq(f'turn(a{b},turn(a{a},a{x}))',f'turn(a{c},a{x})')))
  checks('Return'+key,h,ts)
  if u['direct']==0:
   pairs=sorted((v,i,cycle[(j+1)%len(cycle)][0])for cycle in u['cycles']for j,(v,i)in enumerate(cycle)if i!=-1)
   records,tags,targets=map(list,zip(*pairs));nr=(k-1).bit_length()
   if kind=='shore':
    starts=[t^c for t in targets]
    assert tags==[mask[x]for x in starts]
    checks('ColourGate',head(g)+['case inputs = '+vec(f'a{x}'for x in starts),
       'read tag = '+vec(tags),'read lo = '+vec([0]*128),'read hi = '+vec([1]*128)],
     [(True,f'force(lo,0,other(tag,compare(a{right},inputs)),0)'),
      (True,f'force(lo,0,other(compare(a{left},inputs),compare(a{right},inputs)),1)'),
      (False,'covers([lo],tag)')])

   cols=[[(t>>i)&1 for t in tags]for i in range(nr)]
   req=dict(op='finite',input=dict(records=records,targets=targets,probes=cols))
   reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()))
   assert reply['repair']['minimum']==nr
   save('Core'+key,dict(request=req,reply=reply))
   names=[f't{i}' for i in range(nr)]
   checks('Memory'+key,['model Store { case 128 }','read stateMask = '+vec(records),'read outputMask = '+vec(targets)]+
     [f'read {name} = '+vec(col)for name,col in zip(names,cols)],
     [(True,'covers('+vec(['stateMask']+names)+',outputMask)')]+[(False,'covers('+vec(['stateMask']+list(sub))+',outputMask)')for sub in combinations(names,nr-1)])
 save('hidden',result)
if __name__=='__main__':main()
