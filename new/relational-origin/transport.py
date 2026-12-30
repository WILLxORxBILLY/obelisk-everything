"""Exact tests for the transported comparison and repeat results."""
from functools import reduce
from fractions import Fraction as Q
from collections import Counter,defaultdict
from itertools import product,combinations_with_replacement
from pathlib import Path
from spelling import vactor
from occurrence import B,turn
from continuation import domain

def pull(w):
    t=[]
    for i,x in enumerate(w):
        for a in reversed(w[:i]):x=turn(a,x)
        t.append(x)
    return tuple(t)

def compile_tests(t):
    w=[]
    for x in t:
        for a in w:x=turn(a,x)
        w.append(x)
    return tuple(w)

def repeats(w):return tuple(x==y for x,y in zip(w,w[1:]))

def words(n):
    V=range(1<<n); A=range(1,1<<n)
    op={a:vactor(a,n) for a in A}
    hits={a:frozenset(x for x in V if B(x,a)) for a in A}
    patterns=defaultdict(Counter)
    for w in product(A,repeat=4):
        t=pull(w)
        assert w==compile_tests(t) and repeats(w)==repeats(t)
        f=bytes(V)
        for a in w:f=f.translate(op[a])
        D=domain(f)
        assert D==frozenset.intersection(*(hits[a] for a in t))
        if D:patterns[D][repeats(w)]+=1
    sizes=Counter()
    for D in patterns:
        total=Counter()
        for E,ct in patterns.items():
            if D<=E:total.update(ct)
        d=(1<<(n-1))//len(D)
        sizes[len(D),d]+=1
        for mask in product([False,True],repeat=3):
            assert total[mask]==d*(d-1)**(3-sum(mask))
    print('rank',n,'tested',len(A)**4,'words, all repeat masks by (starts, choices)',dict(sorted(sizes.items())))

def four():
    # Integer masses on a fixed eight-point hit set. Include zero entries.
    support=[x for x in range(16) if B(1,x)]
    cnt=Counter()
    for total in range(1,9):
        for sample in combinations_with_replacement(support,total):
            m=Counter(sample)
            r=sum(v*v for v in m.values())
            q=sum(m[a]*m[b]*m[c]*m[a^b^c] for a,b,c in product(m,repeat=3))
            gap=r*total**2-q
            rhs=sum(m[b]*m[c]*sum((m[a]-m[a^b^c])**2 for a in support)
                    for b,c in product(m,repeat=2))
            assert 2*gap==rhs and gap>=0
            affine=all(a^b^c in m for a,b,c in product(m,repeat=3))
            assert (gap==0)==(affine and len(set(m.values()))==1)
            cnt[gap==0]+=1
    print('four-test inequality by equality',dict(cnt))

def models():
    def law(k,mixture):
        ret=Counter()
        for w in product([1,2],repeat=k):
            m=w.count(1)
            for theta,p in mixture:
                ret[compile_tests(w)]+=p*theta**m*(1-theta)**(k-m)
        assert sum(ret.values())==1
        return ret
    for k in range(1,5):
        good=law(k,[(Q(0),Q(1,8)),(Q(1),Q(1,8)),(Q(1,2),Q(3,4))])
        bad=law(k,[(Q(1,4),Q(1,2)),(Q(3,4),Q(1,2))])
        assert (good==bad)==(k<4)
    for name,p in [('uniform components',good),('biased components',bad)]:
        R=sum(v for w,v in p.items() if w[0]==w[1])
        F=sum(v for w,v in p.items() if not reduce(int.__xor__,pull(w)))
        assert R==Q(5,8) and F==(Q(5,8) if p==good else Q(17,32))
        print(name,'repeat',R,'fusion',F,'gap',R-F)
    bymap=defaultdict(list)
    for w in bad:
        f=bytes(range(4))
        for a in w:f=f.translate(vactor(a,2))
        bymap[f].append(w)
    for f,W in bymap.items():
        for w,v in product(W,repeat=2):
            assert good[w]==good[v]
            if bad[w]!=bad[v]:
                print('same effect',list(f),w,v,'good',good[w],'vs',good[v],'bad',bad[w],'vs',bad[v])
                return
    raise AssertionError('no discrepancy at four')

def native():
    # Sixteen raw words. Compare the actual pulled fourth test against the
    # fusion of its predecessors via all four generator readings.
    names=[''.join(a for j,a in enumerate('abcd') if i>>j&1) or 'z' for i in range(16)]
    lines=Path('Respell.obl').read_text().splitlines()[:18]
    lines[0]='model Transport {'
    def test(w,i):
        x=names[w[i]]
        for a in reversed(w[:i]):x=f'turn({names[a]},{x})'
        return x
    for tag,flat in [('closed',True),('open',False)]:
        triples=[(a,b,c) for a,b,c in product((1,3,5,7),repeat=3) if a!=b and b!=c][:16]
        words=[compile_tests((a,b,c,a^b^c^(0 if flat else 4))) for a,b,c in triples]
        for i in range(4):
            lines.append('case '+tag+str(i)+' = ['+','.join(test(w,i) for w in words)+']')
        for a in 'abcd':
            t=[f'compare({a},{tag}{i})' for i in range(4)]
            res=f'other(other({t[0]},{t[1]}),other({t[2]},{t[3]}))'
            lines.append('prove force(zero,0,'+res+','+str(int(not flat and B(names.index(a),4)))+')')
    Path('Transport.obl').write_text('\n'.join(lines)+'\n')

if __name__=='__main__':
    words(2)
    words(4)
    four()
    models()
    native()
