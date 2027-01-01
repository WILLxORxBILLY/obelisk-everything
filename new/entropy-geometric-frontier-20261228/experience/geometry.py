"""Exact coordinates, smallest whole periods, echoes and a sharp cut example."""
from pathlib import Path
from fractions import Fraction as F
from collections import defaultdict
from math import log2,isqrt
import csv,json
assert __debug__
def entropy(u):
    return sum(-float(v)*log2(float(v)) for v in (u,1-u) if v)
def calc(label,cells):
    N=sum(a+b for a,b in cells)
    d=abs(F(sum(a-b for a,b in cells),N))
    U=sum(F(4*a*b,a+b) for a,b in cells)/N
    r2=d*d+U
    C=sum((a+b)*entropy(F(b,a+b)) for a,b in cells)/N
    assert U<=C+1e-13 and r2<=1
    print(label,'d',d,'U',U,'r²',r2,'C approx',round(C,10))
    return d,U,r2,C
packet=list(csv.DictReader(open('../marked/packet.csv')))
assert len(packet)==4382
laws={}
for target in ['original','four_slide']:
    for label in ['Packet','Raw']:
        rows=defaultdict(lambda:[0,0])
        for x in packet:rows[int(x['name'])][int(x[target])<0]+=int(x['weight']) if label=='Packet' else 1
        assert list(rows)==list(range(294)) and list(rows.values())[286:]==[[256,256]]*8
        d,U,r2,C=calc(label+' '+target,list(rows.values()))
        if label=='Packet':assert (d,U,r2)==(F(6,7),F(4,147),F(16,21)) and abs(C-U)<1e-12
        else:assert (d,U)==(F(252,4382),F(4096,4382)) and 3*r2*r2!=64*U
for n in [6,8]:
    q=2**n
    N=q//2-2
    v=[F(j,28) for j in [28,27,2,1,1,1]] if n==6 else [F(1)]*8+[F(1,7)]*7
    v+=[F(0)]*(N-len(v))
    for j in range(1,8):
        K=j*q//8
        moments=(sum(v)*K,sum(u*u for u in v)*K*K)
        assert all(m.denominator==1 for m in moments)==(j==7)
    indices=[int(u*K) for u in v]
    assert v==[F(i,K) for i in indices]
    d,U,r2,C=calc('Echo '+str(n),[(K-i,i) for i in indices])
    assert (d,U,r2)==(F(6,7),F(4,147),F(16,21)) and 3*r2*r2==64*U and C>U
    assert (N*U).denominator!=1
    laws[n]=dict(den=K,neg=indices)
    # Actual switches at seven successive period cutoffs. Each decision covers two slots.
    for j in range(1,8):
        for i in indices:assert 0<=i*j//7-i*(j-1)//7<=q//8
for rank,r in json.load(open('fixtures/roles.json')).items():
    for name,f in r['frames'].items():
        for policy in ['exists','pairs']:
            nums=[0,0]
            for row in f['stages']:
                assert row['M'][0]==0
                m=row['M'][15]
                nums[row['s']==-1]+=m if policy=='pairs' else int(m>0)
            d,U,r2,C=calc(rank+name+' '+policy,[nums])
            assert (U==1)==(policy=='exists' and rank+name!='6U')
# Exact mechanical word for equilibrium. Largest k with 2k <= j - j/sqrt(2)
for j in range(1,10001):
    k=(j-isqrt(j*j//2)-1)//2
    assert 2*k<=j and 2*(j-2*k)**2>j*j and (2*k+2>j or 2*(j-2*k-2)**2<j*j)
print('Irrational boundary comparison checked on 10000 periods')
# Finite cut and Hall check. Six-event prefix of the compulsory causal family.

P=[1,2,5,10,31,42] # closed predecessors including self
assert all(p>>i&1 and all(P[j]&p==P[j] for j in range(6) if p>>j&1) for i,p in enumerate(P))
cuts=[c for c in range(64) if all(p&c==p for i,p in enumerate(P) if c>>i&1)]
def reserve(bits):
    right=~bits&63
    top=max((bits&c).bit_count()-(right&c).bit_count() for c in cuts)
    def search(i,avail):
        if i==6:return 0
        if not bits>>i&1:return search(i+1,avail)
        return min([1+search(i+1,avail)]+[search(i+1,avail^(1<<j)) for j in range(i) if (avail&P[i])>>j&1])
    assert top==search(0,right)
for Z in range(64):reserve(Z)
print('Causal reserve checked',len(cuts),'cuts and 64 sign assignments')
Path('geometry.json').write_text(json.dumps(laws,separators=(',',':'))+'\n')
