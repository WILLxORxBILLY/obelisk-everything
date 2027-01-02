"""Ask native covers for the strict refinement layers. No supplied q or temporal labels."""
from swap import *
spec=json.loads((data/'swaps.json').read_text())
R=spec['rows'];g=[R[e]for e in E]
def discover(order,tag):
 h=head(g)+['case U = '+vec(f'a{i}' for i in range(256))]
 h+=[f'read q{i} = compare(a{i},U)'for i in range(256)]
 qs=[];slots=[]
 for d in range(1,9):
  for x in X:
   qs.append(f'covers({vec("q"+str(y) for y in order[:d])},q{x})')
   slots.append((d,x))
 js=run(tag+'Ask',h+['prove '+q for q in qs],2)
 assert len(js)==len(qs)
 bits=[j['satisfied'] for j in js]
 layers=[[]for y in order];seen=set();tests=[]
 for (d,x),yes in zip(slots,bits):
  assert yes==all(not (x&z)for z in E if z not in order[:d])
  if yes and x not in seen:
   layers[d-1].append(x);seen.add(x)
   tests += [(True,f'derive({vec("q"+str(y)for y in order[:d])},q{x})')]
   if d==1:tests.append((False,f'covers([q0],q{x})'))
 assert [len(a)for a in layers]==[1,2,4,8,16,32,64,128]
 checks(tag,h,list(zip(bits,qs))+tests)
 return layers
def main():
 # Names are two chosen chains for testing, not claims of a preferred order.
 a=discover(E,'Forward');b=discover(E[::-1],'Backward')
 assert set(a[0])!=set(b[0])
 z=json.loads((data/'rings.json').read_text())[-1]
 n=z['n'];assert n==13
 # Windows in a long path embedded in an odd cycle. Use only a proper interval.
 h=['model Window { port '+vec('p'+str(i)for i in range(n))+' compare = '+
    vec((1<<((i-1)%n))|(1<<((i+1)%n))for i in range(n))+' }',
   'case U = [other(p0,p0),'+','.join('p'+str(i)for i in range(n))+']']
 h+=[f'read r{i} = compare(p{i},U)'for i in range(n)]
 checks('Strict',h,[(False,f'covers({vec("r"+str(i)for i in range(1,j))},r{j})')for j in range(2,11)])
 save('layers',dict(forward=a,backward=b))
 print('Force-order layers',list(map(len,a)),a[0],b[0])
if __name__=='__main__':main()
