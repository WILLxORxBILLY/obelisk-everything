"""Reconstruct the lap, its cut forms and the separate two-profile signed implementation."""
from pathlib import Path
import sys,os,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from core import *
def main():
    w,A,F,G,d=bank()
    orbit=[int(s,16)for s in w['initial']]
    D=[x^orbit[0]for x in orbit]
    assert D==[lin([576,640,768],j) for j in range(8)]
    assert all(not par(a&f)for f in F for a in D)
    U=[D[i]for i in (1,2,4)]
    s=unit(2*d)
    assert span([row(a,d)for a in A+U])[0]==530
    assert [i for i,g in enumerate(G)if len(list(bits(g)))==1][:2]==[0,1]
    assert [i for i,f in enumerate(F) if par(s&f)]==[1]
    assert all(not par(row(s,d)&a)for a in U)
    L=[(g&(unit(i)-1))|unit(i)for i,g in enumerate(G)]
    _,decode=span(A)
    rem,x0=decode(orbit[0]);assert not rem
    init=x0
    def cost(order):
        R=0;costs=[]
        for j in order:
            R|=unit(j)
            costs.append(span([G[i]&~R for i in bits(R)if G[i]&~R])[0])
        return [0]+costs
    std=list(range(527))
    opt=[0,1]+[a for i in range(2,524,2)for a in [i+1,i]]+[524,525,526]
    # The final leaf 524 belongs to 526, so put 525 before it.
    opt[-3:]=[525,524,526]
    assert sorted(opt)==std and all(opt.index(i)<opt.index(j)for i,g in enumerate(G)for j in bits(g)if j>i)
    c=cost(std);o=cost(opt)
    assert Counter(c)=={0:2,1:264,2:262} and Counter(o)=={0:2,1:526}
    print('cut ranks',dict(Counter(c)),dict(Counter(o)))
    ext=A+[s];H=[mask(j for j,u in enumerate(ext) if par(row(a,d)&u)) for a in ext]
    n,dual=span(H);assert n==528
    def probe(k):
        rem,y=dual(k);assert not rem
        return y
    marker=[probe(k)for k in L]
    p=probe(unit(527)-1)
    assert p<unit(527)
    print('potential support',p.bit_count())
    # Pick a common readout for d1, clearing its values on the 528-space.
    v=unit(d+6)
    v^=lin(ext,probe(mask(j for j,a in enumerate(ext)if par(row(v,d)&a))))
    assert par(row(v,d)&D[1]) and all(not par(row(v,d)&u)for u in ext)
    def move(a,b):
        if a==b:return []
        if B(H,a,b):return [a^b]
        # Solve for one profile hot to a and b.
        _,sol=span([par(a&g)+2*par(b&g)for g in H])
        rem,z=sol(3);assert not rem
        return [a^z,z^b]
    routes=[move(a,b) for a,b in zip(marker,marker[1:]+marker[:1])]
    for j,route in enumerate(routes):
        z=marker[j]
        for a in route:z=turn(H,a,z)
        assert z==marker[(j+1)%527]
    print('route lengths',dict(Counter(map(len,routes))),'total per pass',7*527+sum(map(len,routes)))
    # Work in the 528-dimensional nondegenerate core with d1,d2,d4 appended.
    HH=H+[0,0,0];flag=unit(528)
    def pulse(x,m,j):
        a=unit(j)
        for u in [x,a,a^flag,x,a,a^flag]:m=turn(HH,u,m)
        return m
    x=init;sg=0;signs=[];hits=0;seen=set()
    for i in range(512):
        signs.append(sg)
        assert sg==i%2==par(x&G[524])==par(x&G[525])==par((x^init)&(unit(527)-1))
        assert sg==B(G,p,x^init)
        for j,g in enumerate(G):
            h=par(g&x);k=par(L[j]&x)
            seen.add((h,k,sg))
            if i<8 or i%32==0:
                state=pulse(x|((i%8)<<528),marker[j]|sg*flag,j)
                assert state==marker[j]|((sg^h*k)*flag)
            if h:
                sg^=k;x^=unit(j);hits+=1
            if i in (0,1,12,218,511):
                low=unit(j+1)-1
                boundary=fold(par(G[t]&x&~low)for t in bits(x&low))
                assert sg==boundary^par(init^x)
    assert (x,sg,hits)==(init,0,116092)and len(seen)==8
    old=Path('../17/atlas.json')
    if old.exists():assert json.loads(old.read_text())['sign']==signs
    print('lap 116092 hits, 512 signs, both single probes, 8 pulse cases, 5 complete cut traces')
    # Explicit twins at the unique split, from the actual profiles.
    assert G[0]==G[1] and par(G[0]&8)and par(L[0]&3)
    # Precomputed constants as bit masks of the physical 535-coordinate universe.
    data=dict(standard=c,optimized=o,order=opt,first=hex(orbit[0]),P=hex(lin(A,p)),read=hex(v),flag=hex(D[1]),
        initialMarker=hex(lin(ext,marker[0])),routes=[[hex(lin(ext,y))for y in r]for r in routes])
    src=json.dumps(data,separators=(',',':'))+'\n'
    if '--write'in sys.argv:Path('sign.json').write_text(src)
    assert Path('sign.json').read_text()==src
if __name__=='__main__':main()
