"""What may an opposite pair count, and what a name? (CHAIN step 462) Agent-written, Jan 2, 2027. Proofs: SureIsSure.lean.
Two who share a start (the program EachWithEachScan). Every list of one, two or three ways, one of them left alone, and every question that is sure for all of the list. A pair that is a fact counts 1. The opposite of a fact counts m, and a name n, each tried from -1 to 1 by quarters. Minus is a round in which each way is left alone or has the opposite of the question done.
For which m and n does minus never come, in all cases? And what would an opposite pair have to count for the whole, plus and minus together, not to hang on what is asked?"""
import itertools, os, sys
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from collections import Counter
import EachWithEachScan as E
up=[E.W(s,B=b,Rb=r) for s in (1,-1) for b in 'IXZJ' for r in 'IXZJ']; ask=[E.W(A=a,B=b) for a in 'IXZJ' for b in 'IXZJ' if (a=='J')==(b=='J') and (a,b)!=('I','I')]
def tally(f): return Counter(E.read(E.mul(E.inv(a),b)) for a in f for b in f)
def done(f,t): return f+[E.mul(t,x) for x in f]
neg=lambda t:(t[0],t[1],-t[2])
if __name__=='__main__':
    lists=[[E.one]]+[[E.one,u] for u in up]+[[E.one,u,v] for u,v in itertools.combinations_with_replacement(up,2)]; grid=[F(k,4) for k in range(-4,5)]
    sure=set(); whole=set(); ns=nw=0
    for f in lists:
        for t in ask:
            own=[E.read(E.mul(E.mul(E.inv(x),t),x)) for x in f]; a,b,c=tally(f),tally(done(f,t)),tally(done(f,neg(t)))
            if all(v==1 for v in own): ns+=1; sure.add((c[1],c[-1],c[0]))
            nw+=1; whole.add((b[1]+c[1]-4*a[1],b[-1]+c[-1]-4*a[-1],b[0]+c[0]-4*a[0]))
    good=lambda S:[(str(m),str(n)) for m in grid for n in grid if all(x+m*y+n*z==0 for x,y,z in S)]
    print('lists',len(lists),'; lists with a sure question',ns,'; (m, n) for which minus never comes there',good(sure))
    print('lists and questions',nw,'; (m, n) for which the whole does not hang on what is asked',good(whole))
