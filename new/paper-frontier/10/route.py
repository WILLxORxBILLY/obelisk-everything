"""A fixed permutation of authentic through-legs. Each question uses a bypass and a middle turn."""
import sys,itertools,json
from pathlib import Path
sys.path.insert(0,str(Path.cwd()))
from switch import *
T=[7,11,35,50]
swaps=[(11,19),(7,19),(38,7),(35,19)]
def wired(f,route,x):
    def raw(a):
        return add(turn(w,turn(a,turn(v,x)))^x for v,w in zip(f,route))
    return raw(x)^raw(0)^((sum(hit(x,v) for v in f)%2)*x)^bv[x]
def trans(f,a,b):
    return [b if v==a else a if v==b else v for v in f]
def assess():
    out=[]
    for f in bases+[ten]:
        signatures=[sum(hit(v,t)<<i for i,t in enumerate(T)) for v in f]
        assert len(set(signatures))==len(f)
        groups=[]
        for t in T:
            h=[v for v in f if hit(t,v)]
            assert len({lin(h,i) for i in range(1<<len(h))})==1<<len(h)
            groups.append(h)
        for x in range(64):assert not wired(f,f,x)
        for a,b in combinations(f,2):
            w=trans(f,a,b)
            for x in range(64):
                assert wired(f,w,x)==add(v for u,v in zip(f,w) if hit(v,x) and not hit(u,x))
            assert any(wired(f,w,t) for t in T)
        out.append(dict(signatures=signatures,hitSets=groups))
    cols=[]
    for j,(a,b) in enumerate(swaps):
        d=[wired(ten,trans(ten,a,b),t) for t in T]
        assert d==[a*int(i==j) for i in range(4)]
        cols.append(d)
    print(json.dumps(dict(positive=T,banks=out,defect=cols),indent=1))
def circuit():
    print(Path('Switch.obl').read_text().split('sel0 =')[0].replace('model Switch','model Route').strip())
    print('zero = other(v7,v7)')
    for i,t in enumerate(T):
        zs=[]
        for j,w in enumerate([ten]+[trans(ten,*s) for s in swaps]):
            keys=[]
            for a in (0,t):
                key=f'echo{i}x{j}a{a}'
                m=name(a) if a else 'zero'
                print(key+' = '+nest([f'other(turn(v{z},turn({m},turn(v{v},v{t}))),v{t})' for v,z in zip(ten,w)]))
                keys.append(key)
            # The diagonal correction is known from L by B(t,Lt).
            assert hit(t,bv[t])==sum(hit(t,v) for v in ten)%2
            keys.append(name(bv[t]))
            if hit(t,bv[t]):keys.append(name(t))
            key=f'err{i}x{j}'
            print(key+' = '+nest(keys))
            zs.append(key)
        # Copy has the same response at all public comparisons.
        print(f'case slots{i} = ['+','.join(zs+[zs[0]])+']')
        print(f'read bit{i} = compare(v{t},slots{i})')
    print('read authentic = [1,1,1,1,1,0]')
    for i in range(4):
        target=[int(j==i+1) for j in range(6)]
        rest=','.join(f'bit{j}' for j in range(4) if j!=i)
        print(f'prove force([0,0,0,0,0,0],0,other(bit{i},{target}),0)')
        print(f'refute covers([{rest}],bit{i})')
    print('refute covers([bit0,bit1,bit2,bit3],authentic)')
if __name__=='__main__':
    if sys.argv[1:]:circuit()
    else:assess()
