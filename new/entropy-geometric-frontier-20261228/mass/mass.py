"""Exact crossing certificates on all 4382 inputs. Only rational arithmetic."""
from fractions import Fraction as Q
from pathlib import Path
from itertools import combinations
from collections import Counter
import csv,hashlib,json,os,sys
if not __debug__:raise RuntimeError('enable assertions')
os.chdir(Path(__file__).resolve().parent)
def save(stem,obj):
    path=Path(stem+'.json')
    buf=json.dumps(obj,separators=(',',':'),default=str)+'\n'
    if '--build' in sys.argv:path.write_text(buf)
    assert path.read_text()==buf
def shell(y):
    t=64/(64*y*y+3)
    a,b=3*t*t/64,y*t
    assert t==a+b*b and 3*t*t==64*a
    return a,b
def R(a,b,u=0,v=0):return 3*((b+a*u)**2+a*(1-v))**2-64*a*(1-v)
def gap(a,b,u,v):
    t=a+b*b
    d=(b+a*u)**2+a*(1-v)-t
    return 3*d*d+6*t*a*a*u*u+a*(64-6*t)*v
def inv(x):return 1-2*x
def parity(x):return x.bit_count()%2
A,B=shell(Q(9,8))
assert (A,B)==(Q(4,147),Q(6,7))
F=Path('../signed/atlas/partition1.csv')
assert hashlib.sha256(F.read_bytes()).hexdigest()=='b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb'
rows=[tuple(map(int,r[:4]))for r in list(csv.reader(F.read_text().splitlines()))[1:]]
assert len(rows)==4382 and sum(r[-1]for r in rows)==150528
s=list(map(int,Path('../cycle/winner.txt').read_text().strip()))
I=range(512)
W=[sum(s[(i+j)%512]<<j for j in range(9))for i in I]
assert sorted(W)==list(I)
for k in range(286):assert rows[k]==(k,0,inv(int(k>=269)),512)
for a in range(8):
    for i in I:assert rows[286+512*a+W[i]]==(286+a,W[i],inv(s[i]),1)
f=[inv(sum(s[(i+d)%512]for d in (0,4,6,10))%2) for i in I]
assert sum(f)==0
def orders(g):
    return [p for j in range(1,10)for p in [1<<j]if any(sum(g[i::p])!=sum(g[i+p//2::p])for i in range(p//2))]
def high(bits):
    z=bits[:]
    for j in range(9):
        for k in I:
            if k>>j&1:z[k]^=z[k^(1<<j)]
    return max(i for i,x in enumerate(z)if x)
assert sum(x//2 for x in orders(f))==511 and high([(1-x)//2 for x in f])==258 and high(s)==264
models=[]
def model(name,a,b,z=None,q=None,flat=None):
    z=z or [Q(0)]*8
    q=q or [Q(1,8)]*8
    pos,neg=(1-a+b)/538,(1-a-b)/34
    flat=flat or [pos]*269+[neg]*17
    assert min(flat)>0 and sum(flat)==1-a and sum(flat[:269])-sum(flat[269:])==b
    assert sum(q)==1 and min(q)>0
    laws=[[(1-t)/512+(t if i==0 else 0) for i in I] for t in z]
    assert all(sum(row)==1 and min(row)>0 for row in laws)
    masses=flat+[a*q[j]*laws[j][W.index(k)]for j in range(8)for k in I]
    assert len(masses)==4382 and sum(masses)==1
    probes=set()
    for j in I:
        m=[t*f[j]for t in z]
        u=sum(w*x for w,x in zip(q,m))
        v=sum(w*x*x for w,x in zip(q,m))
        assert R(a,b,u,v)==R(a,b)+12*(a+b*b)*b*a*u+gap(a,b,u,v)==0
        probes.add((u,v))
    (u,v),=probes
    assert u==0 and v>=0
    print(name,'a',a,'b',b,'v',v,'residual zero x512','mass types',len(set(masses)))
    models.append(dict(name=name,a=a,b=b,v=v,w=q,z=z,flats=[(str(x),n)for x,n in Counter(flat).items()],U=a*(1-v),t=b*b+a*(1-v)))
    return masses

if __name__=='__main__':
    print('4382 original entries, translated rank',1+sum(x//2 for x in orders(f)),'binary ranks 259 and 265')
    target=model('Counted',A,B)
    assert target==[Q(r[3],150528)for r in rows]
    for y in (Q(1),Q(11,8),Q(9,8)+Q(1,1000000)):
        a,b=shell(y)
        m=model('Uniform phase, y = '+str(y),a,b)
        assert a!=A and b!=B and len(set(m[286:]))==1 and m[0]!=m[269]
    assert shell(Q(11,8))==(Q(12,961),Q(22,31))
    twins=target[:286];twins[0]+=Q(1,150528);twins[1]-=Q(1,150528)
    m=model('Two flats changed',A,B,flat=twins)
    assert sum(a!=b for a,b in zip(target,m))==2
    q=[Q(1,8)+Q(inv(parity(i&5)),16)for i in range(8)]
    model('Unequal addresses',A,B,q=q)
    z=Q(1,512)
    model('Exact old point',A/(1-z*z),B,[inv(i%2)*z for i in range(8)])
    y=Q(9,8)+Q(1,10**8)
    U,b=shell(y);a=1-Q(143,126)*b
    E=[Q(k,295312597265627430000021200000063)for k in (0,3446163880320426,9655524968076076,338961738613809689151446137068)]
    assert max(E)<Q(1,511) and a*(1-sum(t*t for t in E)/4)==U
    m=model('Equal flats and addresses',a,b,[t*sign for t in E for sign in (1,-1)])
    assert len(set(m[:286]))==1 and a>A
    c=Q(1,2)
    z=[inv(i%2)*c for i in range(8)]
    q=[(512+t)/4096 for t in z]
    v=c*c/(512**2-c*c)
    m=model('One exceptional column',A/(1-v),B,[t/(512+t)for t in z],q)
    assert len(set(m[286+512*j+k]for j in range(8)for k in I if k!=W[0]))==1
    assert models[-1]['v']==v
    for mask in combinations(range(8),4):
        z=[c if i in mask else -c for i in range(8)]
        assert sum(t*t/(4096*(512+t)) for t in z)==v and sum(z)==0
    print('Exceptional column survives every one of 70 placements')
    assert models[6]['U']==models[8]['U']==A
    assert R(A,B)==0 and R(Q(1,287),Q(252,287))!=0 and R(Q(4096,4382),Q(252,4382))!=0
    save('mass',dict(models=models,trace=f,raw=W))
    print('PASS')
