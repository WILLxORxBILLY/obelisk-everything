"""F12. Extension of a retained three-space. Generate all answers from the forms."""
from itertools import combinations,product
from collections import Counter
from bridge import write,run,save
def parity(x):return x.bit_count()%2
R=range(8)
def quad(k,x):
 return parity((k&7)&x)^parity((k>>3)&((x&1)*(x>>1)|((x&2)*(x&4)>>1)))
def polar(k,x,y):return quad(k,x^y)^quad(k,x)^quad(k,y)
def alt(g,x,y):return polar(g*8,x,y)
# Coefficient order x0,x1,x2,x0x1,x0x2,x1x2.
def compute(k,g):
 q=[quad(k,x) for x in R]
 G=[[alt(g,x,y)for y in R]for x in R]
 if any(not (q[x] or q[y] or q[x^y] or G[x][y])for x,y in combinations(range(1,8),2)):return
 C=[(x,y)for x,y in combinations(R,2) if not q[x^y]]
 allowed=[]
 for u in range(128):
  b,s,t=u&7,(u>>3)&7,u>>6
  z=[t^q[x]^parity(b&x) for x in R]
  if all(z[x] or z[y] or (G[x][y]^parity((x^y)&s))for x,y in C):allowed.append(u)
 rows=sorted({u&63 for u in allowed})
 def first():
  for m in (1,2):
   for a in combinations(range(1,64),m):
    if all(any(parity(y&w)for w in a)for y in rows):return list(a)
  raise ValueError('unseparated extension')
 return dict(k=k,g=g,values=q,allowed=allowed,rows=rows,pins=first())
# Relabel the three axes to give compact native fixtures.
def basis():
 for a,b,c in product(range(1,8),repeat=3):
  v=[0,a,b,a^b,c,c^a,c^b,c^a^b]
  if len(set(v))==8:yield v
def trans(k,g,v):
 e=[v[1],v[2],v[4]]
 Q=sum(quad(k,x)<<i for i,x in enumerate(e))+sum(polar(k,x,y)<<(i+3) for i,(x,y) in enumerate(combinations(e,2)))
 return Q,sum(alt(g,x,y)<<i for i,(x,y) in enumerate(combinations(e,2)))
def arr(z):return '['+','.join(map(str,z))+']'
def native(w):
 rows=[0]+w['rows'];L=len(rows)
 n='Flags'+str(8*w['k']+w['g'])
 text=[f'model {n} {{ case {L} }}','read outside = '+arr([0]+[1]*(L-1))]
 text+=['read col'+str(i)+' = '+arr((u>>i)&1 for u in rows) for i in range(6)]
 def term(ls):
  return ls[0] if len(ls)==1 else 'other('+ls[0]+','+term(ls[1:])+')'
 for m in range(1,64):text+=['read p'+str(m)+' = '+term(['col'+str(i)for i in range(6)if (m>>i)&1])]
 for m in range(1,64):
  ok=all(parity(i&m) for i in rows[1:])
  text.append(('prove' if ok else 'refute')+f' covers(p{m},outside)')
  text.append('prove force(p'+str(m)+',0,outside,'+('0' if ok else '"free"')+')')
 if len(w['pins'])==2:
  text.append('prove covers('+arr('p'+str(i)for i in w['pins'])+',outside)')
 content='\n'.join(text)+'\n'
 save(n+'.obl',content)
 return run(n,content)[1]
def main():
 D={}
 for k,g in product(range(64),R):
  w=compute(k,g)
  if w:D[k,g]=w
 assert len(D)==350
 reps=[]
 for key,w in D.items():
  if 'id'in w:continue
  orb={trans(*key,v)for v in basis()};i=len(reps)
  for key2 in orb:
   w2=D[key2];assert len(w2['pins'])==len(w['pins']) and len(w['allowed'])==len(w2['allowed'])
   assert 'id' not in w2
   w2['id']=i
  reps.append({**w,'copies':len(orb),'native':native(w)})
 print('Admissible forms',len(D),'pin counts',Counter(len(x['pins'])for x in D.values()),'orbits',len(reps))
 write('extension',dict(reps=reps,tables=list(D.values())))
if __name__=='__main__':main()
