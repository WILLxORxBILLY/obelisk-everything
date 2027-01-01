from variants import *
def letters(w):return ''.join('ABCDE'[i]for i in w)
def possibilities(i):
 return [s for s in g.all if all(B(s,my(x))==p[x]for x,j in orig if i==j)]
def basis(i):
 V=[v^100 for v in possibilities(i)]
 b=[];D=[0]
 for v in V:
  if v not in D:b.append(v);D += [v^d for d in D]
 assert set(D)==set(V)and len(b)==4
 return b
def ans(mask):
 return tuple(100^add(d for j,d in enumerate(basis(i))if mask>>(4*i+j)&1) for i in range(4))
def columns():
 # one scenario per bit
 N=1<<16;full=(1<<N)-1
 variable=[full//((1<<(1<<j))+1)<<(1<<j) for j in range(16)]
 def fix(a):return [full*((a>>j)&1) for j in range(8)]
 def dot(x,y):return add(i&j for i,j in zip(x,y))
 def xor(x,y):return [i^j for i,j in zip(x,y)]
 def bi(x,y):return add(x[i]&y[j] for i in range(8) for j in range(8)if f(1<<i,1<<j))
 def beta(x,y):return bi(x,y)^bi(y,x)
 masks={'all':full,'J':full,'unit':full,'both':full}
 delta=[]
 for i in range(4):
  d=[add(variable[i*4+j]for j,t in enumerate(basis(i)) if t>>k&1)for k in range(8)]
  delta.append(d)
  s=xor(d,fix(100));masks['J']&=full^beta(s,fix(z));masks['unit']&=full^bi(s,s)
 masks['both']=masks['unit']&masks['J']
 # U'_i = g_delta U_i up to a constant sign. Identical multiplicities cancel it.
 drift={(): (fix(0),0)}
 for w in words:
  for k,i in enumerate(w):
   if w[:k+1]in drift:continue
   a,b=drift[w[:k]]
   if i!=4:
    h=H[i];u=fix(h^z);hit=beta(a,u)
    b^=beta(fix(100),a)^(hit&(bi(a,u)^(f(h,z)*full)))
    a=xor(a,[t&hit for t in u])
    b^=bi(delta[i],a);a=xor(a,delta[i])
   drift[w[:k+1]]=a,b
 base=group(gate());L=sorted(words)
 def mat(w):
  Y=[]
  for e in g.E:
   for i in w:
    if i!=4:e=T(H[i]^z,e)
   Y.append(e)
  return tuple(Y)
 assert len({mat(w)for w in L})==len({proj(base[w])for w in L})==6
 rows=[];rows2={}
 for w,v in itertools.combinations(L,2):
  if proj(base[w])!=proj(base[v]):continue
  x,y=drift[w];u,b=drift[v];neq=reduce(int.__or__,xor(x,u),0)
  s=(y^b^(full if base[w]!=base[v]else 0))
  if neq:print('nonconstant',w,v,neq.bit_count());raise AssertionError
  rows.append((letters(w),letters(v),s))
  rows2.setdefault(s&~(full*(s&1)),[]).append(len(rows)-1)
 print('all flags',len(rows),len(rows2))
 groups={full:[]}
 for a,b,s in rows:
  if not s or s==full:continue
  if s&1:s^=full
  if s in [x[0]for x in groups.values() if x]:continue
  if len(groups)>1000:break
  groups={k&f0:v+[s]for k,v in groups.items()for f0 in [s,full^s]if k&f0}
 from collections import Counter
 for k,m in masks.items():
  print(k,m.bit_count(),len([1 for r in groups if r&m]),Counter((s&m).bit_count() for a,b,s in rows))
 print('polys')
 for s in rows2:
  if not s:continue
  x=[(s>>(1<<i))&1 for i in range(16)]
  print("Orientation-dependent family representative multiplicity",len(rows2[s]))
 return rows,masks
if __name__=='__main__':
 rows,masks=columns()
 s=next(s for _,_,s in rows if s.bit_count()==30720)
 G=0
 lookup=[]
 for i in range(4):
  lookup.append([add(a for j,a in enumerate(basis(i))if k>>j&1) for k in range(16)])
 for n in range(65536):
  r=[lookup[i][(n>>(4*i))&15]for i in range(4)]
  a,b,c,d=[e^B(e,H[(i+1)%4]^z)*(H[i]^z)for i,e in enumerate(r)]
  G|=B(a^c,b^d)<<n
 assert s==G and all(t in [0,G,(1<<65536)-1,((1<<65536)-1)^G]for _,_,t in rows)
 print('Independent bit-parallel phase check passed.')
