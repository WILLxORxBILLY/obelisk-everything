"""The swap rule at stage 1.  N = ordered triples of weight-4 words with one place in each Venn region (class (2,2,2,1)).
Per block: d_2k has none (its words overlap in even sizes), e7 and e8 have some.  Claim: for every hidden pair,
c = (N(first) - N(second)) / (N(e8+e8) - N(d16)) = (difference in e8 blocks)/2 + (difference in e7 blocks)/16.
Checked on all 525 hidden pairs.  Then: which c pass the content test (1344 c a whole number)?"""
import itertools, collections, io, contextlib
from fractions import Fraction as F
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import blocks as bl
from partA import is_swap
from multiple import multiple
K=(2,2,2,1)
for nm in sorted(bl.B,key=lambda s:(len(s),s)): 
    n=bl.B[nm][2].get(K,0)
    if n or nm in ('d4','d16','d24'): print('   block %-4s: triples with one place in each region: %d'%(nm,n))
N8=bl.B['e8'][2].get(K,0); N7=bl.B['e7'][2].get(K,0); TWK=2*N8
ok=0; tot=0; rows=collections.Counter()
for (A,P2),mem in bl.allu.items():
    reps=[]
    for blocks,cl in mem:
        if all(cl!=r[1] for r in reps): reps.append((blocks,cl))
    for (b1,c1),(b2,c2) in itertools.combinations(reps,2):
        if not bl.same_S(c1,c2): continue
        c=multiple(c1,c2); ce=collections.Counter(b1); cf=collections.Counter(b2)
        rule=F(ce['e8']-cf['e8'],2)+F(ce['e7']-cf['e7'],16); tot+=1; ok+=(rule==c)
        if c<0: c=-c
        rows[(is_swap(b1,b2),c,ce['e7']!=cf['e7'],(1344*c).denominator==1)]+=1
print('hidden pairs where c = (e8 difference)/2 + (e7 difference)/16: %d of %d'%(ok,tot))
for (sw,c,e7,g),n in sorted(rows.items(),key=lambda x:(not x[0][0],x[0][1])): print('   %-9s c = %-4s  e7 counts differ: %-5s  1344 c whole: %-5s  pairs: %d'%('swap' if sw else 'non-swap',c,e7,g,n))
