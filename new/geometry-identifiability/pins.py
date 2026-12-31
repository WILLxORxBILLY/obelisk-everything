"""Every completion of the five actual sites, plus the remaining price with tokens."""
from model import *
from collections import Counter,defaultdict
from functools import lru_cache
from pathlib import Path
import json
from probes import minhit
assert __debug__
P=(32,2,1,4,64)
def pins():
    A=table(rows(cube)); S=close(A,axes(8))
    u=sorted(S-set(P)); counts=defaultdict(list)
    col={v:sum(polar(A,v,p)<<i for i,p in enumerate(P)) for v in u}
    # Incidences with the pinned path first, then the three mutual contacts.
    # Canonicalize by permuting the remaining sites. Do not quotient the path.
    for X in combinations(u,3):
        if rank(P+X)!=8:continue
        def code(t):
            i,j,k=t
            return (col[i],col[j],col[k],polar(A,i,j),polar(A,i,k),polar(A,j,k))
        x=min(permutations(X),key=code)
        counts[code(x)].append(x)
    good={}
    fibres={}
    for t,lifts in sorted(counts.items()):
        E=[(i,i+1) for i in range(4)]
        E+=[(i,j) for j,C in enumerate(t[:3],5) for i in ones(C)]
        E+=[e for e,b in zip([(5,6),(5,7),(6,7)],t[3:]) if b]
        R=rows(E)
        assert rank(R)==8 and sum(charge(R))==120
        if len(close(table(R),axes(8)))==120:
            good[mask(E)]=len(lifts)
            fibres[mask(E)]=lifts
    print('Five pins: physical sets and orbits',sum(good.values()),len(good),sorted(Counter(good.values()).items()))
    Path('evidence/pins.tsv').write_text('mask\tframes\n'+''.join(f'{m}\t{n}\n' for m,n in sorted(good.items())))
    return good,fibres

def trial(good,fibres):
    from check import explicit
    trials=[]; target=[]; shape={}; pinrows=[]
    for j,E in enumerate(examples):
        sig=explicit(E)[0]
        subset={m:n for m,n in good.items() if m.bit_count()==len(E) and explicit(edges(m))[0]==sig}
        shape.update({m:j for m in subset})
        start=len(trials)
        for m in subset:
            assert subset[m]==12
            # The path radical is the sum of the three alternating sites.
            pinrows.append([j,length(edges(m))[0][4],int(21 in local(rows(edges(m)))),
                            sum(i<5<=k for i,k in edges(m)),m])
            relabel={mask((p[i],p[k]) for i,k in edges(m))
                     for p in (tuple(range(5))+w for w in permutations(range(5,8)))}
            for z in sorted(relabel):
                D=length(edges(z))
                trials.append([D[i][k] for i,k in pairs])
                target.append(j)
        print(names[j],sum(subset.values()),len(subset),len(trials)-start,
              'end lengths',sorted(Counter(x[3] for x in trials[start:]).items()))
        cut=sorted(set(sum(t[k]==1 for k,(a,b) in enumerate(pairs) if a<5<=b) for t in trials[start:]))
        assert cut==[[7],[4,5],[2,3]][j]
        print('boundary',cut)
    assert len(trials)==90 and not any(len(set(x[k] for x in trials))>1
        for k,(i,j) in enumerate(pairs) if j<5 and (i,j)!=(0,4))
    assert len(shape)==15 and sum(good[m] for m in shape)==180
    locality(fibres,shape)
    assert all(x[2]==int(x[0]==0) for x in pinrows)
    Path('evidence/path.json').write_text(json.dumps(pinrows)+'\n')
    # Pin incidence, then pay remaining exact fixed and adaptive shape prices.
    for contact in (True,False):
        T=[[int(v==1) if contact else v for v in x] for x in trials]
        price=minhit({sum(1<<k for k in range(28) if a[k]!=b[k])
                     for i,a in enumerate(T) for j,b in enumerate(T[:i]) if target[i]!=target[j]})
        assert price
        @lru_cache(None)
        def ok(s,r):
            if len({target[i] for i in s})==1:return True
            if not r:return False
            for k in range(28):
                children={}
                for i in s:children.setdefault(T[i][k],[]).append(i)
                if len(children)>1 and all(ok(tuple(t),r-1) for t in sorted(children.values(),key=len,reverse=True)):
                    return True
            return False
        d=next(r for r in range(price.bit_count()+1) if ok(tuple(range(len(T))),r))
        print('contact' if contact else 'length','fixed',price.bit_count(),edges(price),'adaptive',d)
        assert (price.bit_count(),d)==((9,6) if contact else (4,4))

def locality(fibres,shape):
    # Transport each intrinsic local set to the same bank. For each impostor
    # retain the set of axes where a binary oracle could separate it.
    A=table(rows(cube)); T=set(axes(8)); L=set(local(rows(cube)))
    z=sum2(P[::2])
    assert z==97 and z not in close(A,P) and len(close(A,P))==15 and A[z]==16
    restricted=set(); full=set(); nr=0; aliases=0
    for m,lifts in fibres.items():
        R=rows(edges(m))
        tests=[list(ones(x)) for x in local(R)]
        for x in lifts:
            F=P+x
            assert gram(A,F)==R
            U={sum2(F[i] for i in r) for r in tests}
            if m in shape:
                assert (z in U)==(shape[m]==0)
                if set(F)!=T:restricted.add(sum(1<<i for i in L-U))
            if set(F)==T:
                assert U==L
                continue
            aliases+=int(z in U and shape.get(m)!=0)
            assert not {8,16,128}<=U
            if shape.get(m)!=0:full.add(sum(1<<i for i in L^U))
            nr+=1
    assert nr==89207 and aliases==6108
    # Any adaptive certificate for this single target gives a fixed list on
    # its own transcript. Lower bound even allowing every nonzero axis.
    d=minhit(full)
    assert d.bit_count()==3
    assert all(sum(1<<i for i in (8,146))&h for h in restricted)
    assert minhit(restricted).bit_count()==2
    print('97 local on extra noncubes',aliases,'full optimum',list(ones(d)),
          'positive restricted roster certificate',[8,146])

if __name__=='__main__':trial(*pins())
