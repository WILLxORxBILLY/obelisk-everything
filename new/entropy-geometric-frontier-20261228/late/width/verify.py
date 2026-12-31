"""Uniform phase receipt checks. Exact integer relations and rational controls.
Floating-point columns of the optional CSV are for visualisation alone."""
from fractions import Fraction as Q
from math import pi, cos, sin, log2
from collections import Counter
from pathlib import Path
from bisect import bisect_right
import json, os, sys
if not __debug__: raise RuntimeError("Run with assertions")
os.chdir(Path(__file__).resolve().parent)
data=json.loads(Path('../../reuse/cycle.json').read_text())
n=512; e=Q(1,5); w=Q(4,147)
def counts(f,k):
    words=[sum(f[(i+j)%n]<<j for j in range(k)) for i in range(n)]
    t=Counter(words); mask=2**k-1
    return [(t[j],t[j^mask]) for j in sorted(set(min(u,u^mask) for u in t))]
def rational(c):
    return sum(2*min(min(a,b),e*(a+b)) for a,b in c)/n
def angles(c):
    # Chart data. Error, coherence, variance and conditional bits.
    t=[pi*j/256 for j in range(257)]
    q=[(1-cos(x))/2 for x in t]
    h=lambda p:0 if p==0 else -p*log2(p)
    z=[(sin(x),sin(x)**2,h(u)+h(1-u)) for x,u in zip(t,q)]
    res=[0.]*3
    for a,b in c:
        if not a*b:continue
        for i,j in ((a,b),(b,a)):
            mass=(4*i+j)/(5*n); p=j/(4*i+j)
            k=bisect_right(q,p)-1
            alpha=(p-q[k])/(q[k+1]-q[k])
            for r in range(3):
                res[r]+=mass*((1-alpha)*z[k][r]+alpha*z[k+1][r])
    return res
def audit_labels(f):
    # Rational construction, one group of four wrong inputs per ambiguous guess.
    groups=[[i for i,v in enumerate(f) if v==c] for c in (0,1)]
    assert list(map(len,groups))==[256,256]
    columns=[]
    for c in (0,1):
        for j,i in enumerate(groups[c]):
            if j<64:
                for a in groups[1-c][4*j:4*j+4]:
                    columns.append((i,{i:e,a:e}))
            else:columns.append((i,{i:1-e}))
    assert len(columns)==896 and sum(len(u) for _,u in columns)==1408
    for i in range(n):
        assert sum(u.get(i,0) for _,u in columns)==1
        assert sum(u.get(i,0) for j,u in columns if j!=i)==e
    assert all(len(set(f[i] for i in u))==len(u) for _,u in columns)
    assert 1+len(columns)+sum(len(u) for _,u in columns)==2305
    # Real optimum, displayed with formal node identifiers.
    active=[(i,j,k) for a,b in zip(*groups) for i,j in ((a,b),(b,a)) for k in (75,76)]
    assert len(active)==1024 and len(set(active))==1024
    assert all(f[i]!=f[j] for i,j,k in active)
    for r in (0,1):
        assert Counter((p[r],p[2]) for p in active)==Counter((i,k) for i in range(n) for k in (75,76))
    assert 1+3*len(active)==3073
# Read the integer enclosures of 4 M x_j (four-point convention) from Report 34.
d=json.loads(Path('../../reuse/angles.json').read_text());M=int(d['scale'])
a,b=[tuple(map(int,d['nodes'][j][:2])) for j in (75,76)]
assert 5*a[1] < 6*M < 5*b[0]
assert pow(257,2,512)==1 and (75*257)%512==331 and (76*257)%512==76
print('Pair errors bracket 1/5 strictly at 75,76. Odd root conjugation exchanges 75 with 331 and fixes 76.')
lines=['sign,k,eligible,balanced,NF_rational,NF_real,U_real_active,C_real_active']
for name,stop,maximum in [('F',40,298),('G',44,288)]:
    f=data[name];audit_labels(f)
    hd=[sum(a!=b for a,b in zip(f,f[j:]+f[:j])) for j in range(n)]
    assert max(hd)==maximum
    print(name,'max shift distance',maximum,'first maximum',hd.index(maximum),'labels 896/1024, total factors 2305/3073')
    last=1
    for k in range(1,stop+1):
        c=counts(f,k)
        assert sum(a+b for a,b in c)==n
        m=sum(a+b for a,b in c if a*b);h=sum(2*min(a,b) for a,b in c)
        assert (m>0)==(k<stop)
        if k==stop-1:assert m==2
        if k==stop:assert m==h==0
        if k<=2:assert m==h==512
        if k==3:assert m==512 and h==504
        r=rational(c)
        assert 0<=r<=last
        last=r
        if k in (1,2,3,stop-1,stop):print(name,'k',k,'eligible',m,'pairable',h,'rational NF',1+r)
        if '--chart' in sys.argv:
            gain,u,C=angles(c)
            lines.append(','.join(map(str,[name,k,m,h,1+r,round(1+gain,12),round(u,12),round(C,12)])))
