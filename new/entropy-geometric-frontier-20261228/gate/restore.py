import json,sys,itertools,collections
from pathlib import Path
from functools import reduce
from operator import xor
assert __debug__
P=json.load(open(sys.argv[1]))
R=json.load(open('routes.json'))['layouts']
A=[];U=set()
def push(x,ops):
    for i,j in ops:x^=(x>>i&1)<<j
    return x
for r in R:
    masks=[push(1<<t,r['path'][::-1]) for t in range(9)]
    i=len(A)
    if i<270:
        a=P['out'][i]
        assert (a['tag'],a['seed'])==(r['tag'],r['seed']) and masks==a['mask']
        assert any(x['t']==r['target'] and x['prep']==r['prep'] and x['refused']==r['h'][4] for x in a['opts'])
        U.update(x['mask'] for x in a['opts'])
    else: assert masks[7]==128
    A.append(masks[r['target']])
    for e in range(512):
        d=push(e,r['path'])
        assert push(d,r['path'][::-1])==e
        assert push(d^(1<<r['target']),r['path'][::-1])==e^A[-1]
assert collections.Counter(x.bit_count() for x in A[:270])=={1:127,2:117,3:24,4:2}
def certify(X):
    atoms=[3,4,8,16,128,256]
    def pi(r):return sum(((r&a).bit_count()%2)<<k for k,a in enumerate(atoms))
    conv={reduce(xor,[a for j,a in enumerate(atoms) if i>>j&1],0):i for i in range(64)}
    assert all((r&x).bit_count()%2==(pi(r)&y).bit_count()%2 for x,y in conv.items() for r in range(512))
    V={conv[x] for x in X}
    def valid(L):return all(any((r&x).bit_count()%2 for r in L)for x in V)
    S={(0,):()}
    for k in range(1,7):
        P={}
        for base,B in S.items():
            for i in range(1,64):
                if i not in base and i==min(i^b for b in base):
                    L=tuple(sorted(base+tuple(i^u for u in base)))
                    P.setdefault(L,B+(i,))
        S=P
        good=[L for L,B in S.items() if valid(B)]
        if good:break
    direct=next(l for k in range(1,10) for l in itertools.combinations(range(9),k) if valid([pi(1<<j)for j in l]))
    basis=[next(i for i in range(512) if pi(i)==v) for v in S[good[0]]]
    span={0}
    for i in X:span|={j^i for j in span}
    print('masks',len(X),'rank',len(span).bit_length()-1,'fixed slots',direct,'linear',basis,len(good),'of',len(S))
    return dict(masks=sorted(X),basis=basis,slots=direct,n=len(good),spans=len(S))
out=dict(late=A,selected=certify(set(A[:270])),all=certify(U))
Path('restore.json').write_text(json.dumps(out)+'\n')
