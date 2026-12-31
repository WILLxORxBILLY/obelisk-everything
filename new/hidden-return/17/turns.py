"""Independent parity gates, peer certificate replay and calibrated cubic controls."""
import json
from pathlib import Path
from fractions import Fraction as F
from itertools import product,combinations,permutations
from functools import reduce
from operator import xor

def write(k,d):Path('data',k+'.json').write_text(json.dumps(d,sort_keys=True,default=str,separators=(',',':'))+'\n')
def pop(w):return w.bit_count()%2
def B(x,y):return sum((x>>j&1)*(y>>(j^k)&1) for j in range(8) for k in (1,2,4))%2
def turn(v,y):return y^(v if B(v,y) else 0)
def echo(v,x,y):return turn(v,turn(x,turn(v,y)))
def trace(v,x,y):
    z=turn(v,y);h=turn(x,z);r=turn(v,h)
    assert echo(v,x,r)==y
    return [y,z,h,r,y^r]
frames=[[1,2,4,8],[14,13,11,7]]
def tap(u,s,p,q):
    return reduce(xor,(B(16*q,16*p^turn(v,16*p)) for i,v in enumerate(frames[u]) if s>>i&1),0)

def test_bank():
    # Mask on the actual first face. The all-pin leg makes the cubic diagonal in the actor selector.
    signals=[]
    for u,F0 in enumerate(frames):
        bank=F0+[16,32,64,128]
        trails=[trace(v,16,32) for v in bank]
        diff=reduce(xor,[t[-1] for t in trails])
        assert diff==[97,109][u] and B(64,diff)==u
        signals.append(dict(frame=bank,lanes=trails,total=diff,bit=u))
        for p,q in product(range(16),repeat=2):
            for s in range(16):
                y=reduce(xor,(echo(v,240,16*p)^(16*p) for i,v in enumerate(F0) if s>>i&1),0)
                assert B(16*q,y)==tap(u,s,p,q)
    write('signals',signals)
    print('8192 masked same-resident scalar checks and two fully reversed cube circuits')
def peer():
    j=json.loads(Path('source/joint.json').read_text());W=[]
    for trial in [j,j['early']]:
        widths=[1]+trial['widths'];gate=trial['gates'];offset=[sum(widths[:i+1]) for i in range(6)]
        assert widths==[1,2,4,7,14,28,56]
        assert all(sorted(p)==list(range(112)) for p in gate)
        reached=[{0}]+[set() for _ in offset];ask={}
        for w in trial['words']:
            i,u,s=w['tag'],w['frame'],w['mask'];v=gate[i+2][0];hit=0
            for t,(p,q) in enumerate(w['prog']):
                assert v==offset[t]+w['path'][t]
                assert ask.setdefault(v,(p,q))==(p,q)
                reached[t+1].add(v)
                bit=tap(u,s,p,q)
                for l,a in enumerate(frames[u]):hit|=s&((1<<l)*B(a,16*p))
                assert bit==int(w['seq'][t]);v=gate[bit][v]
            reached[-1].add(v)
            assert hit==s and v==offset[-1]+w['path'][-1]
            if w['path'][2]==3:
                assert tap(u,s,15,5)==i
                if trial is j:
                    a,b=[tap(u,s,15,q) for q in (1,4)]
                    assert i==a^b
                    W.append(dict(tag=i,frame=u,mask=s,x=a,y=b,z=i,path=w['path'],seq=w['seq']))
                else:assert int(w['seq'][2])==i
        assert list(map(len,reached))==widths
        bad=set()
        for p in reached[:-1]:bad={gate[4][x] for x in p}|{g[x] for g in gate for x in bad}
        assert len(bad)==56 and not bad&reached[-1]
    assert len(W)==8 and all(sum((r['x'],r['y'])==(a,b) for r in W)==2 for a,b in product(range(2),repeat=2))
    assert len({tuple(tap(u,s,p,q) for p,q in product(range(16),repeat=2)) for u in range(2) for s in range(1,15)})==28
    write('cohort',sorted(W,key=lambda w:w['seq'][2:]))
    print('Peer gates verified for both 56-path services, every protected erasure suffix and all 28 exterior tables')
def reuse():
    # Independent expansion: an anchor bit complements the first five bits in quotient coordinates.
    tri=list(combinations(range(5),3));Q=[1,2,4,8,16,31]
    def wedges(a,b,c):
        return sum((sum((a>>i&1)*(b>>j&1)*(c>>k&1) for i,j,k in permutations(T))%2)<<l for l,T in enumerate(tri))
    D=[[[wedges(i,j,k) for k in Q] for j in Q] for i in Q]
    def table(d):
        return [[(1<<i if i==j else 0)^sum(pop(d&z)<<k for k,z in enumerate(v)) for j,v in enumerate(r)] for i,r in enumerate(D)]
    def mul(T,a,b):
        return reduce(xor,(T[i][j] for i in range(6) for j in range(6) if a>>i&1 and b>>j&1),0)
    def failure(T,a):
        for b in [1,2,4,8,16,32]:
            c=mul(T,a,b);e=mul(T,a,c)
            if e!=c:return [a,b,c,e]
    fail=[];valid=[]
    pairs=[(1<<i)|(1<<j) for i,j in combinations(range(6),2)]
    for d in range(1024):
        T=table(d)
        assert all(mul(T,63,z)==z for z in [1,2,4,8,16,32])
        if any(failure(T,1<<i) for i in range(6)):continue
        faults=[v for a in pairs if (v:=failure(T,a))]
        if faults:fail.append([d,faults])
        else:valid.append(d)
    assert len(valid)==32 and len(fail)==20
    counts=[]
    for n in range(4):
        panels=[p for p in combinations(pairs,n) if all(any(a in p for a,b,c,e in faults) for _,faults in fail)]
        counts.append(len(panels))
    assert counts==[0,0,0,255] and (3,5,9) in panels
    # A fixed read of 5 cubic coordinates determines the frame under the valid promise.
    tests=[(1,2,4),(3,5,8),(3,5,16),(3,9,17),(5,9,17)]
    codes={}
    for d in valid+[d for d,r in fail]:
        T=table(d)
        c=''.join(str(pop(z&mul(T,x,y))) for x,y,z in tests)
        codes.setdefault(c,[]).append(d)
    assert len(codes)==32 and all(sum(d in valid for d in v)==1 for v in codes.values())
    write('reuse',dict(valid=valid,false=fail,codes=codes,counts=counts))
    print('1024 tensors, 52 pass basis, 32 valid, 20 of 20 impostors alias a valid five-bit code')
if __name__=='__main__':test_bank();peer();reuse()
