from gen import *
two=[('u','v',1),('v','u',1)]; A={}
def L(name,items,made,facts,**k): l=Lem(name,items.split(),[tuple(m.split()) for m in made],facts,**k); A[name]=l; l.txt=l.lean(); return l
L('a1','u v',['c u v'],two+[('c','u',0)]); L('a2','u v',['c u v'],two+[('c','v',0)])
L('a3','u v',['c u v','d c u'],two+[('u','c',0),('d','c',0)]); L('a4','u v',['c u v','d c u','e d c'],two+[('u','c',0)])
L('a5','u v',['c u v'],two+[('u','c',1),('v','c',0)])
for n,x,b in (('a6','t01',1),('a7','t10',1),('a8','t11',0),('a9','s01',1),('a10','s10',1),('a11','s11',0)): L(n,'u v',['c u v'],two+[('u','c',1),('v','c',1),(x,'c',1-b)])
L('b2','u v w',['c u v','d u c','e c w'],two+[('u','w',0),('v','w',0),('c','w',1)],both=['c','d'])
try: L('b3a','u v w',['e w u'],[('w','u',1),('u','w',0),('w','e',0)]); print("b3a from e alone")
except Exception: L('b3a','u v w',['e w u','c u v'],two+[('w','u',1),('u','w',0),('w','e',0)],both=['c'],sums=['c']); print("b3a with c")
L('b3','u v w',['e w u','c u v','f w e'],two+[('w','u',1),('u','w',0)],both=['c'],sums=['c'])
L('b4','u v w',['e u w','c u v','d u c'],two+[('w','u',0),('u','w',1)],both=['c'],sums=['c'])
L('b5','u v x y',['g y x','c u v','d u c'],two+[('y','x',1),('x','y',0)]+[(a,b,0) for a in 'uv' for b in 'xy']+[(b,a,0) for a in 'uv' for b in 'xy'],both=['c'],sums=['c'])
open('bash.txt','w').write("\n".join(l.txt for l in A.values())+"\n")
for n,l in A.items(): print(n,"lines",l.txt.count("\n"),"vars",len(l.uv),"eqs",len(l.ue))
import pickle; pickle.dump({n:(l.call(),l.ue) for n,l in A.items()},open('calls.pkl','wb'))
for n,l in A.items(): print("  ",n,l.call()[:420])
