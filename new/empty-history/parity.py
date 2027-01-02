from certificates import *
def run_mixed():
 r=subprocess.check_output([os.getenv('MIXED','./mixed')],input=f"{mask(G)} {mask(T[tally['tree']]['rows'])}\n".encode())
 (data/'mixed.log').write_bytes(r);print(r.decode().splitlines()[-1])
def contact(g,u,v):return sum(p(x&v)for b,x in zip(E,g)if u&b)%2
def record():
 # Find the parity of the entire graph with four comparisons of expressions.
 bank=[((2**j-1)^(1<<j),(2**j-1)^(2<<j)) for j in range(0,8,2)]
 Q=lambda g:[contact(g,u,v) for u,v in bank]
 assert all(sum(Q(t['rows']))%2==(len(t['edges'])//2)%2 for t in T)
 # Derive the only linear separator of the entire tree orbit and the cube.
 r=T[tally['tree']]['rows'];pivot={};ex={}
 for perm in it.permutations(X):
  x=sum(rel<<i for i,(a,b) in enumerate(pairs) if (rel:=(r[perm[a]]>>perm[b])&1))
  y=x^mask(r)
  while y:
   k=y.bit_length()-1
   if k not in pivot:pivot[k]=y;ex[k]=list(perm);break
   y^=pivot[k]
 assert len(pivot)==27 and all(not p(x) for x in pivot.values())
 # Test the four mixed contacts directly on real resident terms of every proof route.
 paths=json.load(open(data/'paths.json'))['paths']
 for name,path in paths.items():
  start=path['tables'][0];terms=[f'p{j}'for j in X]
  h=['model Test { port '+vec(terms),'compare = '+vec(start)+' }','read zero = [0]']
  tests=[]
  for step,g in enumerate(path['tables']):
   if step:
    a,j=path['word'][step-1];terms[j]=f'turn({terms[a]},{terms[j]})'
   def fold(m):return reduce(lambda a,b:f'other({a},{b})',[s for b,s in zip(E,terms)if m&b])
   keys=[]
   for k,(u,v) in enumerate(bank):
    n=f'pulse{step}_{k}'
    h.extend([f'case a{step}_{k} = [{fold(v)}]',f'read {n} = compare({fold(u)},a{step}_{k})'])
    keys.append(n)
   acc=reduce(lambda a,b:f'other({a},{b})',keys)
   tests.append((True,f'force(zero,0,{acc},{len(edges(g))%2})'))
  checks('Parity'+name,h,tests)
 # An empty history and two genuine hits have the same full comparison table.
 # Compute occurrence from a trace, never from a guessed flag.
 loops=[[],[(0,1)],[(0,1),(0,1)]]
 tables=[replay(0,w)[0][-1]for w in loops]
 assert tables[0]==tables[2] and tables[1]!=tables[0]
 h=['model Collision { case 3 }','read count = '+vec(len(w)>0 and 1 or 0 for w in loops)]
 names=['r'+str(i)for i in X]
 h+=['read '+n+' = '+vec(g[i]for g in tables)for i,n in enumerate(names)]
 h+=['read id = [0,1,0]']
 checks('Collision',h,[(False,'covers('+vec(names)+',count)'),(False,'force(id,0,count,0)'),(False,'force(id,0,count,1)'),(True,'force(id,1,count,1)')])
 # Truth table for the 4 parity reads; all four are essential to this formula.
 h=['model Sum { case 16 }']+[f'read b{i} = '+vec(k>>i&1 for k in range(16))for i in range(4)]
 h+=['read odd = '+vec(p(k)for k in range(16))]
 checks('Sum',h,[(True,'derive([b0,b1,b2,b3],odd)')]+[(False,'covers('+vec(f'b{i}'for i in range(4)if i!=j)+',odd)')for j in range(4)])
 req=dict(op='finite',input=dict(records=[0]*16,targets=[p(k)for k in range(16)],probes=[[(k>>i)&1 for k in range(16)]for i in range(4)]))
 reply=json.loads(subprocess.check_output([os.environ['FINITE']],input=json.dumps(req).encode()+b'\n'))
 assert reply['repair']['minimum']==4
 save('parity',dict(panel=bank,tree_difference_rank=len(pivot),permutations=ex,core=dict(request=req,reply=reply)))
 print('parity',bank)
if __name__=='__main__':record();run_mixed()
