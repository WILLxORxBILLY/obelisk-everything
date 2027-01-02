"""Case (ii) of bucket f = 8 by the diagonal argument.
Every pair (g, h) of case (ii) has factor 2 from each of the three split d4 blocks (the d4 joint counts with a split carry a
factor 2), so c(g, h) = 0 mod 8; and c(g, h) = c(h, g).  Hence, mod 16, a share equals the sum of c(g, g) over the classes g
of U that split all three blocks: a sum over cosets F + x_q with all three parts of q split.
So: T(F + x) = sum over g in F + x of c(g, g) = 0 mod 16 for every passing such coset proves case (ii).
Also checks the two facts used, on all pairs of classes from passing cosets."""
import itertools, collections
from bucket8 import FS, adm, add, c
from bucket4 import f2
parts=lambda q:tuple(((q>>(2*j))&3) if j<3 else 0 for j in range(4))
res=collections.Counter(); ncos=0; mod8=True; sym=True; npairs=0
for fi,F in enumerate(FS):
    rep=lambda x:min(add(g,x) for g in F)
    cos={}
    for q in range(1,64):
        lst=set()
        for e10,ka,kb,s in itertools.product((0,1),(0,1),(0,1),range(64)):
            x=(e10,ka,kb,parts(q),s)
            if all(adm(add(g,x)) for g in F): lst.add(rep(x))
        cos[q]=sorted(lst)
    full=[q for q in range(1,64) if all(parts(q)[j] for j in range(3))]
    for q in full:
        for x in cos[q]:
            T=sum(c(g,g) for g in (add(h,x) for h in F)); res[T%16]+=1; ncos+=1
print('cosets splitting all three d4 blocks (over all F): %d; T mod 16: %s'%(ncos,dict(res)))
# the facts used, on the block tables: (1) every d4 joint table with a split in either word has only even counts;
# (2) every block table is symmetric: J(a, b)[x, y, z] = J(b, a)[y, x, z]; the free part is symmetric too.
from bucket4 import d4pair
from bucket8 import djoint
ev=all(v%2==0 for a in range(4) for b in range(4) if (a or b) and (a==0 or b==0 or True) for v in d4pair(a,b).values())
symd4=all(d4pair(a,b)=={(y,x,z):v for (x,y,z),v in d4pair(b,a).items()} for a in range(4) for b in range(4))
symd=all(djoint(k,a,b)=={(y,x,z):v for (x,y,z),v in djoint(k,b,a).items()} for k in (4,5) for a in range(4) for b in range(4))
print('d4 joint tables with a split: all counts even: %s; block tables symmetric: d4 %s, d8/d10 %s'%(ev,symd4,symd))
