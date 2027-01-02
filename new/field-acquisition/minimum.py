"""Exact synthesis by public histories. Computationally expensive even for small ranks."""
from itertools import product
from residual import moves,reveal,solve_menu

def search(k,cal,h):
    """Small terminal budget h, wide forbidden budget h+k-1. Return a separating menu."""
    r=2*k+1
    m=len(cal)
    events=[]
    for i in range(m):
        events.extend(j for j,t in enumerate(cal) if t==i)
        events.append(~i)

    def antichain(choices):
        # Greater sets of small wins and smaller sets of wide wins dominate.
        kept={}
        for (s,w),menu in choices:
            if not s or any(s<=u and v<=w for u,v in kept):continue
            for t in list(kept):
                if t[0]<=s and w<=t[1]:del kept[t]
            kept[s,w]=menu
        return kept
    def pull(child,trans):
        return antichain(((frozenset(x for x,t in trans[0].items() if t&u),
                           frozenset(x for x,t in trans[1].items() if t&v)),menu)
                         for (u,v),menu in child.items())
    def rec(j,slots,p,states):
        if j==len(events):
            s,w=[frozenset(x for x in a if len(x[1])<=b) for a,b in zip(states,(h,h+k-1))]
            return {(s,w):[(1,)+slots]} if s else {}
        i=events[j]
        if i<0:
            t=~i
            d=slots[t]^(slots[t-1] if t else 1)
            tr=[{x:frozenset(moves(n,*x,d)) for x in a} for n,a in zip((r,0),states)]
            nxt=tuple(frozenset.union(*a.values()) for a in tr)
            return pull(rec(j+1,slots,p,nxt),tr)
        acc={}
        for z in range(1,(1<<p)+(p<r)):
            if z in (slots[i-1] if i else 1,slots[i+1] if i+1<m else 1):continue
            key=slots[:i]+(z,)+slots[i+1:]
            if z==1<<p:
                tr=[{x:frozenset((q,x[1]) for q in reveal(n,*x)) for x in a}
                    for n,a in zip((r,0),states)]
                nxt=tuple(frozenset.union(*a.values()) for a in tr)
                child=rec(j+1,key,p+1,nxt)
                branch=antichain(((frozenset(x for x,t in tr[0].items() if t<=u),
                                   frozenset(x for x,t in tr[1].items() if t<=v)),menu)
                                 for (u,v),menu in child.items())
            else:branch=rec(j+1,key,p,states)
            merged=[((s&u,w&v),a+b) for (s,w),a in acc.items() for (u,v),b in branch.items()]
            acc=antichain(list(acc.items())+list(branch.items())+merged)
        return acc
    root=frozenset([((0,),())])
    return rec(0,(0,)*m,1,(root,root)).get((root,frozenset()))

def first(k,start,stop):
    for m in range(start,stop+1):
        for cal in product(*(range(i+1) for i in range(m))):
            for h in range(1,k+2):
                if m<max(3*k+1-h,2*k+h,(5*k+3)//2):continue
                words=search(k,cal,h)
                if words:
                    prices=[solve_menu(n,words,cal)['residual'] for n in (2*k+1,4*k+1)]
                    assert prices==[h,h+k]
                    return dict(k=k,m=m,calendar=cal,words=words,residuals=prices)

if __name__=='__main__':
    print(first(1,3,6))
