"""Ask for an admissible 6+6 transfer on the paired terminal bank."""
from pathlib import Path
exec(Path('../../descent/native.py').read_text().split('def nest(m)')[0])
import numpy as np
from fractions import Fraction as F
D=range(16)
def route(r,dtype):
    # Reserve the 16 pass directions. Fill sector-constrained addresses first.
    k=dtype; dom=list(itertools.product(D,D))
    reserved={(i,15):(0,i) for i in D}
    out=dict(reserved)
    def sector(x):return min(x//k,2)
    for s in (0,1,2):
        pool=[p for p in dom if p not in set(out.values()) and (s==2 or sector(p[1])==s)]
        free=[p for p in dom if p not in out and r[p]==s]
        assert len(free)<=len(pool)
        print('sector',s,'requested',len(free),'available',len(pool))
        out.update(zip(free,pool))
    assert len(out)==len(set(out.values()))==256
    assert all((out[p][0]==0)==(p[1]==15) for p in dom)
    assert all(r[p]==2 or sector(out[p][1])==r[p] for p in dom)
    return [16*out[p][0]+out[p][1] for p in dom]
for k in 'EU':
    turns=test('Effect'+k,Path('../../returning/data/Effect'+k+'.obl').read_text())
    words=json.loads(Path('../../returning/data/routes.json').read_text())['words']
    src=Path('../../returning/data/Offset'+k+'.obl').read_text()
    u=test('Offset'+k,src)
    rows=[sum(u['v'+str(j)][i]<<j for j in range(4)) for i in range(256)]
    pos=[sum(u['s'+str(j)][i]<<j for j in range(4)) for i in range(256)]
    assert set(zip(rows,pos))==set(itertools.product(D,D))
    assert all(sum(turns['effect'+str(j)][x] for x in words[str(t)])%2==(t>>j&1)
        for t in D for j in range(4))
    for a,f in [('first',lambda j:j<5),('second',lambda j:5<=j<10),('seam',lambda j:j==10)]:
        src+='read '+a+' = '+line(int(f(j)) for j in pos)+'\n'
    src+='''read joiner = change(seam,v3)
read left = other(first,joiner)
read right = other(second,other(seam,joiner))
read active = other(left,right)
prove force(seam,1,left,"free")
refute covers([first,second,seam],left)
prove covers([first,second,seam,v3],left)
prove derive([first,seam,v3],left)
prove derive([second,seam,v3],right)
prove covers([first,second,seam],active)
'''
    v=test('Boundary'+k,src)
    assert all(x+y<=1 for x,y in zip(v['left'],v['right']))
    bank={p:0 if a else 1 if b else 2 for p,a,b in zip(zip(rows,pos),v['left'],v['right'])}
    if k=='E':base=bank
    else:assert bank==base
assert all(bank[i,j]==(0 if j<5 else 1 if j<10 else int(i<8) if j==10 else 2)
           for i,j in itertools.product(D,D))
save('routes',{'transient':route(bank,6),
    'constant':route({(i,j):min(j//4,2) for i in D for j in D},5)})
save('receipts',receipts)

# Disjoint-support rank transition search using only integral capacity inequalities.
sizes=[(a,b) for a in range(1,16) for b in range(a,17-a)]
def edges(s,k):
    # threshold e < 1/k
    a,b=s
    for c,z in sizes:
        if c+z>16:continue
        # Input and output can exchange order.
        for r,t in [(c,z),(z,c)]:
            # strict caps imply these minima on the two tag ranks
            ra=(a*k)//(k+1)+1;rb=(b*k)//(k+1)+1
            u,v=2*r-int(r!=8),2*t-int(t!=8)
            w=(16-a-b)
            need=16 if not w else 17-((w*k+(k-2))//(k-1))
            if 2*ra<=u and 2*rb<=v and 2*need<=u+v:
                yield (c,z)
for k in [5,4]:
    cur=set(sizes)
    for i in range(11):
        cur={d for s in cur for d in edges(s,k)
             if s!=(8,8) and not (s==d==(6,6) and k==4)}
    assert not cur
    print('rank relaxation below 1/'+str(k),'no 11-step survivor with stated exclusions')

for e in [F(1,5),F(21,100),F(6,25),F(249,1000)]:
    a,b,c=F(6,5),2-6*e,5*e-1
    small=[a]*5+[0]
    large=[(6-b)/5]*5+[b]
    tr=[c]+[1-e]*5
    assert sum(small)==sum(large)==6 and sum(tr)==4 and min(tr)>=0
    # Aligned purification assumes a fixed orthogonal flag per direction.
    assert (small[0]*large[0])*25/36==F(2,3)+e
    for x in (0,1):
        vals=[small,large] if x==0 else [large,small]
        total=vals[0][:5]+vals[1][:5]+[b+c]+tr[1:]
        assert sum(total)==16 and max(abs(q-1) for q in total)==e
    print('two rank-six inputs, four transient',e,'squared overlap',F(2,3)+e)
assert 4*F(5,4)==5 and 8*F(3,4)==6
print('two rank-five inputs, six transient, defect 1/4 and overlap 1')

# Complete signed plane rotations. Represent alpha, gamma by Pythagorean triples.
def rot(a,b):
    return np.array([[a,-b],[b,a]],dtype=np.int64)
for a,b,c,g,u,v in [(1,0,1,40,9,41),(40,9,41,40,9,41),(40,9,41,12,5,13),
                     (99,20,101,24,7,25),(60,11,61,40,9,41)]:
    assert a*a+b*b==c*c and g*g+u*u==v*v and u*a>=b*g and 16*a*a>15*c*c
    # Order the selected line and perpendicular frame by tag.
    Ua=[rot(a,b),rot(b,a)]
    Vg=[rot(g,u),rot(u,g)]
    for q in D:
        passindex=7 if q<8 else 8
        assert int(Ua[q//8][0,passindex-7])**2==a*a
    for e in [F(0),F(1,10),F(1,5)]:
        s=F(2*g*u,v*v)
        f=(7+e+(1-e)*s)/8
        t=(7+e+(1-e)*F(2*a*b,c*c))/8
        loss=(1-e)*F((u*a-b*g)**2,8*v*v*c*c)
        assert 2*loss*(1-e)*F((g*a-u*b)**2,v*v*c*c)==4*(f-t)**2
        assert (s==F(2*a*b,c*c))==(loss==0)
        for j in (0,1):
            for sector in (0,1):
                col=Vg[j][:,sector]
                result=Ua[j].T@col
                assert (1-e)*F(int(result[1-sector])**2,8*v*v*c*c)==loss
                assert F(int(col@Vg[1-j][:,sector]),v*v)==s
        print('h,f,balance,lambda',F(a*a,c*c),f,e,1-2*loss)
# Robust block parameters in all three live branches of B.
from math import factorial
for e,h,f,critical,d in [
    (F(0),F(1),F(9,10),F(7,8),F(1,40)),
    (F(1,10),F(49,50),F(19,20),F(919,1000),F(1,50)),
    (F(23,100),F(1),F(1),F(19,20),F(1,20))]:
    cap=(8*critical-7-e)/(1-e)
    assert cap>=0 and cap**2>=4*h*(1-h) and f-critical>=d
    if e>=F(1,5):assert critical**2>=F(2,3)+e
    t=min((F(1,4)-e)/32,(h-F(15,16))/8,d*d/16)
    if e<F(1,5):t=min(t,(F(1,5)-e)/32)
    assert 0<t<=F(1,128)
    a=t**4/1024
    eta=a**24/2
    assert 2*eta==a**24 and eta==t**96/(2**241)
    assert 16*48*a<t**4
    assert 16*t*t<1-F(4,5)*(1+e)
    assert 1-e-2*t*t>F(3,4)
    if e<F(1,5):assert 5*(1-e-2*t*t)>4
    assert d>4*t and (d-4*t)**2>t/4
    calls=11*((8*eta.denominator+eta.numerator-1)//eta.numerator)
    assert eta*(calls//11)>=8
    if e==F(23,100):
        assert calls==88*2**241*6400**96
    print('robust',e,h,f,'t',t,'digits of sufficient contacts for 0.01',len(str(calls)))
assert sum(F(8**i,factorial(i)) for i in range(12))>1600
