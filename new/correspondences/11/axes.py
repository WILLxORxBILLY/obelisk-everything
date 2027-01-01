"""Check the exceptional K10 closure, the reduction rules and actual roster reads."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from native import *
from square import star,extensions
hit=lambda x,y:b(8,x,y)
W0={lin(star,i) for i in range(16)}
Z0={z for z in range(256) if not any(hit(z,g) for g in star)}
H0={96}|{96^g for g in star}
S0=W0-H0-{0}
def close(A):
    C=set(A);todo=list(C)
    while todo:
        x=todo.pop()
        T={x^y for y in C if hit(x,y)}-C
        C.update(T);todo.extend(T)
    return C
def check():
    print('H',sorted(H0),'Z',sorted(Z0))
    faces=[set(t) for t in combinations(sorted(Z0),5) if all(hit(x,y) for x,y in combinations(t,2))]
    assert len(faces)==6
    for L in faces:
        lock=S0|(Z0-L-{0})|{x^y for x,y in product(H0,L)}
        example={96^y for y in L}
        assert len(lock)==45 and close(S0|example)==lock and not lock&H0
        # All outsiders correspond to a four-set in the ten-axis presentation.
        axes=sorted(H0)+sorted(L)
        assert {x^y for x,y in combinations(axes,2)}==lock
        assert {x^y^z^t for x,y,z,t in combinations(axes,4)}==set(range(1,256))-lock
        assert len(close(lock|{96}))==255
        print('locked',sorted(L),'external',sorted(example))
    census=Counter()
    for F in extensions():
        vol=lin(F,255)
        sub=close(F)
        full=close(sub|{vol})
        assert len(sub)==36 and len(full)==45 and not full&H0
        census[tuple(sorted({96^x for x in F[4:]+[vol]}))]+=1
    assert len(census)==6 and set(census.values())=={15}
    print('PASS 90 K9 to K10 extensions',sorted(census.values()))
    for s,t,m in product([0,1],repeat=3):
        F=[S0,H0]
        out={x^y for x,y in product(F[s],F[t]) if hit(x,y)^m}
        assert out-{0}==(set() if s*t*m else F[s^t^m])
    for a in [96,96^9,3^9,9]:
        c=close(S0|{a});print('seed',a,len(c),'true axes',len(c&H0),'hits',sum(hit(a,s) for s in S0))
    for panel in [[2,8,16,128],[14,11,16,128]]:
        f=lambda x:sum(hit(t,x)<<i for i,t in enumerate(panel))
        assert len({f(z) for z in Z0})==16 and f(96)
        print('panel',panel,'true',f(96),'stop twin shift',next(z for z in Z0 if f(96^z)==0))
    # Basis-independent syndrome check, including all 245 single seeds.
    d=Counter()
    for t in set(range(1,256))-S0:
        c=close(S0|{t});d[len(c),len(c&H0),sum(hit(t,x) for x in S0)]+=1
    print('single',sorted(d.items()))
def source():
    L=[Path('Header8.txt').read_text().strip(),'p0 = other(left,left)']
    for x in range(1,256):
        i=x.bit_length()-1;L.append(f'p{x} = other(e{i},p{x^(1<<i)})')
    ans=[];reads=[]
    def ask(a,t,x,y):
        reads.append(f'compare({a},{t})');ans.append(hit(x,y))
    for i,z in enumerate(sorted(Z0)+[None]):
        x=96^z if z is not None else 0
        L.append(f'y{i} = '+(f'turn(p{x},aux)' if x else 'aux'))
        L.append(f'd{i} = other(y{i},aux)')
        L.append(f'r{i} = '+(f'turn(p{x},y{i})' if x else 'aux'))
        for j,k in enumerate([2,8,16,128,14,11,16,128]):
            ask('d'+str(i),['e1','e3','e4','e7','u0','u2','u4','u7'][j],x,k)
        for g in sorted(S0):ask('d'+str(i),'p'+str(g),x,g)
        for k in range(8):ask('r'+str(i),'e'+str(k),3,1<<k)
    for x in (96,105,10,9):
        for g in sorted(S0):ask(f'p{x}',f'p{g}',x,g)
    L.append('read echoes = '+vector(reads))
    return '\n'.join(L)+'\n',ans
if __name__=='__main__':
    check()
    src,ans=source();p=Path('Echo.obl')
    if '--write' in sys.argv:p.write_text(src)
    assert src==p.read_text()
    print(sha(src),len(ans))
    if len(sys.argv)>1:
        v=run(src)
        assert v['echoes']==ans
        print('PASS native E/U response')
