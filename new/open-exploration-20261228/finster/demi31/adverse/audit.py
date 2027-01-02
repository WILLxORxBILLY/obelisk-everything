"""Read ledger without running the bisection code. Exact rational checks only."""
from csv import reader
from decimal import Decimal
from fractions import Fraction as F
from itertools import product
from pathlib import Path

if not __debug__:
    raise RuntimeError('Assertions required')

def bracket(z):
    # Decimal chooses the candidate. Squaring rational endpoints decides.
    n = 10**17
    z = F(z)
    i = int((Decimal(z.numerator)/Decimal(z.denominator)).sqrt()*n)
    a,b = F(max(0,i-1),n),F(i+1,n)
    assert a*a<=z<=b*b
    return a,b

def sweep(boxes,xend,yend):
    cuts = sorted({p for x,X,_,_ in boxes for p in (x,X)})
    assert cuts[0]==0 and cuts[-1]==xend
    for lo,hi in zip(cuts,cuts[1:]):
        frontier = F(0)
        for y,Y in sorted((y,Y) for x,X,y,Y in boxes if x<=lo and hi<=X):
            assert frontier==y and Y>y
            frontier = Y
        assert frontier==yend

def interior(a,b,c,d):
    if c>b:
        return 1
    a,d = max(a,c),min(b,d)
    scale = (188-42*c)/125
    q = F('0.447376')+F('.29632')*a+F('.051096')*c+F('.021056')*c*c
    q -= (F('1.5')+b-2*c)/200
    if q>scale**2:
        return q-scale**2
    s = max(F(0),a*a-d*d)/(4*(1+b+bracket(1+b)[1]))
    h0 = 8*(3+a-s)
    w1,w2 = (1+a-s)/2,(1+b-s)/2
    def f(h,B,n,mix=True):
        options = [F(0),h+B-n*(129*b+21*d)/100,16*(h+B)/25-12*n*(b+d)/25]
        if mix:
            options.append((2700*h+1664*B-n*(1248*b+2802*d))/10000)
        return max(options)/10
    z1,z2 = bracket(5*w1)[0],bracket(5*w2)[1]
    f1 = min(f(min(10+12*w1,10+4*z1+2*w1),s*983/100,10),
             f(h0-max(1,(1-z2)**2),s*9959/500,15))
    f2 = min(f(F(32,3),0,6),f(h0-max(4*w2+F(20,3),8*w2+F(8,3)),s*3959/250,14))
    left = {}
    for j in (1,2,3,4,5):
        lost = ((2*j+4)*(1+w2) if w2*j>j+4 else
                j+(j+4)*w2+2*bracket(j*(j+4)*w2)[1])
        val = f(h0-lost,s*(12000-2041*j)/500,16-j,j<=2)
        left[j] = scale-max(val,{1:f1,2:f2}.get(j,0))
    left[6] = scale
    caps = [0]+[k*max(left[j]/j for j in range(k,7)) for k in range(1,5)]+[scale]
    return q-min(scale*caps[1],sum((caps[i]-caps[i-1])**2 for i in range(1,6)))

def wedge(d,e,t,u):
    corners = [F('1.5')+x*(y-1) for x,y in product((d,e),(t,u))]
    a,b = min(corners),max(corners)
    s = t*(a+F('1.5')-e)/(4*(b+1+bracket(b+1)[1]))
    z = t-1-s
    W = F('1.25')+e*z/2
    assert W>=1
    root = bracket(5*W)[int(z>=0)]
    h = z+10*z/(root+F('2.5'))
    p = (64*h+F('629.12')*s+480*(2-u))/1000
    f = max(F(0),p,(13*p+37*F('.014')*(h+15))/50)
    r = 23+8*(a-s*d)
    x = F('1.5')-d
    y = (16*(r+F('19.918')*s*d)-180*(b+x))/250
    k = min(F('.72'),f,max(F(0),y,(13*y+37*F('.014')*(r-22*x-x/2))/50)/e)
    return F('.29132')*t+2*k-F('1.077')-e*((F('.336')-k)**2+k*k)

boxes = {'bulk':[], 'corner':[]}
rows = reader(Path(__file__).with_name('cells.csv').read_text().splitlines())
next(rows)
for name,a,A,g,G,rule,margin in rows:
    box = tuple(map(F,(a,A,g,G)))
    assert box[0]<box[1] and box[2]<box[3]
    gap = (interior if name=='bulk' else wedge)(*box)
    assert gap>0 and int(margin)>0,(name,box,gap)
    boxes[name].append(box)
sweep(boxes['bulk'],7,F(5,4))
sweep(boxes['corner'],F(1,4),5)
print('second rational pass and exact coverage',len(boxes['bulk']),len(boxes['corner']))

# Independently enumerate the finite sign facts used in the written proof.
E = [e for e in product((-1,1),repeat=5) if sum(e)%4==1]
dot = lambda v,w:sum(a*b for a,b in zip(v,w))
assert len(E)==16
for e in E:
    nbr = [h for h in E if dot(e,h)==1]
    assert len(nbr)==10 and tuple(map(sum,zip(*nbr)))==tuple(2*i for i in e)
    for i,j in product(range(5),repeat=2):
        assert sum(h[i]*h[j] for h in nbr)==12*(i==j)-2*e[i]*e[j]
    for h in nbr:
        both = [q for q in nbr if dot(q,h)==1]
        assert len(both)==6 and tuple(map(sum,zip(*both)))==tuple(i+j for i,j in zip(e,h))
# Common Clifford star, all ten words. The pairwise projected inequality fails.
P = [(i,eps) for i in range(5) for eps in (-1,1)]
def lift(i,eps):
    r = [F(-21,2000)+max(F(0),(1+eps*h[i])**2-F(3,2))/10 for h in E]
    l = (1-8*min(r))/8
    assert max(r)>l>min(r)
    return [min(l,x) for x in r]
V = [lift(*p) for p in P]
assert all(sum(v)==1 for v in V)
assert set(map(sum,zip(*V)))=={F(5,8)}
def res(i,j):
    return F('.14')+8*(i==j)-F('.315')-10*dot(V[i],V[j])
assert res(0,2)==F('-.8')
assert sum(res(i,j) for i,j in product(range(10),repeat=2))==0
print('16 roots, 160 ordered neighbor rows, signed lifts, W pair residual',res(0,2),'W population residual 0')
