"""Three exact future quotients at the actual controller's initial state."""
import itertools,time,math
from search import read,space,reduce,Span
from response import H
from discover import dump,native,Core,OUT
if not __debug__:raise RuntimeError('enable assertions')
def run():
    t=time.perf_counter()
    _,K,A,T,_=read()
    (OUT/"core.json").replace(OUT/"acquisition.json")
    bank={0,*A};U=sorted(bank)
    def ops(f):return {f(x,y) for x,y in itertools.combinations(U,2)}-bank
    free=ops(int.__xor__);paid=ops(int.__and__)
    assert not free&paid
    D=Span(A);B=sorted(D.basis.items(),reverse=True)
    # Modulo constants, an unordered independent pair has six bases.
    base=space(A[1:])
    hist={}
    for i,x in enumerate(base):
        for y in base[i+1:]:
            z=reduce(B,x&y)
            hist[z]=hist.get(z,0)+1
    aff=space(A)
    assert len(set(aff))==2048 and len(K)==231 and len(U)==12
    assert all(z in aff for z in free) and all(z not in aff for z in paid)
    assert all(v%3==0 for z,v in hist.items() if z)
    ans=sum(reduce(B,q)==0 for q in T)
    quotient={reduce(B,q) for q in T}-{0}
    answerHits=quotient&hist.keys()
    # Candidate actions append a previously held, free new or paid new column.
    cols=[A[1],A[1]^A[2],A[1]&A[2]]
    seen=[int(x in bank) for x in cols]
    span=[int(x in aff) for x in cols]
    status=[0 if x in bank else 1 if x in aff else 2 for x in cols]
    src=H+f'read seen = {seen}\nread span = {span}\nread cls = {status}\n'+'''read fresh = other(seen,span)
read overlap = change(seen,span)
prove covers([seen,span],cls)
refute covers(seen,cls)
refute covers(span,cls)
prove covers(seen,overlap)
prove force(span,1,seen,"free")
form = derive([seen,span],fresh)
prove derive([seen,span],fresh)
'''
    native('Quotient',src)
    c=Core()
    p=c('distinguish',records=[0]*3,targets=status,probes=[seen,span])['repair']
    c.close()
    assert p['minimum']==2
    dump('quotient.json',dict(other=len(free),change=len(paid),countedSuccessors=1+len(free|paid),
         directionPairs=sum(hist.values()),affinePairs=hist[0],pricedSuccessors=len(hist),
         namedPaidHits=len(answerHits),namedFree=ans,pricedOnSameActions=len({reduce(B,z) for z in bank|free|paid}),semanticSuccessors=1,repair=p))
    print(len(free),len(paid),len(hist),len(answerHits),hist[0],sum(hist.values()),time.perf_counter()-t)
if __name__=='__main__':run()
