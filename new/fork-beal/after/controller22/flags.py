"""Orthogonal factorizations, including affine corrections and paid feedback controls."""
import sys,pathlib,math
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from proof import *
from native import run,plus,array
def sw(x):return ((x&0x55555555)<<1)^((x&0xaaaaaaaa)>>1)
def q(x):return ((x>>1)&x&0x55555555).bit_count()%2
def b(x,y):return dot(x,sw(y))
def count(m):
    assert m>=1
    non=lambda i:(4**i-1)*4**i//12
    iso=(4**m-1)*(4**m//2-2)//6
    seq=math.prod(non(i)for i in range(1,m+1))
    return [non(m),iso,seq,seq//math.factorial(m),(seq-1).bit_length()]
def planes(m):
    V=range(1,4**m)
    P=[(x,y,x^y)for x in V for y in range(x+1,4**m)if y<x^y]
    N=[p for p in P if b(*p[:2])]
    assert count(m)[:2]==[len(N),len(P)-len(N)]
    # T_v x = x+B(x,v)v. Add v exactly when q(v)=0.
    for v in V:
        assert all(q(x^v*(b(x,v)^(q(v)==0)))==q(x)for x in range(4**m))
    if m>1:assert all(any(any(x^u*b(x,u)not in p for x in p)for u in V) for p in P)
    if m>3:return []
    def flags(k,pool):
        if k==0:
            yield ()
            return
        for p in pool:
            rest=[u for u in pool if not any(b(x,y)for x in p[:2] for y in u[:2])]
            for restflag in flags(k-1,rest):yield (p,)+restflag
    F=list(flags(m,N))
    assert len(F)==count(m)[2] and len({tuple(sorted(t)) for t in F})==count(m)[3]
    for t in F:
        assert rank([x for p in t for x in p[:2]])==2*m
        lin=reduce(xor,(a&c for a,c,_ in t),0)
        assert all(q(x)==(dot(x,lin)^reduce(xor,(dot(x,a)&dot(x,c) for a,c,_ in t),0))for x in range(4**m))
    print('m',m,'ordered',len(F),'first plane counts',len(N),len(P)-len(N))
    return F
def two():
    # Arbitrary nonfree first gates up to free affine terms. Complete second operand
    # pairs over all raw linear forms plus that first gate, modulo affine output.
    xs=range(16)
    C=[col(dot(i,x) for x in xs)for i in xs]
    R=Span([65535]+C);target=col(q(x)for x in xs)
    records=[]
    for a,c in combinations(range(1,16),2):
        if a^c<c:continue
        g=C[a]&C[c]
        T=Span(R.cols+[g])
        wins=[]
        for i,j in combinations(range(1,32),2):
            u=C[i%16]^(g if i>=16 else 0)
            v=C[j%16]^(g if j>=16 else 0)
            if not T.reduce(target^(u&v))[0]:wins.append((i,j))
        assert len(wins)==3*b(a,c)and all(i<16 and j<16 for i,j in wins)
        records.append([a,c,wins])
    print('m 2 cascades',len(records)*465,'winners',sum(len(r[2])for r in records))
    return records
def native(exe):
    cases=list(product(range(16),range(2),range(2)))
    lines=['model Toggle { case 64 }']
    def read(k,v):
        lines.append('read '+k+' = '+(v if type(v)==str else array(v)))
    for i in range(4):read('x'+str(i),[x>>i&1 for x,_,_ in cases])
    read('sign',[s for _,s,_ in cases]);read('go',[a for _,_,a in cases]);read('ones',[1]*64)
    read('g','change(x0,x1)');read('h','change(x2,x3)')
    read('flip','other(g,h)');read('afterTick','other(sign,flip)')
    read('updated','other(sign,change(go,flip))');read('deny','other(ones,go)')
    read('expected',[s^(a*q(x)) for x,s,a in cases])
    read('checkBit','other(updated,expected)')
    read('delta','other(updated,sign)')
    lines+=['prove force(ones,1,checkBit,0)','prove force(go,0,delta,0)',
            'prove force(go,1,delta,"free")','prove force(deny,1,go,0)',
            'refute covers([x0,x1,x2,x3,go],updated)',
            'prove covers([x0,x1,x2,x3,sign,go],updated)',
            'prove force(flip,1,delta,"free")']
    vals,receipt=run(exe,'Toggle','\n'.join(lines)+'\n')
    assert vals['afterTick']==[s^q(x)for x,s,_ in cases] and vals['updated']==vals['expected']
    return receipt
if __name__=='__main__':
    values={i:count(i) for i in range(1,11)}
    for i in range(1,5):planes(i)
    save('flags.json',dict(counts=values,m2=two(),native=native(pathlib.Path(sys.argv[1]).resolve())))
