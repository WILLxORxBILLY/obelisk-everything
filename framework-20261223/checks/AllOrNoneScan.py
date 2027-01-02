"""All closes, or nothing does (CHAIN step 654). Agent-written, Jan 2, 2027. Proof: AllOrNone.lean.
1. Three steps. Let one row lead back, for each row with at most 3 of each step. Let it make no difference which way of a step is forth, and which step is which. What else leads back, and how many places are left?
2. The Ellis session's test on step 558: do neutral pairs write as well? A thing at two places at once, 4 links from each other, and a charge near by that is at one of two places. After how many rounds does the charge tell the two places apart (strength e = 3, as in step 558)? For single charges, and for pairs of a charge and its opposite, one link apart, in three directions and in a flat net."""
import itertools, math
import numpy as np
def places_left(row): # rows that lead back: all turns and mirrors of this one. How many places are left: the size of the block that they make (0: without end)
    G=sorted({tuple(s[i]*row[p[i]] for i in range(3)) for p in itertools.permutations(range(3)) for s in itertools.product((1,-1),repeat=3)}); M=[list(g) for g in G]; r=0; d=1
    for c in range(3): # whole-number elimination
        while True:
            P=[i for i in range(r,len(M)) if M[i][c]]
            if not P: return 0
            k=min(P,key=lambda i:abs(M[i][c])); M[r],M[k]=M[k],M[r]; done=True
            for i in range(r+1,len(M)):
                q=M[i][c]//M[r][c]; M[i]=[a-q*b for a,b in zip(M[i],M[r])]; done&=M[i][c]==0
            if done: break
        d*=abs(M[r][c]); r+=1
    return d
def pull(n,d): # K in a box of n places each way, one charge in the middle
    k=np.pi*np.arange(1,n+1)/(n+1); S=np.sqrt(2/(n+1))*np.sin(np.outer(np.arange(1,n+1),k)); w=sum(np.meshgrid(*[2-2*np.cos(k)]*d,indexing='ij')); q=np.zeros((n,)*d); m=n//2; q[(m,)*d]=1
    for g in (q,):
        for i in range(d): g=np.moveaxis(np.tensordot(S,g,(1,i)),0,i)
        g=g/w
        for i in range(d): g=np.moveaxis(np.tensordot(S,g,(1,i)),0,i)
    return lambda x,y: float(g[(m+x,m+y)+(m,)*(d-2)])
def rounds(K,far,pair): # thing at 0 or -4, charge at far or far + 1, on one line; a pair has its opposite one link to the side
    c=(lambda x: 2*K(x,0)-2*K(x,1)) if pair else (lambda x: K(x,0)); turn=c(far)-c(far+4)-c(far+1)+c(far+5); return math.pi/(2*9*abs(turn)) # told apart for the first time when 2 e^2 t (difference of turns) is half a turn
if __name__=='__main__':
    R={r:places_left(r) for r in itertools.product(range(4),repeat=3) if any(r) and r==tuple(sorted(r))}; print('1. one row leads back (how often each step) : places that are left',R,'; without end in none',all(v>0 for v in R.values()))
    for nm,K in (('three directions',pull(63,3)),('flat net',pull(255,2))):
        a=[rounds(K,x,False) for x in (2,4,8,12)]; b=[rounds(K,x,True) for x in (2,4,8,12)]; print('2.',nm,': rounds until told, charge 2, 4, 8 and 12 links away : single',[round(x) for x in a],', pairs',[round(x) for x in b],'; grows as the distance to the power, from 4 to 12',round(math.log(a[3]/a[1])/math.log(3),2),'and',round(math.log(b[3]/b[1])/math.log(3),2))
