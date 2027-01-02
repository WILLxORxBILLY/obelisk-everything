from adaptive import *
def fixed(mode,r,a):
 rows=history(r)
 def panel(k):
  u,v=k>>8,k&255
  if not k:return [j*p for j in [1,256] for p in bits]
  z=next(p for p in bits if B(p,u) and B(p,v)) if u==v else None
  one=lambda h:next(p for p in X if B(p,h))
  return [j*p for j,h in [(256,u),(1,v)] for p in basis([p for p in U if not B(p,h)])]+[256*(z or one(u))+(z or one(v))]
 k=dict(source=t*256+a,twin=257*a,resume=257*t,fast=0)[mode]
 tests=panel(k)
 assert len(tests)==16-bool(k)
 cols={'p'+str(i):[ask(m,z) for x,z,e,j in rows] for i,m in enumerate(tests)}
 keys=list(cols)
 cols.update(origin=[x for x,z,e,j in rows],nextact=[enc(e) for x,z,e,j in rows])
 targets=ids([(x,e)for x,z,e,j in rows])
 checks=[(True,'covers('+vec(keys)+',origin)'),(mode in ['fast','resume'],'covers('+vec(keys)+',nextact)')]
 if mode in ['fast','resume']:
  cols['ticket']=targets
  checks += [(False,'covers('+vec([i for i in keys if i!=j])+',ticket)') for j in keys]
 native(mode.title(),cols,checks)
 for part,start in enumerate(range(0,len(rows),400)):
  subset=rows[start:start+400]
  def act(z,e):
   i,u=e
   if i==2:return z
   v=list(z);v[i]^=u;return tuple(v)
  def term(z,e,j):
   i,u=e
   return expr(z[j]) if i!=j else 'turn('+expr(u)+','+expr(z[j])+')'
  L=head+['read zero = '+vec([0]*len(subset))]
  for j in [0,1]:
   L+=['case moved%d = '%j+vec(term(z,e,j)for x,z,e,l in subset)]
   for h in range(8):
    L+=['read want%d%d = '%(j,h)+vec(B(1<<h,act(z,e)[j])for x,z,e,l in subset),
     'read delta%d%d = other(want%d%d,compare(p%d,moved%d))'%(j,h,j,h,h,j),
     'prove force(zero,0,delta%d%d,0)'%(j,h)]
  call(mode.title()+str(part),L)
def main():
 raw=json.load(open(out/'paths.json'))
 for mode in ['resume','fast','source','twin']:
  r={int(x):[tuple(p)for p in R] for x,R in raw[mode].items()}
  print(mode,flush=True)
  fixed(mode,r,raw['a'])
if __name__=='__main__':main()
