"""An unknown one-change extension, observed through free-answer judgments."""
import itertools, time
from response import H
from search import read,space,reduce,Span
from discover import Core,dump,native,OUT
if not __debug__:raise RuntimeError('assertions required')
start=time.perf_counter()
_,K,A,T,_=read()
(OUT/'core.json').replace(OUT/'source.json')
B=sorted(Span(A).basis.items(),reverse=True)
U=space(A[1:])
D={reduce(B,x&y) for x,y in itertools.combinations(U,2)}
assert 0 in D
R=[reduce(B,t) for t in T]
J=[i for i,q in enumerate(R) if q and q in D]
assert len(J)==1
# Derive the vectors of 47 free-answer answers by quotient equality.
H0=tuple(not q for q in R)
witness={};freq={}
for z in D:
    h=tuple(not q or q==z for q in R)
    witness[h]=z
    freq[h]=1+freq.get(h,0)
assert len(freq)==2 and freq[H0]==len(D)-1
# Compare direct span membership on the entire native sample.
sample=[0,R[J[0]]]+sorted(D-{0,R[J[0]]})[:9]
cases=[[int(not Span(A+[g]).residual(t)) for g in sample] for t in sample[1:]]
assert cases==[[int(x==i) for x in range(11)] for i in range(1,11)]
src=H+''.join(f'read p{i} = {p}\n' for i,p in enumerate(cases))
src+='read nil = other(p0,p0)\nread test = change(p0,p1)\n'
def total(n):
    z='nil'
    for i in range(n):z=f'other({z},p{i})'
    return z
src+=f'read gain = {total(10)}\nread partial = {total(9)}\n'
src+='''refute covers(nil,gain)
refute covers(partial,gain)
prove covers([partial,p9],gain)
prove force(partial,0,gain,"free")
prove force(partial,1,gain,1)
prove force(nil,0,test,0)
law = derive([partial,p9],gain)
prove derive([partial,p9],gain)
'''
native('Probe',src)
c=Core();rows=[]
for m in range(len(sample)):
    goal=[int(0<i<=m) for i in range(11)]
    res=c('goal'+str(m),records=[0]*11,targets=goal,probes=cases)['repair']
    assert res['minimum']==m and res['optimal_count']==1
    rows.append([m,res['minimum'],res['optimal_count']])
c.close()
dump('probe.json',dict(states=len(D),allProbes=len(D)-1,arbitraryBits=(len(D)-1).bit_length(),
      changedNamed=J,unchanged=freq[H0],namedVectors=len(freq),swift=rows,
      sample=[hex(z) for z in sample]))
print(len(D),J,rows,time.perf_counter()-start)
