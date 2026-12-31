"""All first/second operand pairs, with a native trial for each essential installation."""
from source.model import close
from native import *
from itertools import combinations
import numpy as np
def bases(L,F=()):
    if len(F)==8:yield F;return
    for i,a in enumerate(L):
        yield from bases([b for b in L[i+1:] if not dot(a,b)],F+(a,))
def witness(W,pairs):
    n=8;S=bind(n,False,'honest')
    def profile(a,v):return add([a+str(j) for j in bits(v)])
    # Distinct, actual role signals in each test. Both contacts are performed anew.
    S=S[:6]
    expected={}
    for j,(F,(x,y)) in enumerate(zip(W,pairs)):
        k='t'+str(j);H=[];V=[]
        for i,f in enumerate(F):
            h=k+'h'+str(i);d=k+'d'+str(i);q=k+'q'+str(i)
            first=add([profile('a',f),'e'+str(i)])
            last=add([profile('b',f),'f'+str(i)])
            X=profile('b',public(8).index(x));Y=profile('b',public(8).index(y))
            S.append(f'{h} = turn({last},turn({first},unit))')
            S.append(f'{d} = other(turn({h},{X}),{X})')
            S.append(f'{q} = other(turn({d},{Y}),{Y})')
            H.append(h);V.append(q)
        S.append('case '+k+' = '+word([add(H),add(V)]))
        for i,e in enumerate(axes(n)):
            for tag,z,bits0 in [('a',profile('b',public(n).index(e)),[1,int(bool(x&y&e))]),
                                 ('b','e'+str(i),[1,dot(F[i],x)*dot(F[i],y)])]:
                name=k+tag+str(i)
                S.append(f'read {name} = compare({z},{k})')
                expected[name]=bits0
    p=Path('native/Moving.obl')
    if '--write' in sys.argv:p.write_text('\n'.join(S)+'\n')
    assert p.read_text()=='\n'.join(S)+'\n'
    vals=run(S)
    assert all(vals[k]==v for k,v in expected.items())
    print('Moving',len(W),'native shots',sum(map(len,expected.values())),'read positions')
def main():
    A=public(8);U=tuple(axes(8));P=close(A,U)
    G=[F for F in bases(sorted(a for a in P if dot(a,a))) if close(A,F)==P and F!=U]
    assert len(G)==175
    pairs=[(x,y) for x in range(128) for y in range(x)]
    M=[];S=[]
    for f in G:
        X=[coord(f,x)for x in range(256)]
        tab=[embed(f,x)for x in range(256)]
        M.append([tab[X[x]&X[y]]==x&y for x,y in pairs])
        S.append([all(tab[X[x]&X[y]]==x&y for y in U) for x in range(256)])
    a=np.asarray(M,dtype=np.uint8);counts=a.sum(0)
    assert counts.min()==1
    forced=np.where(a[:,counts==1].sum(1)>0)[0].tolist()
    cols=np.where(a[forced].sum(0)==0)[0]
    L=[pack(map(int,row)) for row in a[:,cols]]
    assert len(forced)==37 and len(cols)==54 and max(v.bit_count() for v in L)==18
    tail=next(J for J in combinations([i for i,v in enumerate(L) if v],3)
              if (L[J[0]]|L[J[1]]|L[J[2]]).bit_count()==54)
    R=forced+list(tail);assert min(a[R].sum(0))==1
    tests=[pairs[int(np.where((a[R].sum(0)==1)&a[i])[0][0])] for i in R]
    fast=np.array(S).sum(0).tolist()
    assert fast.count(0)==102
    F=[G[i] for i in R]
    witness(F,tests)
    print('Every pair covered',len(pairs),'forced',len(forced),'residual',len(cols),'max gain',18,'exact',len(R),'early selectors excluding all',fast.count(0))
    # Check all actual 256² pairs, including repeated and unit arguments.
    seen={}
    for i,f in enumerate(F):
        X=[coord(f,x)for x in range(256)]
        tab=[embed(f,x)for x in range(256)]
        for x in range(256):
            for y in range(256):
                if tab[X[x]&X[y]]==x&y:seen.setdefault((x,y),i)
    assert len(seen)==65536
    Path('data/drift.json').write_text(json.dumps(dict(frames=F,tests=tests,early=fast,counts=counts.tolist()),separators=(',',':'))+'\n')
if __name__=='__main__':main()
