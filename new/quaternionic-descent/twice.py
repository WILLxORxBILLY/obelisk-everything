"""Two exposures. Exact native orbits on Bell labels and tight adversary tables."""
from collections import Counter,defaultdict
from fractions import Fraction as F
import sys
from bank import here,axes,actors,q,V,B
from locator import t,menus
from occurrence import rpc
from calibration import J,X,Z
assert __debug__
d=16

def make():
    src=(here/'native-bank.obl').read_text().split('case bank =')[0]
    src+='case labels = ['+', '.join(f'g{x}' for x in V)+']\n'
    src+='read first = compare(g1, labels)\n'
    operations='['+', '.join(f'turn(g{x})' for x in V if x)+']'
    src+=f'polar = compile(labels, first, {operations})\nprove reversible(labels, polar, first, {operations})\n'
    # The affine correction for a symmetric generator is an actual "other".
    src+='case shifted = ['+', '.join(f'other(turn(g33, g{x}), g33)' for x in V)+']\n'
    for a in axes:src+=f'read h{a} = compare(g{a}, shifted)\n'
    src+='case addresses = [g0, g39]\nread l = compare(g33, addresses)\n'
    src+='refute covers([0, 0], l)\nprove covers(l, [0, 1])\n'
    return src

def verify(exe):
    path=here/'twice.obl'
    assert path.read_text()==make()
    p=rpc(exe,path)['values']
    assert p['polar']['class_of']==list(V) and p['polar']['is_reversible']
    T=dict(zip(range(1,256),p['polar']['transitions'],strict=True))
    aff={}
    for a,P in T.items():
        assert P==[x^a if B(a,x) else x for x in V]
        aff[a]=[x^(0 if q(a) else a) for x in P]
        assert all(q(x)==q(y) for x,y in enumerate(aff[a]))
        assert all((x==y or (x^y)==a) for x,y in enumerate(aff[a]))
    assert all(aff[x^y][x]==y for x in V for y in V if x!=y and q(x)==q(y))
    for a in axes:
        assert p[f'h{a}']==[B(a,x) for x in aff[33]]
    for tag,menu,expect in zip('RHC',menus,[[1,120,135],[1,119,136],[120,136]]):
        rest=set(V); parts=[]
        while rest:
            x=min(rest)
            live=[x]
            rest.remove(x)
            for z in live:
                for a in menu:
                    y=aff[a][z]
                    if y in rest:
                        live.append(y)
                        rest.remove(y)
            parts.append(live)
        assert sorted(map(len,parts))==expect
        assert all(len({q(z) for z in part})==1 for part in parts)
        if tag!='C':assert [0 if tag=='R' else t] in parts
        print(tag,'exact tensor-square orbits',expect)
    # Compute each grade of the Bell basis in the original signed calibration.
    bell=[[(i,r,s) for i,(r,s) in enumerate(J[x])] for x in V]
    assert all({(r,i,s) for i,r,s in b}=={(i,r,s*(-1)**q(x)) for i,r,s in b} for x,b in enumerate(bell))
    assert X[t]==1 and Z[t]==1
    return bell

def survival(bell,block,sector):
    # Square norms of projections of each dephased Bell input back on the
    # specified swap type. Remove the protected line if this is the other part.
    size=len(sector)
    sigma=(-1)**q(sector[0])
    protected=0 if size==135 else t if size==119 else None
    if size==1:
        counts=Counter((i//block,r//block) for i,r,s in bell[sector[0]])
        return F(sum(n*n for n in counts.values()),d*d)
    total=F(0)
    for x in sector:
        b=bell[x]
        assert (-1)**q(x)==sigma
        same=sum(i//block==r//block for i,r,s in b)
        total+=F(d+same,2*d)
        if protected is not None:
            entries={(i,r):s for i,r,s in bell[protected]}
            v=defaultdict(int)
            for i,r,s in b:v[i//block,r//block]+=s*entries.get((i,r),0)
            total-=F(sum(a*a for a in v.values()),d*d)
    return total/size

def certify(bell):
    pos=[x for x in V if not q(x)]
    others=[a for a in actors if a!=t]
    S=[[0],actors,pos[1:],[t],others,pos]
    for k in [1,2,4,8,16]:
        table=[survival(bell,k,L) for L in S]
        r,w,u,h,y,v=table
        assert f"| {k} | {u} | {y} |" in (here/"TWICE.md").read_text()
        assert r==h==F(k,d)
        assert w==F(1,2)+F(k-1,2*(d-1)) and u>=w and v>=w and y>=h
        print('k',k,'sector survival T+, wedge, sym*, T-, wedge*, sym',*table)
        # Real Pareto support at both endpoints.
        for a in (F(8,9),F(1)):
            A=a/d
            C=a*r+(1-a)*w
            assert d*(w-r)*A+C==w
    assert F(1,18)==F(8,9)/16 and F(1,32)==F(1,2)/16
    print('minimax accept on replacement R H C',F(1,18),F(1,32),F(15,32))
    print('optimal R joint null at weight 8/9, k=1',F(8,9)/16+F(1,9)/2)

if __name__=='__main__':certify(verify(sys.argv[1]))
