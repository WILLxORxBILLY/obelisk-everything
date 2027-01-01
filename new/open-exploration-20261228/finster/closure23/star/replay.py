"""Rebuild local certificates from Hamming incidence instead of coordinates."""
from fractions import Fraction as Q
from collections import Counter
import csv
assert __debug__
with open('degree.csv') as f: data=list(csv.DictReader(f))
with open('../../contact22/force/prices.csv') as f: tests=list(csv.DictReader(f))
assert Counter(x['law'] for x in data)==dict(W=10,D=16,simplex=6,control=17)
def rank(A):
 # rank over rationals by Gauss
 M=[list(map(Q,r)) for r in A]
 if not M:return 0
 r=0
 for j in range(len(M[0])):
    p=next((i for i in range(r,len(M))if M[i][j]),None)
    if p is None:continue
    M[r],M[p]=M[p],M[r]
    for i in range(r+1,len(M)):
        m=M[i][j]/M[r][j]
        M[i]=[a-m*b for a,b in zip(M[i],M[r])]
    r+=1
 return r
masks=[x for x in range(32) if x.bit_count()%2==0]
for name,r,t,l in [('W',Q(2),Q(0),Q(17,40)),('D',Q(5,2),Q(1,2),Q(67,150)),('simplex',Q(5,3),Q(-1,3),Q(16,25))]:
 rows=[d for d in data if d['law']==name]
 n=len(rows)
 def v(i,j):
    if name=='D':return r-(masks[i]^masks[j]).bit_count()
    if name=='W':return 0 if i//2!=j//2 else (r if i==j else -r)
    return r if i==j else t
 for i,d in enumerate(rows):
    ids=[j for j in range(n)if v(i,j)==t]
    neg=[j for j in range(n)if v(i,j)==-r]
    assert int(d['site'])==i and Q(d['radiusSq'])==r and Q(d['lambdaPlus'])==l
    assert Q(d['rowCost'])==Q(7,50)*(r-1)**2+4*r/n
    assert int(d['positiveWall'])==len(ids) and int(d['negativeWall'])==len(neg) and int(d['openOff'])==0
    H=[[v(a,b)-t*t/r for a in ids]for b in ids]
    assert rank(H)==int(d['projectedWallRank'])==int(d['rank'])-1==4
    assert all(sum(a)==0 for a in H)
    assert Q(d['stress'])==((1+r)*r+len(ids)*l*t*(1+t))/(n*r)
 print(name,'fixed slope',l,'projected rank 4, vanishing wall sum on every row')
rows=[d for d in data if d['law']=='control']
for i,d in enumerate(rows):
 weights=[Q(1023,16384)]*16+[Q(1,1024)]
 m=lambda a,b:Q(tests[17*a+b]['cosine'])
 ids=[j for j in range(17)if Q(tests[17*i+j]['hinge'])>0]
 assert len(ids)==int(d['openOff'])+1
 assert sum(w*Q(tests[17*i+j]['compact'])for j,w in enumerate(weights))*(1+Q(d['radiusSq']))**2+Q(47,50)==Q(d['rowCost'])
 assert rank([[m(a,b)for a in ids]for b in ids])==int(d['rank'])
print('control: all 17 row prices and ranks agree with the prior compact table')
