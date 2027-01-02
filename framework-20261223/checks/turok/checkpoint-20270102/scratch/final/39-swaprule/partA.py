"""A. Every pair of block combinations (length up to 48) with equal (A4, P2) whose signed three-word counts are equal:
is it a twins swap (e8 + e8 exchanged for d16, k times)?  For those that are not: the class difference, in the hidden direction."""
import itertools, collections, sympy as sp, io, contextlib
buf=io.StringIO()
with contextlib.redirect_stdout(buf): import blocks as bl
def is_swap(b1,b2):
    d1=collections.Counter(b1)-collections.Counter(b2); d2=collections.Counter(b2)-collections.Counter(b1)
    for x,y in ((d1,d2),(d2,d1)):
        if set(x)<={'e8'} and set(y)<={'d16'} and x.get('e8',0)==2*y.get('d16',0) and y.get('d16',0)>0: return True
    return False
if __name__=='__main__':
    hidden=0; swap=0; other=[]
    for (A,P2),mem in bl.allu.items():
        reps=[]
        for blocks,cl in mem:
            if all(cl!=r[1] for r in reps): reps.append((blocks,cl))
        for (b1,c1),(b2,c2) in itertools.combinations(reps,2):
            if bl.same_S(c1,c2):
                hidden+=1
                if is_swap(b1,b2): swap+=1
                else: other.append((A,P2,'+'.join(b1),'+'.join(b2)))
    print('block combinations up to length 48: hidden pairs %d, twins swaps %d, not swaps %d'%(hidden,swap,len(other)))
    for x in other[:10]: print('   A4=%d P2=%d: %s  vs  %s'%x)
