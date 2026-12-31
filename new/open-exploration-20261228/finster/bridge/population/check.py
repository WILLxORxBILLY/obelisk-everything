"""Exact complementary large-trace charge. Dependence on Report 63 stated in README."""
from fractions import Fraction as Q
from itertools import combinations_with_replacement
import csv
if not __debug__:raise SystemExit(2)
T=Q('.4234')
A=Q(13,4)
threshold=T*T/A
c=Q('.0625')-Q('.75')*Q('.017')
assert (c-2*Q('.011'))*16-4*Q('.27')**2>threshold
assert 8*c-24*Q('.011')-Q('.27')**2>0
assert Q('.0085')*64-Q('.054')*8>threshold
ms=[]
for row in list(csv.reader(open('../adj/marks.csv')))[1:]:
    i,l,a,b,d,w=map(Q,row)
    assert i==len(ms)
    m=l+Q('.05')
    h=(Q(1,16)-3*b*b/4-d*d*m/2)*m*m-a*a*m
    ms.append((m,w,h))
assert len(ms)==70
pairs=[]
for i,j in combinations_with_replacement(range(70),2):
    m,w,h=ms[i]
    n,v,g=ms[j]
    b=(w+v+h*n/m+g*m/n)/2
    assert b>threshold
    pairs.append((b,i,j))
with open('corners.csv','w') as out:
    print('left,right,lower',file=out)
    for b,i,j in pairs:print(i,j,b,file=out,sep=',')
print(len(pairs),'pairs, minimum and bin indices',min(pairs),'required',threshold)
for r in range(1,16):
    assert (Q('8.29469')*r+A)/(r+1)<Q('7.9794')
assert Q('7.9794')*Q('.00613')**2<Q('.0003')
assert Q('7.9794')*Q('.01')**2<Q('.0003')+Q('.01')/20
print('PASS weighted determinant coefficient < 7.9794 and both strict thresholds')
