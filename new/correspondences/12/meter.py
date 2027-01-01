"""Nine mutable slots. Bit 8 is the scalar sign, never an extra grade."""
import sys,json
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from plan import *
# Sections over the ordered E basis, x_i^2=-1.
L=[reduce(xor,((1<<i)|(X8[i]&((1<<i)-1)) for i in range(8) if x>>i&1),0) for x in range(256)]
def times(a,c):
    return a^c^(((L[a&255]&c).bit_count()&1)<<8)
def hit(a,c):return b(a&255,c&255)
def sq(a):return times(a,a)>>8
def inverse(a):return a^times(a,a)
def step(a,c):return times(a,c) if hit(a,c) else c
def cross(U,i):
    a,c=U[i:i+2];U[i:i+2]=[step(a,c),a]
def grades(U):return [i&255 for i in U]
def rewind(U,ops):
    for i,j in reversed(ops):
        assert hit(U[i],U[j])
        U[j]=times(inverse(U[i]),U[j])
PULSE=[0,0,0,1,1,1,0,0,0]
repairs={ (1,0,1):[(0,1)]*2,(1,1,0):[(0,1)]*2,
    (1,0,0):[(0,1),(1,2),(2,1),(0,2),(2,1),(1,2)],
    (0,0,0):[(0,1),(1,2),(1,2),(0,1)] }
def pulse(T,echo):
    U=T[:]
    for i in PULSE:cross(U,i)
    for a,c in echo:U[c]=step(U[a],U[c])
    return U
def tables():
 C=Counter();P=Counter()
 for name,tag,p,i,prep,V,h in layouts():
    ops,loc,_=setup(V,i,h)
    init=tags[tag]+[p.get('h',p.get('seed'))]
    U=init[:]
    run=list(p.get('ops',p.get('path')))
    if prep:run.append((V.index(prep),i))
    for a,c in run+ops:
        assert hit(U[a],U[c])
        U[c]=times(U[a],U[c])
    assert all(x in grades(U) for x in h)
    j,k=loc
    a,c=U[j],U[k];x=U[i]
    assert not hit(a,c)
    key=sq(x),sq(a),sq(c)
    echo=repairs[key]
    probe=next(y for y,d in enumerate(U) if hit(d,a^c) and y not in loc)
    base=hit(U[probe],a)
    order=[grades(U).index(r) for r in h]
    d=Counter()
    for w,g,s in fibre(V[i],h):
        R=U[:]
        for n,e in enumerate(w,1):
            assert hit(R[order[e]],R[i])
            R[i]=step(R[order[e]],R[i])
            assert R[i]&255==g[n]
            if n==4:assert not hit(R[order[4]],R[i])
            if n in (2,6):
                t=[R[j],R[i],R[k]]
                m=hit(t[0],t[1]);assert m==hit(t[1],t[2])
                r=pulse(t,echo)
                assert r==(t if m else t[::-1])
                if pulse(t,[])!=r:d['raw_faults']+=1
                R[j],R[i],R[k]=r
        assert (hit(R[probe],R[j])^base)==s
        assert R[i]==(x^(256*s))
        if s:R[j],R[k]=R[k],R[j] # charged silent interchange after delivered answer
        assert grades(R)==grades(U)
        if s:
            for e in [0,1,2]*2:
                assert hit(R[order[e]],R[i]);R[i]=step(R[order[e]],R[i])
        assert R==U
        rewind(R,run+ops)
        assert R==init
    C[name,len(ops),key]+=1;P[name]+=d['raw_faults']
    yield dict(set=name,tag=tag,seed=init[-1],target=i,prep=prep,axes=h,bank=V,ops=ops,pair=loc,ready=grades(U),probe=probe,baseline=base,echo=echo,rawfaults=d['raw_faults'])
 print('set / setup writes / squares',sorted(C.items()))
 print('uncorrected signed pulse faults',sorted(P.items()))
def check():
 assert all(sq(i)==q(i) for i in range(256))
 assert all(times(a,c)^times(c,a)==b(a,c)<<8 for a,c in product(range(256),repeat=2))
 data=list(tables())
 assert len(data)==280
 for row in data[:10]:print(row['tag'],row['seed'],row['ops'],row['pair'],row['probe'],row['baseline'])
 f=Path('plans.json');raw=json.dumps(data,separators=(',',':'))+'\n'
 if '--write' in sys.argv:f.write_text(raw)
 assert f.read_text()==raw
 print('PASS 4480 eight-hit runs, signed meter, signed correction, full inverse')
if __name__=='__main__':check()
