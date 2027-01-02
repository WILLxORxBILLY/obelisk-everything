"""Solve for every binary reading compatible with positive production. No q input."""
from births import *
def pivots(rows):
 p={}
 for v in rows:
  while v:
   i=v.bit_length()-1
   if i not in p:
    p[i]=v;break
   v^=p[i]
 return p
def dual(rows,n):
 p=pivots(rows);out=[]
 for k in range(n):
  if k in p:continue
  v=1<<k
  for i in sorted(p):v|=((p[i]&v).bit_count()%2)<<i
  assert all((v&r).bit_count()%2==0 for r in rows)
  out.append(v)
 return out
def table(A,tag):
 index={x:i for i,x in enumerate(A)}
 triples=[(x,y,x^y)for x,y in combinations(A,2)if hot(x,y)and x^y>y]
 assert all(c in index for a,b,c in triples)
 mat=[sum(1<<index[x]for x in t)for t in triples]
 allbits=dual(mat,len(A));hidden=dual(mat+[1<<index[x]for x in E],len(A))
 print(tag,'triangles',len(mat),'dimension',len(allbits),'hidden',len(hidden))
 assert len(allbits)==8+len(hidden)
 return triples,hidden
def main():
 b=json.loads((data/'births.json').read_text())
 assert not table(sorted(sum(b['original']['layers'],[])),'Port closure')[1]
 triples,hidden=table(list(X),'Full')
 f=[0]+[hidden[0]>>(x-1)&1 for x in X]
 assert len(hidden)==1 and [x for x in X if f[x]]==b['missing']
 cols=[x+256*f[x]for x in range(256)]
 order=sum(b['full']['layers'],[])
 def visible(seq,keys):
  p={};piv=[]
  for x in seq:
   v=keys[x]
   while v:
    i=v.bit_length()-1
    if i not in p:p[i]=v;piv.append(x);break
    v^=p[i]
  return piv
 assert visible(order,cols)==order[:9]
 assert visible(order,range(256))==order[:8]
 # A unique extra bit isolated by annihilation on the eight ports.
 labels=[f'p{i}'for i in range(8)]
 h=['model Readout { case 256 }']+['read '+k+' = '+vec(hot(x,a)for x in range(256))for k,a in zip(labels,E)]
 h+=['read extra = '+vec(f)]
 checks('Extra',h,[(True,f'derive({vec(labels)},extra)')]+[(False,f'covers({vec(u)},extra)') for u in combinations(labels,7)])
 # Cases are possible binary readers. Values on the nine source acts specify the reader.
 v=range(512);probe=lambda i:[(i&j).bit_count()%2 for j in v]
 rows=[probe(cols[a])for a in order[:9]]
 h=['model Readers { case 512 }','read which = '+vec(v)]
 labels=[f'k{i}'for i in range(9)]
 h+=['read '+k+' = '+vec(row) for k,row in zip(labels,rows)]
 checks('Readers',h,[(True,f'covers({vec(labels)},which)')]+[(False,f'covers({vec(z)},which)')for z in combinations(labels,8)])
 # Affirm every native comparison giving a triangle, and all hidden-bit identities.
 h=head(g);tests=[]
 for x in X:
  Y=[y for y in X if x<y and x^y>y and hot(x,y)]
  if not Y:continue
  h += [f'case c{x} = '+vec(f'a{y}'for y in Y),f'read u{x} = '+vec([0]*len(Y)),
        f'read i{x} = '+vec(f[x] for y in Y),f'read j{x} = '+vec(f[y]for y in Y),
        f'read k{x} = '+vec(f[x^y]for y in Y)]
  tests +=[(True,f'force(u{x},0,compare(a{x},c{x}),1)'),
   (True,f'force(u{x},0,other(other(i{x},j{x}),k{x}),0)')]
 checks('Parity',h,tests)
 save('witness',dict(extra=f,order=order,linear=visible(order,range(256)),augmented=visible(order,cols),triangles=len(triples)))
if __name__=='__main__':main()
