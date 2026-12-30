"""Independent exact reader. Uses rational intervals and chart interpolation."""
from fractions import Fraction as F
from itertools import combinations as comb,combinations_with_replacement as multi
from math import isqrt,prod
from collections import Counter
import csv
if not __debug__:raise SystemExit("assertions required")
charts=list(csv.reader(open("roots.csv")))
assert [c[:3] for c in charts]==[['1','0','1'],['1','1','2'],['2','0','inf']]
for i,l,u,*terms in charts:
    assert len(terms)==21 and min(map(int,terms))>0
    i=int(i)
    for v in range(25):
        a,b=(v,1) if i==2 else (int(l)+int(u)*v,1+v)
        # Homogenization avoids divisions even at chart edges.
        r=[a**4]*i+[b**4]*(4-i)
        h=sum(map(prod,multi(r,3)))
        e=sum(map(prod,comb(r,2)))
        w=a**i*b**(4-i)
        m=F(sum(r),4)
        f=F(7,50)*(m*m-w*w)+F(43,200)*sum((y-m)**2 for y in r)
        test=F(841,4)*e*f*f-(h-20*w**3-24*m*f)**2
        assert 40000*test==(a-b)**4*sum(int(c)*v**j for j,c in enumerate(terms))
print("PASS 25-node interpolation per chart via multiset sums")

def ceilroot(x,D=10**20):
    return F(isqrt(int(x*D*D))+1,D)
def floor12(x):
    return F((x*10**12).__floor__(),10**12)
def rows(name):return csv.reader(open(name+'.csv'))
boxes=[[F(k,10000) for k in map(int,row)] for row in rows("dual")]
# Check closed cover by slicing rather than rectangle areas.
edges=sorted(set(r[i] for r in boxes for i in (0,1)))
assert edges[0]==F(13,10) and edges[-1]==F(13,5)
for x,y in zip(edges,edges[1:]):
    t=0
    for c,d in sorted((c,d) for a,b,c,d,p,q in boxes if a<=x and y<=b):
        assert t==c<d
        t=d
    assert t==1
counts=Counter()
minimum={}
def record(key,value):
    assert value>0
    if key not in minimum or value<minimum[key][0]:
        minimum[key]=(value,n,word)
for n,((a,b,c,d,p,q),words) in enumerate(zip(boxes,rows("ledger"),strict=True),1):
    assert a<b and c<d and abs(p)<=F(2,5) and 0<q<=F(7,20)
    var=(471+130*b*b)/8
    V=ceilroot(var)-8-b
    cap=F(471,70*a)
    upper=floor12(cap)+F(1,10**12)
    tail=ceilroot(var,10**12)-8-b+floor12((F(51,50)-c*c+max(p*(upper-a),-p*b))/q)+F(2,10**12)
    assert upper>cap and tail>V+(F(51,50)-c*c+max(p*(upper-a),-p*b))/q
    # Complete prefix partition by consecutive binary rational intervals
    nxt=F(0)
    for word in words:
        path=word[:-1]; k=word[-1]
        assert F(int('0'+path,2),2**len(path))==nxt
        nxt+=F(1,2**len(path))
        l=r=0;R=int(upper*10**12);U=int(tail*10**12)
        for step in path:
            if U-r>=R-l:
                mid=(U+r)//2
                if step=='1':r=mid
                else:U=mid
            else:
                mid=(R+l)//2
                if step=='1':l=mid
                else:R=mid
        g,G,u,v=[F(i,10**12) for i in [l,R,r,U]]
        z=F(471,500)-F(7,50)*a*g
        need=F(51,50)-c*c+p*(G-a if p>=0 else g-b)+q*(V-u)
        counts[k]+=1
        if k=='z':
            assert z<=0
        elif k=='s':
            record(k,-need)
        else:
            assert k=='+' and z>0
            h=28+12*(3+g+u)-F(2,25)-4*ceilroot((v+2*G)*(v+max(0,v-2)**2/8))
            A=3+G+v
            D=24*(A+1)+F(29,2)*ceilroot(4*A*A+104*A+164+2*G*G-8*h)
            val=max(0,h-20*d*ceilroot(G**3))**2/(20*z*D)
            record(k,val-need)
    assert nxt==1
print('PASS complete cover',len(boxes),'boxes',sum(counts.values()),'cells',dict(counts))
for k,(v,n,path) in minimum.items():
    print('minimum certified margin',k,'box',n,'path',path,'>=',floor12(v))
