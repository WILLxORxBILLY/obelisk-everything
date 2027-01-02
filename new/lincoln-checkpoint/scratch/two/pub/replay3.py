# separate check of "each promise by itself", with code that shares nothing with the Lean: one x and one y; do all acts up to a depth, but leave one act e out; every act that was ready, but for e, is done.
from itertools import product
def kind(a): return {'x':1,'y':2}[a] if isinstance(a,str) else kind(a[0])^kind(a[1])
def depth(a): return 0 if isinstance(a,str) else 1+max(depth(a[0]),depth(a[1]))
other=lambda a,b: kind(a)!=kind(b) and kind(a) and kind(b)
def has(a,e): return not isinstance(a,str) and (a==e or has(a[0],e) or has(a[1],e))
def rounds(D,skip=None):
    T=['x','y']; done=set()
    for _ in range(D):
        R=[(a,b) for a,b in product(T,T) if other(a,b) and (a,b) not in done and (a,b)!=skip]
        for r in R: done.add(r); T.append(r)
    return T,done
T,full=rounds(3); n=0
for e in sorted(full,key=lambda e:(depth(e),str(e))):
    if depth(e)>2: continue
    U,done=rounds(3,skip=e); left=[(a,b) for a,b in product(U,U) if other(a,b) and (a,b) not in done and max(depth(a),depth(b))<3]
    assert left==[e] and not any(has(t,e) for t in U) and done=={a for a in full if not has(a,e)}; n+=1
print(f'acts up to three deep: {len(full)}; of the {n} up to two deep each was left out alone: it stayed ready, and all others that were ready and less than three deep got done')
