from gate import *
def test(masks=(2,8),b=6,limit=0,when=0):
 def bits(f):return sum(f(w)<<i for i,w in enumerate(W))
 all1=(1<<44)-1
 known={k:bits(lambda w:w['g'][k]in [135,132])for k in range(1,8)}
 Q=[(k,r,bits(lambda w:(r&w['mask'][k]).bit_count()%2))for k in range(1,8)for r in (1,2,4,8,9)]
 @lru_cache(None)
 def t(g,p,b,m):
  if g.bit_count()==1:return ()if len(m)<=b else None
  if g.bit_count()>1<<b:return None
  for k,r,q in Q:
   if k<p:continue
   h=q&g
   if not h or h==g:continue
   n=list(m)
   if k%2 and r in n and (not limit or r==9 or g&known[k]==g):n.remove(r)
   if r==9 and k%2 and len(n)==len(m):continue
   if when and k<when and len(n)<len(m):
    if r==9:continue
    n=list(m)
   a=t(h,k,b-1,tuple(n))
   if a==None:continue
   z=t(g-h,k,b-1,tuple(n))
   if z!=None:return ((k,r),a,z)
 x=t(all1,1,b,masks)
 print(masks,b,limit,when,x!=None)
 return x
def history(tree,w,orig,tag,z,m):
 r=roster(O[tag] if orig else L[1+5*tag]['final'],z)
 u=0 if orig else 1
 path=[]
 while tree:
    (k,t),yes,no=tree; g=w['g'][k]^(z*(k%2))
    if t==9:
        if k%2:
            assert t in m
            m.remove(t)
        bit=B(g,16)^((k%2)*B(z,16))
    elif k%2 and t in m:
        m.remove(t)
        bit=B(g,r[u])^B(z,r[u])^B(128,r[u])
        expected=[1<<i for i,h in enumerate(H[:4]) if B(r[u],h)]
        if len(expected)==3:bit^=1
        assert t in expected if len(expected)==1 else t not in expected
    else:
        j=t.bit_length()-1
        bit=B(g,H[j]^z)^(k%2)^int(j in (0,2))
    assert bit==(w['mask'][k]&t).bit_count()%2
    path.append((k,t,bit))
    tree=yes if bit else no
 return path
panel=[(1,1),(2,8),(3,2),(4,1),(4,4),(5,2),(6,8),(7,1)]
def fixed(w,orig,tag,z):
 r=roster(O[tag] if orig else L[1+5*tag]['final'],z)
 # swap B,D if the available mask is D
 swap=tag^int(not orig)
 path=[]
 for k,t in panel:
    if swap and t in [2,8]:t=16//t
    g=w['g'][k]^(z*(k%2))
    if k==1:bit=B(g,16)^B(z,16)
    elif k==3:
        a=r[int(not orig)]
        bit=B(g,a)^B(z,a)^B(128,a)^(int(not tag))
    else:
        j=t.bit_length()-1
        bit=B(g,H[j]^z)^(k%2)^int(j in (0,2))
    assert bit==(w['mask'][k]&t).bit_count()%2
    path.append(bit)
 return tuple(path)
def run():
 T={str(a):test((a,9),6)for a in [2,8]}
 T['hidden']=test((9,),6,0,5)
 T['pure']=test((),6)
 for orig,tag,z in it.product([0,1],[0,1],Z0):
    a=2 if orig!=tag else 8
    for key in [str(a),'hidden','pure']:
        m=[a,9] if key==str(a)else[9]if key=='hidden'else[]
        seen=set()
        for w in W:
            masks=m.copy()
            path=history(T[key],w,orig,tag,z,masks)
            assert len(path)+len(masks)<=6
            seen.add(tuple(t[2]for t in path))
        assert len(seen)==44
    assert len(set(fixed(w,orig,tag,z)for w in W))==44
 save('trees',T)
if __name__=='__main__':run()
