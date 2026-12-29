"""The 14 attained records, stored in a bank on which the unique shift acts."""
from pathlib import Path
import sys, runpy
if not __debug__: raise RuntimeError('Enable assertions')
root=Path(__file__).resolve().parent
d=runpy.run_path(str(root/'build.py'))
L=d['focus']
rows=sorted(L)
Y=d['Y']
def project(s,t):return s+8*(t>>1)
codes=[project(*st) for st in rows]
assert len(set(codes))==14
assert [(r,u) for r in range(8) for u in range(8)
        if all((s^r,t^u) in L for s,t in rows)]==[(0,0),(1,1)]
assert all(project(s^1,t^1)==project(s,t)^1 for s,t in rows)
def source():
    bank=d['bank']()[0]
    a,b=bank.split('case x = ')
    rest=b[b.index('read onebit'):b.index('refute covers')]
    states=['s']*len(codes)
    for i,x in enumerate('bcdea'):
        for j,k in enumerate(codes):
            if k>>i&1:states[j]=f'turn({x},{states[j]})'
    src=a+'case x = '+d['star']['encode'](states)+'\n'+rest
    src+="""
read base = other(other(twobit,zbit),other(change(onebit,other(twobit,zbit)),change(onebit,change(twobit,zbit))))
read arm = other(choice,base)
read active = other(other(twobit,zbit),change(twobit,zbit))
read touch = other(other(onebit,zbit),wbit)
case shifted = """+d['star']['encode']('turn(b,'+s+')' for s in states)+"""
read first = compare(p,shifted)
read last = other(other(other(other(compare(s,shifted),first),compare(q,shifted)),compare(r,shifted)),compare(v,shifted))
read newchoice = other(other(compare(v,shifted),last),change(zbit,last))
read newbase = other(other(twobit,zbit),other(change(first,other(twobit,zbit)),change(first,change(twobit,zbit))))
read nextarm = other(newchoice,newbase)
read nexttouch = other(other(first,zbit),last)
read zero = other(first,first)
prove perp([onebit,twobit,zbit,high,wbit])
prove force(zero,0,other(nextarm,other(arm,active)),0)
prove force(zero,0,other(touch,nexttouch),1)
prove force(arm,0,nextarm,"free")
refute covers(arm,nextarm)
prove derive([arm,active],nextarm)
refute reuse(x,arm,[turn(b)])
prove compile(x,arm,[turn(b)],3)
prove reuse(x,[arm,active],[turn(b)])
prove reuse(x,touch,[turn(b)])
prove compile(x,touch,[turn(b)],2)
"""
    return src
examples=['Orbit']
def verify(name,values):
    assert (root/'Orbit.obl').read_text()==source()
    for i,k in enumerate(['onebit','twobit','zbit','high','wbit']):
        assert values[k]==[s>>i&1 for s in codes]
    for step in (0,1):
        prefix='next' if step else ''
        assert values[prefix+'arm']==[int(Y[s^step]!=t^step) for s,t in rows]
        assert values[prefix+'touch']==[((s>>2)^s^(t>>2)^step)&1 for s,t in rows]
    print('All 14 projected states and both observables before and after the unique nonidentity translation')
if __name__=='__main__':
    if sys.argv[1:]==['--write']:(root/'Orbit.obl').write_text(source())
    assert (root/'Orbit.obl').read_text()==source()
