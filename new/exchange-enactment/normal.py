"""Learn the binary profile operations from two independent test pairs."""
from acquire import *
ops=['other','turn','produce']
def table():
 h=head([2,1,8,4,32,16,128,64])
 for i in range(4):h.append(f'case dual{i} = [p{i^1}]')
 qs=[];keys=[]
 for b,j in enumerate([2,1]):
  names=['other(p0,p0)','p0',f'p{j}',f'other(p0,p{j})']
  for op,i,k in product(ops,range(4),range(4)):
   keys.append((b,op,i,k))
   for r in (0,j):
    qs.append(f'force(nil,0,compare({op}({names[i]},{names[k]}),dual{r}),1)')
 ans=run('AskGates',h+['prove '+q for q in qs],2)
 bits=[int(r['satisfied'])for r in ans];assert len(bits)==len(qs)
 checks('Gates',h,list(zip(bits,qs)))
 t={}
 for n,key in enumerate(keys):
  b,op,i,k=key
  z=t[key]=bits[2*n]+2*bits[2*n+1]
  hot=b and i and k and i!=k
  assert z=={'other':i^k,'turn':i^k if hot else k,'produce':i^k if hot else 0}[op]
 return t
def search(t,menu):
 # Code 4*c+h, bank as a set of previously built functions. Constants free.
 start=(0,5,10);front={start:[]};best={k:[] for k in start}
 while front and len(best)<16:
  new={}
  for bank,plan in front.items():
   for op,i,j in product(menu,bank,bank):
    k=4*t[0,op,i//4,j//4]+t[1,op,i%4,j%4]
    if k in bank:continue
    path=plan+[[op,i,j,k]]
    best.setdefault(k,path)
    new.setdefault(tuple(sorted(bank+(k,))),path)
  front=new
 return best
def main():
 t=table();book={}
 for n in (1,2,3):
  for menu in combinations(ops,n):
   best=search(t,menu)
   print(menu,[len(best[i]) if i in best else '-' for i in range(16)])
   book[' '.join(menu)]=best
 assert len(book['other produce'][11])==3 and len(book['other turn'][3])==3
 assert len(book['other produce'])==len(book['other turn'])==16
 save('cost',book)
 # Replay both explicit rewrites on every ordered pair from the two spans.
 h=head([2,1,8,4,32,16,128,64]);tests=[]
 for j in (2,1):
  terms=['other(p0,p0)','p0',f'p{j}',f'other(p0,p{j})']
  for a,x in product(terms,repeat=2):
   tests.extend([(True,eq(f'turn({a},{x})',f'other({x},produce({x},other({a},{x})))')),
    (True,eq(f'produce({a},{x})',f'other({x},turn(other({a},{x}),{x}))'))])
 tests.append((False,eq('produce(p0,p2)','turn(p0,p2)')))
 checks('Rewrite',h,tests)
 # A sign can distinguish reversed factors. Can it report an issue bit?
 h=['model Signed { case 4 }','read order = [0,1,0,1]','read issued = [0,0,1,1]',
    'word f = enact(word("X"),word("Z"))','word g = enact(word("Z"),word("X"))',
    'read phase = [enact(f,"sign"),enact(g,"sign"),enact(f,"sign"),enact(g,"sign")]']
 checks('Signed',h,[(True,'derive([phase],order)'),(False,'covers([order,phase],issued)')])
if __name__=='__main__':main()
