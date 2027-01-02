from orders import *
def form(x,y):
 return sum((r&y).bit_count() for i,r in enumerate(g)if x>>i&1)%2
def pairing(cols):
 return [sum(form(a,b)<<j for j,b in enumerate(cols))for a in cols]
def test_bank(tag,columns,expected):
 h=head(g)+['case result = '+vec(columns)]
 tests=[(True,equal(t,term(z))) for t,z in zip(columns,expected)]
 for i,t in enumerate(columns):
  h+=['read r'+str(i)+' = '+vec((pairing(expected)[i]>>k)&1 for k in V)]
  tests.append((True,f'force(zero,0,other(compare({t},result),r{i}),0)'))
 checks(tag,h,tests)
def main():
 for name,k in [('Adjacency',2),('Antipode',8)]:
  order=json.loads((data/'orders.json').read_text())['examples'][str(k)]
  def execute(i):
   x=f'p{i}'
   for t in order:
    a,b=edges[t];x=f'turn(other(p{a},p{b}),{x})'
   return x
  test_bank(name,list(map(execute,V)),K[k])
 # Simultaneous addition of increments from EVERY native global turn.
 simultaneous=[];local=[];individual=[]
 for j in V:
  x=f'p{j}';delta=[];touch=[];actors=[]
  for a,b in edges:
   s=add(f'p{a}',f'p{b}')
   diff=add(f'turn({s},{x})',x);delta.append(diff)
   if j in (a,b):
    touch.append(diff)
    actors.append(add(f'turn(p{a^b^j},{x})',x))
  simultaneous.append(add(x,*delta));local.append(add(x,*touch));individual.append(add(x,*actors))
 expected=bytes(reduce(xor,[m[j]^I[j] for m in maps],I[j]) for j in V)
 assert expected==K[2] and prod(expected,expected)==I
 test_bank('All',simultaneous,expected);test_bank('Touch',local,expected)
 W=kernel(3)
 assert prod(W,W)==bytes(8) and not any(pairing(W))
 test_bank('Actors',individual,W)
 census=[]
 for k in range(16):
  x=kernel(k);odd=weight(k)%2
  assert prod(x,x)==(I if odd else bytes(8))
  assert pairing(x)==(g if odd else [0]*8)
  census.append(dict(shells=k,columns=list(x),rank=(len(set(extend(x))).bit_length()-1),table=pairing(x)))
 save('shells',census)
 # Actual 3-direction aggregate repeated. No counter is attached.
 h=head(g)
 h+=['case on = '+vec(map(term,K[2])),'case off = '+vec(map(term,I))]
 tests=[]
 for j in V:
  y=add(*(term(K[2][i])for i in V if g[j]>>i&1))
  tests.extend([(False,equal(term(K[2][j]),term(I[j]))),(True,equal(y,term(I[j])))])
 checks('RoundTrip',h,tests)
 print('Aggregate and serial representatives verified. Eight odd shells preserve, eight even shells extinguish internal contacts.')
if __name__=='__main__':main()
