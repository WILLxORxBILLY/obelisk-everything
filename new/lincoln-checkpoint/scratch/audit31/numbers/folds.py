# Second road. The world of three in a loop: A = [B, C], B = [C, A], C = [A, B], and all that is made of them. Things as nested pairs; [B, C] is A itself, and so on.
import sys
from functools import lru_cache
K={'A':1,'B':2,'C':3}; ring={('B','C'):'A',('C','A'):'B',('A','B'):'C'}
@lru_cache(None)
def kind(t): return K[t] if isinstance(t,str) else kind(t[0])^kind(t[1])
mk=lambda u,v: ring.get((u,v),(u,v))
def folds(a,d,depth):
    # all written-out makings of x and y up to this depth; do two of them give one thing here?
    lev=[('x',a,1),('y',d,2)]; seen={a:'x',d:'y'}
    for _ in range(depth):
        new=[]
        for (s,u,k) in lev:
            for (t,v,l) in lev:
                if k!=l: new.append(((s,t),mk(u,v),k^l))
        names={s for s,_,_ in lev}
        for s,c,k in new:
            if s in names: continue
            if c in seen and seen[c]!=s: return s,seen[c]
            if c not in seen: seen[c]=s; lev.append((s,c,k)); names.add(s)
        if len(lev)>1500: break
    return None
sh=lambda t: t if isinstance(t,str) else '['+sh(t[0])+','+sh(t[1])+']'
print('a = A, going up from c = B: b0 = B, b(n+1) = [A, bn]')
b='B'
for n in range(7):
    f=folds('A',b,3); print(' b%d = %s: %s'%(n,sh(b),'folds: '+sh(f[0])+' = '+sh(f[1]) if f else 'no fold among all makings up to 3 deep')); b=mk('A',b)
