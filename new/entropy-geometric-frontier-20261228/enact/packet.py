"""Verify actual packet paths against the native instructions. No floats."""
import contextlib,io,runpy,sys,json,hashlib,os,subprocess
from collections import Counter,defaultdict
from itertools import product
from fractions import Fraction as F
from pathlib import Path
if not __debug__:raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
work=Path(sys.argv[1]).resolve()
def values(src):
    p=subprocess.check_output([work/'target/debug/obelisk-lang','run',src],
            env=dict(os.environ,LEAN_PATH=str(work/'tree')),cwd=work)
    r=json.loads(p)['payload']
    print(src.name,r['input']['source_sha256'])
    assert hashlib.sha256(src.read_bytes()).hexdigest()==r['input']['source_sha256']
    assert r['result']['all_satisfied']
    return r['result']['values']
pas=values(root/'Passage.obl')
dispatch=values(root/'Dispatch.obl')
assert dispatch['success']==[int(a and d in (b,c)) for a,b,c,d in product((0,1),repeat=4)]
with contextlib.redirect_stdout(io.StringIO()):
    incidence=runpy.run_path(str(root.parent/'intrinsic'/'packet'/'check.py'))
names=Counter(incidence['classification'].values())
assert names=={(1,0):1,(0,0):269,(0,1):17}
flats=names[0,0]+names[0,1]
V=defaultdict(list)
for x in range(4096):V[incidence['view'](x)].append(4096+x)
assert len(V)==8 and {len(W) for W in V.values()}=={512}
def parity(x):return (x&4095).bit_count()%2
# 12 commuting leaves and one centre. Dual leaf probes separate the words.
def B(x,y):return ((x>>12)&parity(y))^((y>>12)&parity(x))
def turn(x,y):return y^x if B(x,y) else y
def pivots():
    h=1<<9
    ordered=0
    for words in V.values():
        for x in words:
            assert B(h,x)==1
            # Both interventions start from x.
            m=x^h
            e=m^(h<<1)
            assert m in words and e in words
            rates=[0,0]
            for y in words:
                pair=B(x,y)
                assert pair==parity(x)^parity(y)
                for j,z in enumerate([m,e]):
                    rates[j]+=dispatch['success'][8+4*parity(x)+2*parity(z)+parity(y)]
                if pair:
                    a=turn(x,turn(y,h))
                    b=turn(x,turn(y,a))
                    assert a^h==y and b^h==x
                    ordered+=1
            assert rates==[512,256]
    print('Checked',ordered,'oriented split pairs, two probes each')
    print('Reproduction on a matched active name out of 512',rates)
def move(u,cmd):
    a=list(u)
    for k in cmd:a[k],a[k+1]=turn(a[k],a[k+1]),a[k]
    return tuple(a)
def routes():
    # The three schedules in Passage are selected by ordered comparisons.
    T={(1,1):[1,1,0,0],(0,1):[1,0],(1,0):[0,1]}
    freq=Counter()
    masks=Counter()
    for W in V.values():
        for x in W:
            y=x^(1<<9)
            assert y in W and x!=y
            s=1+parity(x)
            basis=[x^y, x if s==1 else y, y if s==1 else x]
            for j in range(3):
                a,b=basis[j],basis[-j]
                code=B(a,x),B(b,x)
                row=3*(s-1)+j
                assert (pas['probe0'][row],pas['probe1'][row])==code
                word=(a,b,x)
                z=move(word,T[code])
                assert z==(basis[(j+s)%3],basis[(-j-s)%3],y)
                u,v,q=z
                assert move(z,T[B(u,q),B(v,q)])==word
                freq[code]+=1
                masks[s,j,(j+s)%3]+=1
                # No shorter forward word on these same slots gives this target tuple.
                for k in range(len(T[code])):
                    assert not any(move(word,path)==z for path in product((0,1),repeat=k))
    assert len(masks)==6 and set(masks.values())=={2048}
    print('Shortest forward schedules on each selected pair',sorted(freq.items()))
def optimum():
    for r in range(1,10):
        # Rank coordinates at fixed v are z[0:6] and c[0:3].
        # Keep total parity followed by the low six z bits and two high c bits.
        for W in V.values():
            hist=Counter()
            for x in W:
                code=(parity(x)|((x&63)<<1)|((x>>10&3)<<7))%2**r
                moved=code^1
                assert code!=moved
                hist[code]+=1
            assert len(hist)==2**r and len(set(hist.values()))==1
        rate=F(1,flats+8*2**(r-1))
        mass=rate*2**(r-1)
        assert flats*rate+8*mass==1 and 2*mass/2**r==rate
        U=8*mass
        d=252*rate
        t=d*d+U
        assert (64*U==3*t*t)==(r==1)
        print('rank',r,'guarantee',rate,'ratio',rate*512/mass,'U',U,'shell',64*U==3*t*t)
    for bits in (0,4,8,9,12,16):
        # Pigeonhole upper bound for any fixed-length fair-bit name generator.
        h=2**bits
        assert h%3
        print('bits',bits,'name floor',F(h//294,h),'private miss lower bound',F(1,h))
pivots()
routes()
optimum()
print('PASS')
