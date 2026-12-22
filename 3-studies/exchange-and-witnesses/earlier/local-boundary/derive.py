"""Recover the 26-line frontier by multiplying local Boolean polynomials.
An integer monomial indexes a square-free variable set. Addition is XOR."""
from frontier import *
from functools import lru_cache
from itertools import product

def times(a,b):
    out=set()
    for x in a:
        for y in b:
            m=x|y
            if m in out:out.remove(m)
            else:out.add(m)
    return frozenset(out)

def pfaffian(free,r):
    entries=[[{1<<t for t,k in enumerate(free) if parity(k&wedge(1<<i,1<<j))}
              for j in range(r)] for i in range(r)]
    @lru_cache(None)
    def rec(mask):
        if not mask:return frozenset([0])
        x=mask&-mask;rest=mask^x;p=set()
        for j in bits(rest):
            p.symmetric_difference_update(times(entries[x.bit_length()-1][j],rec(rest^(1<<j))))
        return frozenset(p)
    return rec((1<<r)-1)
def local26():
    M=json.loads(Path('lines.json').read_text())
    A,eq,D=rows_for(M,6)
    assert len(D)==1
    core=[M[i] for i in bits(D[0])]
    base,eq,_=rows_for(core,6)
    free=list(kernel(eq,15))
    P=pfaffian(free,6);assert P
    factor={};groups={}
    for i,t in enumerate(M,1):
        if t in core:continue
        h,kind=query(core,base,t);assert kind=='commute'
        g=frozenset([0]+[1<<j for j,k in enumerate(free) if parity(h&k)])
        z=times(P,g);factor[i]=g
        groups.setdefault(z,[]).append(i)
    inert=groups.pop(P,[])
    classes=sorted(groups.values())
    minimal=[];bad=[];tot=0;cache={0:P};profile=Counter()
    for mask in range(1<<len(classes)):
        if mask:
            i=(mask&-mask).bit_length()-1
            cache[mask]=times(cache[mask^(1<<i)],factor[classes[i][0]])
        if cache[mask]:continue
        # Count raw sets by treating equivalent lines as substitutes.
        mass=1<<len(inert)
        for i in bits(mask):mass*=2**len(classes[i])-1
        tot+=mass
        if not all(cache[mask^(1<<i)] for i in bits(mask)):continue
        minimal.append([classes[i][0] for i in bits(mask)])
        for extra in product(*(classes[i] for i in bits(mask))):
            bad.append(sorted(ids(D[0])+list(extra)));profile[len(bad[-1])]+=1
    print('Core',ids(D[0]),'free bits',len(free),'Pfaffian terms',len(P))
    print('Inert',inert,'groups',classes)
    print('Products',len(cache),'raw minimal failures',len(bad),'patterns',len(minimal),'by size',sorted(profile.items()))
    print('Total above floor',tot,'of',1<<26)
    assert (len(bad),len(minimal),tot)==(85,17,219012)
    for s in bad:
        lines=[M[j-1] for j in s]
        for j,t in enumerate(lines):
            rep=boundary(lines[:j]+lines[j+1:],3,[t])
            assert rep['at_floor'] and len(rep['sign'])+len(rep['commute'])==1
    print('Direct one-row check on each minimal failure and every single deletion passed.')
    return dict(required=ids(D[0]),classes=classes,inert=inert,patterns=minimal,minimal=bad,terms=sorted(P),basis=free)

if __name__=='__main__':
    assert __debug__
    Path('local.json').write_text(json.dumps(local26())+'\n')
