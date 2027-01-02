"""For every hidden block pair (same A4 and P2, different weight-4 triple counts, same signed counts; unions of blocks up to
total length 48): the exact multiple c with  counts(first) - counts(second) = c * (counts(e8+e8) - counts(d16)).
A twins swap (replace e8+e8 by d16, k times) gives c = k.  Which multiples do the non-swaps give?"""
import itertools, collections, io, contextlib
from fractions import Fraction as F
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import blocks as bl
from partA import is_swap
tw1=bl.union([bl.B['e8'],bl.B['e8']])[2]; tw2=bl.union([bl.B['d16']])[2]
keys=sorted(set(tw1)|set(tw2)); TW={k:tw1.get(k,0)-tw2.get(k,0) for k in keys}
def multiple(c1,c2):
    ks=set(c1)|set(c2)|set(TW); r=None
    for k in ks:
        d=c1.get(k,0)-c2.get(k,0); t=TW.get(k,0)
        if t==0:
            if d!=0: return None
            continue
        q=F(d,t)
        if r is None: r=q
        elif q!=r: return None
    return r
if __name__=='__main__':
    out=collections.Counter(); non=[]
    for (A,P2),mem in bl.allu.items():
        reps=[]
        for blocks,cl in mem:
            if all(cl!=r[1] for r in reps): reps.append((blocks,cl))
        for (b1,c1),(b2,c2) in itertools.combinations(reps,2):
            if not bl.same_S(c1,c2): continue
            m=multiple(c1,c2); assert m is not None, (b1,b2)
            if m<0: b1,b2,m=b2,b1,-m
            sw=is_swap(b1,b2); out[(sw,m)]+=1
            if not sw: non.append((m,'+'.join(b1),'+'.join(b2)))
    print('hidden pairs: %d'%sum(out.values()))
    for (sw,m),n in sorted(out.items()): print('   %-9s multiple c = %-5s : %d pairs'%('swap' if sw else 'non-swap',m,n))
    print('the non-swaps (c, first, second):')
    for x in sorted(non): print('   c = %s:  %s  vs  %s'%x)
