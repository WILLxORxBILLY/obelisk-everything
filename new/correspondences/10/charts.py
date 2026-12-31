"""Source chart audit. A generated mask has no extra actuator permission."""
from itertools import combinations,product
from functools import reduce
from operator import xor
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from native import run,digest
B={6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def lin(A,x):return reduce(xor,(v for i,v in enumerate(A) if x>>i&1),0)
def cross(b,p,q,r,s):return b(p,r)+2*b(p,s)+4*b(q,r)+8*b(q,s)
def chart(n):
    V=range(1<<n);A=B[n]
    b=lambda p,q:(lin(A,p)&q).bit_count()%2
    assert {lin(A,p) for p in V}==set(V)
    E=[1<<i for i in range(n)];U=[14,13,11,7]+E[4:]
    table=[[b(p,q) for p in E] for q in E]
    assert table==list(map(list,zip(*table))) and all(not b(x,x) for x in V)
    ports=['e'+str(i) for i in range(n)]
    L=['model Chart { port ['+','.join(ports)+'] compare = '+str(table)+' }']
    known={p:s for p,s in zip(E,ports)}
    def name(p):
        if p not in known:
            i=p&-p
            if p==0:expr='other(e0,e0)'
            else:expr=f'other({name(i)},{name(p^i)})'
            known[p]=f'w{p}';L.append(known[p]+' = '+expr)
        return known[p]
    vol=next(p for p in V if lin(A,p)==51)
    path=[7,39,103,71,7] if n==8 else [7,39]
    full=lambda ps:all(b(i,j) for i,j in combinations(ps,2))
    def completions(p,q):return [r for r in V if full([p,q,r,p^q^r^vol])]
    panel=[];expected=[]
    def ask(a,c,k):
        panel.append(f'compare({a},{c})');expected.append(k)
    w=name(7);size=[]
    for k,(p,q) in enumerate(zip(path,path[1:])):
        assert b(p,q)
        L.append(f'y{k} = turn({name(p^q)},{w})');w=f'y{k}'
        for e in E:ask(w,name(e),b(e,q))
        size.append(len(completions(p,q)))
    print(n,'volume',vol,'ordered completions by step',size)
    assert size==([0] if n==6 else [0,32,0,0])
    for frame in E,U:
        K=[ps for ps in combinations(frame,4) if full(ps)]
        print('resident complete charts',K)
        assert all(reduce(xor,ps)!=vol for ps in K)
        for p in frame:
            assert b(7,p)==b(p,7)
        for u in [7,39]:
            assert reduce(xor,(p for p in frame if b(p,u)),0)==lin(A,u)
    p,q=next((p,q) for p,q in combinations(V,2) if b(p,q) and b(vol,p) and b(vol,q)) if n==6 else (39,103)
    r=completions(p,q)[0];chosen=(p,q,r,p^q^r^vol)
    charts={15:chosen}
    for r,s in product(V,repeat=2):
        if not b(r,s):continue
        J=(p,q,r,s);d=cross(b,*J)
        if d in charts or len({lin(J,i) for i in range(16)})!=16:continue
        charts[d]=J
        if len(charts)==16:break
    assert len(charts)==16
    print('selected',chosen,'patterns',len(charts))
    for mask in range(16):
        g=charts[mask]
        assert len({lin(g,i) for i in range(16)})==16
        for i,j in combinations(range(4),2):ask(name(g[i]),name(g[j]),b(g[i],g[j]))
        assert cross(b,*g)==mask and b(*g[:2])==b(*g[2:])
        # Literal Pauli commutators, with central squares normalized by a phase.
        def word(u):
            z=sum((sum(table[j][i]*((u>>j)&1) for j in range(i))%2)<<i for i in range(n))
            return ''.join('IXZY'[(u>>i&1)+2*(z>>i&1)] for i in range(n))
        for i,u in enumerate(g):L.append(f'a{mask}p{i} = word("{word(u)}")')
        for i,j in [(0,2),(0,3),(1,2),(1,3),(0,1),(2,3)]:
            a=f'a{mask}p{i}';c=f'a{mask}p{j}'
            panel.append(f'enact(enact(enact({a},{c},{a}),{c}),"sign")')
            expected.append(b(g[i],g[j]))
        for signs in product([1,-1],repeat=4):
            uv={i^j:a*c for i,a in zip(g[:2],signs[:2]) for j,c in zip(g[2:],signs[2:])}
            assert len(uv)==4
            ratios={(-1)**b(i,j) for i in g[:2] for j in g[2:]}
            assert ratios==({1} if mask==0 else {-1} if mask==15 else {-1,1})
    L.append('omega = other(other('+name(p)+','+name(q)+'),other('+name(chosen[2])+','+name(chosen[3])+'))')
    t=list(map(int,Path('trace.txt').read_text().strip()));assert len(t)==512
    h=[];words=[]
    for i in range(512):
        x=sum(t[(i+j)%512]<<k for k,j in enumerate([0,4,2,8,6,10,1,3][:n]))
        w=reduce(xor,(t[(i+j)%512] for j in (0,4,6,10)))
        assert b(vol,x)==w
        h.append(w);words.append(x);ask('omega',name(x),w)
    assert sum(h)==256
    L.append('read audit = ['+','.join(panel)+']')
    return '\n'.join(L)+'\n',expected,words,h
if __name__=='__main__':
    for n in [6,8]:
        src,answer,_,_=chart(n);p=Path(f'Rank{n}.obl')
        if '--write' in sys.argv:p.write_text(src)
        assert p.read_text()==src
        print('source',digest(src),'answers',len(answer))
        if len(sys.argv)>1:
            assert list(map(int,run(src)['audit']))==answer
            print('PASS native',n)
