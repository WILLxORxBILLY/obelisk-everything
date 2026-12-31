"""Rail switch. Every operation is a pair (actor slot, recipient slot).
This generator depends only on the static wiring, never on a law or on bit values.
"""
def route(U,hooks,left,one):
    """Map the prepared 1 in left to (u,3) where the selected rail U[u] is 2.
    All other U rails are 1. The hook for u is the installed (u,1).
    Exactly one rail must be on. Selector slots are restored before returning.
    """
    assert U and len({*U.values(),left,one})==len(U)+2
    assert set(U)<=set(hooks) and set(hooks.values()).isdisjoint({*U.values(),left,one})
    ops=[]
    for u,s in U.items():
        h=hooks[u]
        ops.extend(((h,s),(s,left),(one,left),(h,s)))
    return ops

def read(left,right,reply,one,two,restore=True):
    """Read B(u,v) from (u,3), (v,3) into prepared reply=1.
    Dirty mode releases right holding (v + b*u, 3*(1-b)).
    """
    assert len({left,right,reply,one,two})==5
    return [(left,right),(right,reply),(two,reply),(right,reply),(one,reply)]+(
        [(left,right)] if restore else [])

def probe(U,V,hooks,left,right,reply,one,two,restore=True):
    """Route both one-hot banks, read, and restore left and optionally right.
    U, V map mathematical labels to distinct slots within each bank.
    The two banks can share selector slots since their use is serial.
    hooks maps labels to their immutable mixed hooks. The three transient
    recipients left,right,reply and pure constants one,two are separate.
    """
    assert set([left,right,reply,one,two]).isdisjoint(
        {*U.values(),*V.values(),*hooks.values()})
    X=route(U,hooks,left,one)
    Y=route(V,hooks,right,one)
    return X+Y+read(left,right,reply,one,two,restore)+(Y[::-1] if restore else [])+X[::-1]


def normalize(right,reply,two,three,five,eight):
    """Map the tag to 3 for mark 3 on a miss and mark 8 on a hit."""
    return [(a,right) for a in (two,five,eight,reply,five,three,reply)]

def binary_route(U,hooks,left,one,three,five,eight,work):
    """One scratch rail per non-root bit. Binary address is nonzero, low bit first."""
    n=len(U)
    assert n>=2 and len(work)>=n-1
    assert set(range(1,1<<n))<=set(hooks)
    assert len(set([*U,*work,left,one,three,five,eight]))==n+len(work)+5
    def walk(i,v,p):
        out=[]
        for b in [0,1]:
            a=v|(b<<i)
            if i+1==n and not a:continue
            toggle=[(three,U[i])] if not b else []
            t=work[i-1] if i else U[i]
            ctl={'x':p,'y':U[i],'3':three,'5':five,'8':eight}
            prod=[(ctl[c],t) for c in '3x5y585x5y385'] if i else []
            middle=route({a:t},hooks,left,one) if i+1==n else walk(i+1,a,t)
            out+=toggle+prod+middle+prod[::-1]+toggle
        return out
    out=walk(0,0,None)
    assert len(out)==58*((1<<n)-1)-80
    return out

def binary(U,V,hooks,tagged,left,right,reply,one,two,three,five,eight,work):
    """One law contact, all routing and preparation reversible. U,V low bit first.
    U,V must be distinct nonzero values with separate slots. Work length n-1 or more.
    Hook sets indexed by every nonzero address. hooks[u]=(u,1), tagged[u]=(u,9).
    """
    n=len(U)
    assert len(V)==n and len(work)>=n-1
    wires=[*U,*V,*work,left,right,reply,one,two,three,five,eight]
    assert len(set(wires))==len(wires)
    assert set(wires).isdisjoint(set(hooks.values())|set(tagged.values()))
    X=binary_route(U,tagged,left,one,three,five,eight,work)
    Y=binary_route(V,hooks,right,one,three,five,eight,work)
    middle=read(left,right,reply,one,two,False)+normalize(right,reply,two,three,five,eight)
    shift=[]
    for u,v in zip(U,V):
        ctl={'x':u,'y':reply,'3':three,'5':five,'8':eight}
        prod=[(ctl[c],work[0]) for c in '3x5y585x5y385']
        ctl['x']=work[0]
        add=[(ctl[c],v) for c in 'x358x5x5x853x3']
        shift+=prod+add+prod[::-1]
    return X+Y+middle+shift+Y[::-1]+shift[::-1]+X[::-1]

def tiny(U,V,hooks,left,right,reply,one,two,three,five,eight,work,four=None):
    """Single-hook-bank variant. Supply four for direct positive polarity.
    Omitting four complements the contact, with the same decoded comparison.
    """
    n=len(U)
    assert len(V)==n and len(work)>=n-1
    wires=[*U,*V,*work,left,right,reply,one,two,three,five,eight]
    if four is not None:wires.append(four)
    assert len(set(wires))==len(wires) and set(wires).isdisjoint(hooks.values())
    X=binary_route(U,hooks,left,one,three,five,eight,work)
    Y=binary_route(V,hooks,right,one,three,five,eight,work)
    if four is None:
        X+=[(two,left)]
        middle=[(left,right),(right,reply),(three,reply),(right,reply),(two,right),(reply,right)]
        shift=[(three,reply)]
    else:
        X+=[(a,left) for a in (one,five,eight,four)]
        middle=read(left,right,reply,one,two,False)+normalize(right,reply,two,three,five,eight)
        shift=[]
    for u,v in zip(U,V):
        ctl={'x':u,'y':reply,'3':three,'5':five,'8':eight}
        prod=[(ctl[c],work[0]) for c in '3x5y585x5y385']
        ctl['x']=work[0]
        add=[(ctl[c],v) for c in 'x358x5x5x853x3']
        shift+=prod+add+prod[::-1]
    return X+Y+middle+shift+Y[::-1]+shift[::-1]+X[::-1]
