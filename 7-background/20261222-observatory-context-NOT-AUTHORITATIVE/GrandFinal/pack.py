"""Compile mixed-radix packing into unmodified binary gates on attained joint answer IDs."""
from native import *
import random
def compile_pack():
 rng=random.Random(85)
 samples=[[0]*62,[width(Q[i])-1 for i in Q]]+[[rng.randrange(width(Q[i])) for i in Q] for _ in range(63)]
 n=len(samples)
 code=['model Progressive { case '+array(['p'+str(a)for a in range(n)])+' }',kernel.col('oneBit',[1]*n),'read blank = other(oneBit,oneBit)']
 O,I='blank','oneBit'
 def bits(x,n):return [I if x>>j&1 else O for j in range(n)]
 memo={}
 def gate(op,a,b):
  if a>b:a,b=b,a
  if a==O or b==O:return O if op=='change'else b if a==O else a
  if a==b:return a if op=='change' else O
  if op=='change' and I in (a,b):return b if a==I else a
  if (op,a,b) not in memo:
   k='g'+str(len(memo));code.append(f'read {k} = {op}({a},{b})');memo[op,a,b]=k
  return memo[op,a,b]
 def xor(a,b):return gate('other',a,b)
 def mul(a,b):return gate('change',a,b)
 def add(x,y):
  z=[];carry=O
  for a,b in zip(x,y):
   h=xor(a,b);z.append(xor(h,carry));carry=xor(mul(a,b),mul(h,carry))
  return z
 def digit(x,k,d):
  y=d+[O]*(len(x)-len(d))
  for b in range(k.bit_length()):
   if k>>b&1:y=add(y,([O]*b+x)[:len(x)])
  return y
 inp={}
 for i in Q:
  col=[s[i-1] for s in samples];inp[i]=[]
  for b in range((width(Q[i])-1).bit_length()):
   name=f'd{i}b{b}';inp[i].append(name);code.append(kernel.col(name,[x>>b&1 for x in col]))
 # map active answers to 10-bit page number and two two-bit suffixes, via shared binary decisions
 wires=sum([inp[i] for i in active],[])
 def word(x):return sum([bits(u,len(inp[i]))for u,i in zip(x,active)],[])
 def tree(rows,j):
  if len({v for k,v in rows})==1:return bits(rows[0][1],14)
  low=[r for r in rows if r[0][j]==O];hi=[r for r in rows if r[0][j]==I]
  if not low or not hi:return tree(rows,j+1)
  a,b=tree(low,j+1),tree(hi,j+1)
  return [xor(c,mul(wires[j],xor(c,d))) for c,d in zip(a,b)]
 activebits=tree([(word(x),v)for x,v in table.items()],0)
 prefix=[O]*98
 for i in rest:prefix=digit(prefix,width(Q[i]),inp[i])
 full=activebits[:4]+digit(prefix,len(pages),activebits[4:])
 for j,name in enumerate(full):
  code.append(f'read out{j} = {name}')
 for j in range(102):
  code.extend([kernel.col(f'expect{j}',[encode(s)>>j&1 for s in samples]),f'prove force(oneBit,1,other(out{j},expect{j}),0)'])
 result=run(code,'Progressive')
 print(result)
 Path('pack.json').write_text(json.dumps(dict(samples=n,**result),indent=1))
if __name__=='__main__':compile_pack()
