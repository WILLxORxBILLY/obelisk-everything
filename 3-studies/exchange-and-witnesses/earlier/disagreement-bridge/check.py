"""Exact controls for the retained comparison bit. No numerical state simulator."""
from fractions import Fraction as F
from itertools import combinations, product
from collections import Counter
from math import prod

a, b = F(1,2), F(3,4)
A,B,C,I = (a,a),(b,b),(a,b),(b,a)
zero,half,one = F(0), F(1,2), F(1)
directions = [(one,zero,zero),(zero,one,zero),(zero,zero,one),
              (F(3,5),F(4,5),zero),(F(2,3),F(2,3),F(-1,3))]
weights = (half,b/(2*(a+b)),a/(2*(a+b)))
assert sum(weights) == 1 and all(sum(c*c for c in v)==1 for v in directions)


def raw(u,v):
    return ((1+u)/2)*((1-v)/2) + ((1-u)/2)*((1+v)/2)


def output(x,y,d,e):
    total = zero
    for j in range(3):
        u,v=x*d[j],y*e[j]
        values = raw(u,v), 1-raw(u,u), 1-raw(v,v)
        total += sum(w*z for w,z in zip(weights,values))/3
    return total


def support():
    for point in (A,B,C,I):
        rates = {output(*point,d,d) for d in directions}
        expected=half+F(int(point==I),192)
        assert rates == {expected}
        print('depths', *(str(x) for x in point),'rate',expected)
    first = [A,B,C]
    second = [I,C,C]
    def unlinked(row):
        d = directions[0]
        return sum(output(x,y,d,d) for (x,_),(_,y) in product(row,repeat=2))/9
    def linked(row):
        d=directions[0]
        return sum(output(x,y,d,d) for x,y in row)/3
    assert unlinked(first)==unlinked(second)==half+F(1,1728)
    assert linked(first)==half and linked(second)==half+F(1,576)
    print('Same position',linked(first),linked(second),'| independent positions',unlinked(first),unlinked(second))
    # Misaligned directions. Both radii are correct and the site is on the interface.
    wrong = output(*A,directions[0],directions[1])
    assert wrong == half+F(1,48)
    print('Misaligned control A',wrong,'| false positive excess',wrong-half)


def network(step):
    edges=[(i,(i+1)%5) for i in range(5)]+[(5+i,5+(i+step)%5) for i in range(5)]
    edges += [(i,5+i) for i in range(5)]
    rows=[[i for i,e in enumerate(edges) if j in e] for j in range(10)]
    matchings=[set(m) for m in combinations(range(15),5)
               if all(len(set(t)&set(m))==1 for t in rows)]
    rates={(p,i):output(*p,directions[i%5],directions[i%5])
           for i in range(15) for p in (A,B,C,I)}
    hist = Counter()
    results = []
    for r,v in product(matchings,repeat=2):
        points=[(b if i in r else a,a if i in v else b) for i in range(15)]
        for t in rows:
            assert sorted(points[i][0] for i in t)==[a,a,b]
            assert sorted(points[i][1] for i in t)==[a,b,b]
        pooled=sum(rates[p,i] for i,p in enumerate(points))/15
        count=points.count(I)
        assert 192*15*(pooled-half)==count
        assert 15*15*(pooled-half)==sum(max(0,(x*x-y*y)/4) for x,y in points)
        hist[count]+=1
        results.append(pooled)
    assert hist==({0:30,1:30,2:20,3:30,5:11} if step==1 else {1:30,5:6})
    print(['','Prism','Petersen'][step],'| histogram',dict(sorted(hist.items())),'| minimum bit rate',min(results))
    return [hist[i] for i in range(16)]


def decode(hist):
    n=len(hist)-1
    k=192*n
    # Integrate the conditional all-zero probability over all valid assignments.
    # Invalid proposals contribute zero, including in the uniform denominator.
    probability = sum(amount * half**(k*(n-c))*F(95,192)**(k*c)
                      for c,amount in enumerate(hist) if amount)/4**n
    t = F(95,96)**k
    assert 4**n*t<1
    x = probability * 4**n * 2**(k*n)
    assert (x>=1) == (hist[0]>0)
    decoded = []
    for _ in range(n+1):
        m = x.numerator//x.denominator
        decoded.append(m)
        x=(x-m)/t
    assert x==0 and decoded==hist
    print('Recovered all',len(decoded),'counts | zero-interior count',decoded[0])


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Enable Python assertions')
    print('Probabilities for cross, swap twice, site twice',*(str(w) for w in weights))
    support()
    for s in (1,2):
        decode(network(s))
    print('All rational controls passed.')
