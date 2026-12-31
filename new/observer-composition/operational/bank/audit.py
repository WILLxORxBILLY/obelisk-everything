"""Exact closure, common-input costs and one straight-line register for each contract."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json

def hit(x,y): return (((x&5)<<1 | (x&10)>>1) & y).bit_count()&1
def turn(a,x): return x^a if hit(a,x) else x
def mask(b): return sum(1<<a for a in b)
def bits(m): return [i for i in range(16) if m>>i&1]
def basis(xs):
    W={0}; out=[]
    for x in xs:
        if x not in W:
            W |= {y^x for y in W}
            out.append(x)
    return out
def coordinates(U):
    c={0:0}
    for i,a in enumerate(U): c.update({x^a:t|(1<<i) for x,t in c.items()})
    return c
def read(U,x): return sum(hit(x,u)<<i for i,u in enumerate(U))
def partition(xs):
    ids={}
    return [ids.setdefault(x,len(ids)) for x in xs]
def pairs(x,y): return (x&y).bit_count()%2

def contract(probes,A,guarded):
    B=basis(probes); owners=set()
    while True:
        new=[a for a in A if a not in owners and (guarded or read(B,a))]
        if not new: break
        owners.update(new)
        B=basis(B+new)
    C=coordinates(B)
    V=list(range(16))
    # Naive observation refinement, independent of the algebraic calculation.
    view=partition((read(probes,x),read(A,x) if guarded else 0) for x in V)
    layers=[max(view)+1]
    while True:
        v=partition((view[x],tuple(view[turn(a,x)] for a in A)) for x in V)
        if v==view: break
        view=v; layers.append(max(v)+1)
    R=[read(B,x) for x in V]
    assert view==partition(R)
    assert len(set(R))==1<<len(B)
    cmds=[]; labels=set()
    for a in A:
        p=C.get(a,0)
        delta=read(B,a)
        assert not (delta or guarded) or a in C
        legal=[pairs(p,s) if guarded else 1 for s in range(1<<len(B))]
        after=[s ^ (delta if pairs(p,s) else 0) for s in range(1<<len(B))]
        assert all(after[after[s]]==s and legal[s]==legal[after[s]] for s in range(len(after)))
        for x in V:
            assert after[R[x]]==R[turn(a,x)]
            assert not guarded or legal[R[x]]==hit(a,x)
        labels.add(tuple(zip(legal,after)))
        cmds.append(dict(actor=a,mask=p if a in C else None,delta=delta,legal=legal,after=after))
    assert len(labels)==(len(A) if guarded else len({a if read(B,a) else 0 for a in A}))
    return dict(basis=B,width=len(B),classes=len(C),syndrome=R,commands=cmds,
                command_count=len(labels),command_bits=(len(labels)-1).bit_length(),refinement=layers)

def census():
    # Rank four has 67 subspaces. For each, precompute action violations by
    # examining actual pairs of equal records. Then solve all banks and all
    # probe spaces by least-invariant-superspace search and by graph closure.
    V=range(16)
    spaces=sorted({mask(coordinates(basis(c))) for r in range(5)
                       for c in combinations(range(1,16),r)},key=int.bit_count)
    assert len(spaces)==67
    def bad(S):
        R=[read(bits(S),x) for x in V]
        return mask(a for a in V if any(R[x]==R[y] and R[turn(a,x)]!=R[turn(a,y)]
                                       for x,y in combinations(V,2)))
    fail={S:bad(S) for S in spaces}
    touch={a:mask(x for x in V if hit(a,x)) for a in V}
    assert all(fail[S]==mask(a for a in V if S&touch[a] and not (S>>a&1)) for S in spaces)
    # For each starting span, act on the bank as a 32768-bit truth table.
    allbanks=(1<<(1<<15))-1
    has={a:allbanks//((1<<(1<<(a-1)))+1)<<(1<<(a-1)) for a in range(1,16)}
    def avoid(m):
        t=allbanks
        for a in bits(m & ~1): t&=~has[a]
        return t
    counts=Counter()
    for U in spaces:
        for guarded in [False,True]:
            upper=[S for S in spaces if S&U==U]
            least={}; todo=allbanks
            for S in upper:
                ok=avoid((65535^S) if guarded else fail[S])
                least[S]=todo&ok; todo&=~ok
                counts[guarded,S.bit_count().bit_length()-1]+=least[S].bit_count()
            assert not todo
            for S in upper:
                ok=avoid((65535^S) if guarded else fail[S])
                for F in upper:
                    if F&S!=F: assert not least[F]&ok
            # In parallel, activate vertices by hit paths. Check membership
            # of every linear form in the resulting span on all banks.
            active={a:has[a] if guarded or U&touch[a] else 0 for a in has}
            while True:
                new=active.copy()
                for a in has:
                    for b in has:
                        if hit(a,b): new[a]|=has[a]&active[b]
                if new==active: break
                active=new
            covered=[allbanks if U>>x&1 else 0 for x in V]
            for a in active:
                covered=[covered[x]|(active[a]&covered[x^a]) for x in V]
            for x in V:
                assert covered[x]==sum(least[S] for S in upper if S>>x&1)
    assert sum(counts.values())==2*67*(1<<15)
    return {name:[counts[g,i] for i in range(5)] for g,name in enumerate(['total','guarded'])}

def derivatives():
    # Test every combination of guard and updated target, both promise domains.
    # Constant differences are always tested on the intersection of the two promises.
    result={}
    for initial in [0,1]:
        V=range(initial,16); domains=[16*a+x for a in V for x in V]
        count=Counter()
        for l in range(1,32):
            alpha=lambda a:pairs(a,l)^(l>>4)
            Y=[alpha(a)*hit(a,x) for a in range(16) for x in range(16)]
            shifts=[]
            for b in range(256):
                test=None
                for z in domains:
                    t=z^b
                    if initial and (t<16 or t%16==0): continue
                    if test is None: test=Y[z]^Y[t]
                    elif Y[z]^Y[t]!=test: break
                else: shifts.append(b)
            assert len(shifts)<=2 and not any(s>=16 for s in shifts)
            count[len(shifts)]+=1
        result['nonzero' if initial else 'full']=dict(count)
    return result

def transport():
    deficient=[]
    for A in combinations(range(1,16),6):
        delta={a^b for a,b in combinations(A,2)}
        if len(delta)==15: deficient.append(A)
    assert deficient[0]==(1,2,3,4,8,12)
    # Check every injection to three bits up to codeword permutations by order
    # of the omitted pair and the six assignments. No affine injective code.
    from itertools import permutations
    raw=[sum(((a>>i)&1)<<j for j,a in enumerate(deficient[0])) for i in range(4)]
    assert len(basis([63]+raw))==5
    encodings=0
    for msg in permutations(range(8),6):
        out=[sum(((a>>i)&1)<<j for j,a in enumerate(msg)) for i in range(3)]
        assert len(basis([63]+out))==4 and len(basis([63]+raw+out))==6
        encodings+=1
    return dict(alphabet=deficient[0],obstructions=len(deficient),encodings=encodings,
                messages=[(a&3)^(a>>2)^(4 if a&3 else 0) for a in deficient[0]])

def main():
    cases=[]
    for A in [[8],[2,5,8],list(range(1,16)),[4,8],[1,2],[1,4,5]]:
        U=[1]
        cases.append(dict(probes=U,actors=A,total=contract(U,A,False),guarded=contract(U,A,True)))
    out=dict(cases=cases,dynamic=dict(gates=8,product_rank=5,constant_shift_counts=derivatives()),
             widths=census(),transport=transport())
    Path('data.json').write_text(json.dumps(out,indent=1)+'\n')
    print('Widths over 2,195,456 probe-space/bank pairs for each law',out['widths'])
    print('Constant-derivative direction counts',out['dynamic'])
    print('Transport',out['transport'])
    print('Probe 1, actor 8',cases[0])
if __name__=='__main__': main()
