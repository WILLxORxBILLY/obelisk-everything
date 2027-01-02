"""Search the single-port-orbit deviations about T_c for transient all-hot paths."""
from layers import *
def main():
 D,c,B=load();g=[D['rows'][e]for e in E];G=symmetry(D)
 base=[x^(c if B(c,x)else 0)for x in range(256)]
 def losses(F):
  return [[x,y]for x,y in combinations(X,2)if B(x,y) and not B(F[x],F[y])]
 cases=[];solutions=[]
 for z in X:
  if not B(z,c) or not B(1,z) or z==base[1]:continue
  m={f[1]:f[z]for f in G}
  if any(m[f[1]]!=f[z]for f in G):continue
  F=[m.get(x,base[x])for x in range(256)]
  missing=sorted(set(X)-set(F))
  assert all(B(x,F[x])==B(x,c)for x in X)
  assert all(f[F[x]]==F[f[x]] for x in X for f in G)
  l=losses(F)
  cases.append(dict(z=z,lost=len(l),sources=missing))
  if missing and len(l)==488:solutions.append(F)
 F,=solutions
 assert F[1]==151 and all(F[e]==e^D['rows'][e]^(128>>(e.bit_length()-1))for e in E)
 # Derive candidate source rows from failed image tests in the evaluator.
 h=head(g)+['case images = '+vec(f'turn(a{x^F[x]},a{x})'for x in X),
   'read blank = '+vec([0]*255)]
 ts=[];qs=[]
 for x in X:
  h+=[f'read want{x} = '+vec(B(F[x],F[y])for y in X)]
  ts.append((True,f'force(blank,0,other(compare(turn(a{x^F[x]},a{x}),images),want{x}),0)'))
 # Match candidate masks by conjoining eight native bit tests directly.
 h+=['read ones = '+vec([1]*255)]+[f'read b{e} = compare(a{e},images)'for e in E]
 def test(x):
  bits=[f'b{e}'if B(e,x)else f'other(ones,b{e})'for e in E]
  same=reduce(lambda a,b:f'change({a},{b})',bits)
  return f'force({same},1,blank,0)'
 qs=[test(x)for x in X]
 ans=run('AskSources',h+['prove '+q for q in qs],2)
 missing=[x for x,j in zip(X,ans)if not j['satisfied']]
 assert missing==sorted(c^e for e in E)
 ts.extend((x not in missing,q)for x,q in zip(X,qs))
 traces=[]
 for x in missing:
  v=[x]
  for _ in range(4):
   y=v[-1];z=F[y]
   assert B(y,z)
   ts.extend([(True,eq(f'turn(a{y^z},a{y})',f'a{z}')),(False,eq(f'turn(a{y^z},a{y})',f'a{y}'))])
   v.append(z)
  assert v[0]^v[1]==v[2]^v[3]==c and v[2]==v[4] and v[1]^v[2]!=c
  traces.append(v)
 checks('Sources',h,ts)
 save('sourcecost',dict(cases=cases,traces=traces,response=F,loss=losses(F)))
 print('transient alternatives',[(k['z'],k['lost'],len(k['sources']))for k in cases],traces[-1])
if __name__=='__main__':main()