if '--chart' in sys.argv:Path('lags.csv').write_text('\n'.join(lines)+'\n')
print('Widths and alternative-lag controls passed.')

# The block packing and the exact two-output interruption certificate.
f=data['F'];blocks=[]
for z in range(16):
    rows=[[u for u in range(z,256,16) if f[u]+f[u+256]==s] for s in range(3)]
    a,b,c=rows
    while a and c:
        i,j=a.pop(),c.pop()
        blocks.append([i,i+256,j,j+256])
    for l in rows:
        assert len(l)%2==0
        while l:
            i,j=l.pop(),l.pop()
            blocks.append([i,i+256,j,j+256])
assert sorted(sum(blocks,[]))==list(range(512))
assert Counter(sum(f[i] for i in v) for v in blocks)=={0:5,2:118,4:5}
print('Packet partition by sign populations', sorted(Counter(sum(f[i] for i in v) for v in blocks).items()))
W=w*Q(118,128)
def cosine(i):
    l,u=map(int,d['nodes'][i][:2])
    return 1-Q(u,3*M),1-Q(l,3*M)
assert cosine(100)[0]>Q(1,3)>cosine(101)[1]
# Squared-bias power series. Fixed integer outward rounding at each step.
B=10**22
def floor(x):return x.numerator//x.denominator
def ceil(x):return -floor(-x)
def series(lo,hi,entropy=True):
    l=floor(lo*B);h=ceil(hi*B);pl=ph=B;s=t=0
    assert 0<=l<=h<B
    for k in range(1,233):
        if not entropy:
            s+=pl//(2*k-1);t+=(ph+2*k-2)//(2*k-1)
        pl=pl*l//B;ph=(ph*h+B-1)//B
        if entropy:
            v=2*k*(2*k-1)
            s+=pl//v;t+=(ph+v-1)//v
    return Q(s,B),Q(t,B)+Q(ph,B-h)
L,H=series(Q(1,9),Q(1,9),False);L*=Q(2,3);H*=Q(2,3)
def g(z):
    l,h=series(*z)
    return 1-h/L,1-l/H
G={i:g((cosine(i)[0]**2,cosine(i)[1]**2)) for i in range(1,101)}
allowed={};table=['i,j,plus_error,minus_error,U,C,S,combined']
for i in range(101):
    a,A=cosine(i)
    for j in range(i,101):
        b,D=cosine(j)
        p=b/(A+b);P=D/(a+D)
        ul,uh=(1-D)*(1-P),(1-b)*(1-p)
        vl,vh=(1-A)*p,(1-a)*P
        if max(ul,vl)>Q(1,3) or uh+vh<Q(1,2):continue
        assert max(uh,vh)<Q(1,3) and ul+vl>Q(1,2)
        u0,u1=1-A*D,1-a*b
        c0,c1=p*G[i][0]+(1-P)*G[j][0],P*G[i][1]+(1-p)*G[j][1]
        allowed[i,j]=u0,u1,c0,c1
        if '--chart' in sys.argv:
            U=W*(u0+u1)/2;C=W*(c0+c1)/2;S=sum(g((Q(36,49)+U,)*2))/2
            table.append(f'{i},{j},'+','.join('%.14f'%x for x in ((ul+uh)/2,(vl+vh)/2,U,C,S,S+C)))
assert len(allowed)==112
if '--chart' in sys.argv:
    Path('blocks.csv').write_text('\n'.join(table)+'\n')
    Path('partition.json').write_text(json.dumps(blocks,separators=(',',':'))+'\n')
opt=(76,92);top=(100,100)
u0,u1,c0,c1=allowed[opt]
slope=series(Q(36,49)+W*u0,Q(36,49)+W*u1,False)[0]/(2*H)
for key,(l,h,t,v) in allowed.items():
    if key!=opt:
        assert l>u1
        assert c0+slope*(l-u1)>v+Q(1,10000)
    if key!=top:assert v<allowed[top][2]
print('Strict 112-pair proof. Spectral and joint-score optimum',opt,'conditional optimum',top)
print('All rival slopes separated by more than 1/10000 bit per balanced active cell.')
