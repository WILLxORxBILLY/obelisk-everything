"""Strip incidence and actor restrictions. Reconstruct every path-independent XOR of hits."""
from single import *
def q0(a):
 return sum(B(1<<i,a&((1<<i)-1)) for i in range(8) if a>>i&1)%2
def rank(rows):
 basis={}
 for r in rows:
  while r and r.bit_length() in basis:r^=basis[r.bit_length()]
  if r:basis[r.bit_length()]=r
 return len(basis)
def mask(s):return sum(1<<i for i in s)
def main():
 N=range(1,256);allmask=mask(N)
 hot=[mask(j for j in N if B(i,j)) for i in range(256)]
 assert all(hot[i].bit_count()==128 for i in N)
 assert all((hot[i]&hot[j]).bit_count()==64 for i in N for j in range(1,i))
 h0=mask(i for i in N if not q0(i))
 # For each hot x,y a conserved additive reading obeys h(x)+h(y)+h(x XOR y)=0.
 rk=rank((1<<x)^(1<<y)^(1<<(x^y)) for x in N for y in range(1,x) if B(x,y))
 assert rk==246 and rank([hot[1<<i] for i in range(8)]+[h0])==9
 # Bit mask of nonzero singular directions for each of the 256 refinements.
 cuts=[h0^h for h in hot]
 opt=[i for i,C in enumerate(cuts) if C.bit_count()==119]
 assert len(opt)==120 and Counter(C.bit_count() for C in cuts)=={119:120,135:136}
 # Independent check on all optimal cuts and all effective directed edges.
 sigs=[mask(i for i in opt if cuts[i]>>x&1) for x in range(256)]
 for x in N:
  for a in N:
   if B(x,a):
    assert sigs[x]^sigs[x^a]==sigs[a]
  for y in range(1,x):
   assert (sigs[x]^sigs[y]).bit_count()==64-8*B(x,y)
 for i in opt:
  C=cuts[i]
  assert all((hot[a]&C).bit_count()==(64 if (C>>a&1) else 56) for a in N)
 # Construct actual native projections of the least separator of 128 and 228.
 choices=[i for i in opt if (sigs[128]^sigs[228])>>i&1]
 u=choices[0];C=cuts[u]
 singular=[(C>>a)&1 for a in N]
 lines=head+['case live = '+vec(expr(a) for a in N),'read one = '+vec([1]*255)]
 coords=[]
 for i in range(8):
  dual=next(d for d in N if all(B(d,1<<j)==int(i==j) for j in range(8)))
  lines+=['read x'+str(i)+' = compare('+expr(dual)+',live)'];coords.append('x'+str(i))
 terms=['one']+['change(x'+str(i)+',x'+str(j)+')' for i in range(8) for j in range(i) if B(1<<i,1<<j)]
 terms+=[coords[i] for i in range(8) if B(1<<i,u)]
 lines+=['read cut = '+reduce(lambda a,b:'other('+a+','+b+')',terms),'read required = '+vec(singular),
         'read diff = other(required,cut)','read z = other(one,one)','prove force(z,0,diff,0)',
         'prove derive('+vec(coords)+',required)','refute derive('+vec(coords[:-1])+',required)']
 call('Universal',lines)
 result=core('universal',[0]*255,singular,probes=[[B(x,1<<i) for x in N] for i in range(8)])
 assert result['repair']['minimum']==8
 # Reopen each single removed contact type: shortest actual routes from 128 to 228.
 def restore(a):
  par={128:[]};todo=[128]
  for x in todo:
   for b in N:
    if (b!=a and C>>b&1) or not hot[x]>>b&1:continue
    y=x^b
    if y not in par:par[y]=par[x]+[b];todo.append(y)
    if y==228:return par[y]
  return None
 assert restore(0)==None
 repairs={a:restore(a) for a in N if C>>a&1}
 assert all(h and h.count(a)==1 for a,h in repairs.items())
 # Reopen only the nine profiles of the mixed packing, dropping all link guards.
 D=list(map(int,open('mixed.txt').readline().split()))
 d={128:[]};todo=[128];par={128:0}
 for x in todo:
  for j,a in enumerate(D):
   y=flip(a,x)
   if y==x:continue
   w=par[x]^(1<<j)
   if y not in d:d[y]=d[x]+[a];todo.append(y);par[y]=w
   assert par[y]==w
 assert len(d)==255 and par[237]==511 and len(d[237])==9
 assert rank([sum((h>>a&1)<<j for j,a in enumerate(D)) for h in [hot[1<<i] for i in range(8)]+[h0]])==9
 save('cuts.json',dict(dimension=255-rk,minimum=119,refinements=opt,separators=choices,chosen=u,
  restored=repairs,alphabet=D,forced=d[237],parities=par,start=128,end=228))
 print('rank',rk,'all 32640 directed edges, 32385 pairs, 120 optimal sets, separator',u,
       'restoration lengths',Counter(map(len,repairs.values())),'nine',d[237])
if __name__=='__main__':main()
