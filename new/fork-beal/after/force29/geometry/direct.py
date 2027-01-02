"""Use the source as a test oracle only. Read() never imports it."""
import os,sys,hashlib
from pathlib import Path
sys.path[:0]=[os.getcwd(),str(Path('../../closure21').resolve())]
from source import *
from native import save,array,run
from reader import read
plans=json.load(open('plans.json'))
phase=lambda x,y:C[x][y]
rel={x:sum(1<<y for y in paths if B(x,y))for x in paths}
T=sorted(states)
assert all(all(not B(i,j)for i in L for j in L)for L in polarizations)
# Verify membership using the actual native comparison for every panel, L and x.
samples=[]
for d,plan in enumerate(plans,1):
    W=sorted(H|set(plan['selected']));ws=set(W)
    h=Counter()
    for L in polarizations:
        mask=sum(1<<y for y in L&ws)
        for x in paths:
            n=(rel[x]&mask).bit_count()
            assert (n==0)==(x in L) and (n==0 or n>=d)
            h[n]+=1
    assert min(set(h)-{0})==d
    e=(d-1)//2;f=d-1-2*e
    for i,P in enumerate(T):
        # Different fault modes across the complete orbit, one pattern per row.
        L=dict(P);keep=set(W)
        obs={x:L[x]for x in W if x in L}
        if f:
            x=sorted(obs)[i%len(obs)]
            del obs[x];keep.remove(x)
        changed=set()
        for j in range(e):
            op=(i+j)%3
            choices=sorted((set(obs)if op else keep-set(obs))-changed)
            x=choices[(i+j)%len(choices)];changed.add(x)
            if op==0:obs[x]=i%2
            if op==1:del obs[x]
            if op==2:obs[x]^=1
        assert len(changed)==e and len(keep)==len(W)-f
        assert read(keep,obs,e,4,B,phase)==L
    samples.append(dict(d=d,counts=sorted(h.items()),errors=e,erasures=f))
    print('d',d,'all counts',sorted(h.items()),'rounds',len(T),'faults',e,f)
# A tight distance-three pair, and a second support actually containing the probe.
W=sorted(H|set(plans[2]['selected']))
x=26;Y=[y for y in W if B(x,y)]
def pick(a):
    return next(i for i,t in enumerate(T)if len(set(Y)&set(dict(t)))==a)
i,j=pick(0),pick(3)
def observed(k):
    p=dict(T[k])
    return {x:p[x]for x in W if x in p}
assert x in dict(T[i]) and x not in dict(T[j]) and len(Y)==43
side=sorted(set(observed(j))&set(Y));assert len(side)==3
K=tuple((y,s^B(x,y))for y,s in T[j])
assert K in states
# A one-flip received word of K is two flips from j.
cross=observed(j)
for y in side[:2]:cross[y]^=1
assert read(W,cross,1,4,B,phase)==dict(K)
cases=[]
for k in [i,j]:
    m=observed(k)
    for y in [None]+W:
        for v in ([None]if y==None else [a for a in (None,0,1)if a!=m.get(y)]):
            t=m.copy()
            if y!=None:
                if v==None:del t[y]
                else:t[y]=v
            assert read(W,t,1,4,B,phase)==dict(T[k])
            cases.append((k,y,v,[int(z in t)for z in Y]))
assert len(cases)==382
# A second attack removes two distinguishing coefficients, now at most one remains.
outside=observed(j)
for y in side[:2]:del outside[y]
assert len(set(outside)&set(Y))==1
# A false positive sign and a true sign deletion demonstrate both sharp limits.
traces=[]
for k,y in [(i,side[0]),(j,side[0]),(j,side[-1])]:
    m=observed(k);t=m.copy()
    if y in t:del t[y]
    else:t[y]=1
    z=read(W,t,1,4,B,phase,True)
    assert z['out']==dict(T[k])
    traces.append(dict(id=k,raw=m,received=t,mut=y,recovered=z,
                       votes=[a for a in Y if a in t]))
print('probe',x,'d=3','indices',i,j,T.index(K),'tight half',side,'fault rows',len(cases))
# A local count receiver for one support query using only nonzero flags.
# The first two flags produce seen,plural with one shared product.
lines=['model Vote { case '+str(len(cases))+' }']
for b,y in enumerate(Y):
    lines+=['read a%d = '%y+array([c[3][b]for c in cases])]
one=[int(c[0]==i) for c in cases]
lines+=['read unit = '+array([1]*len(cases)),'read member = '+array(one)]
s='a'+str(Y[0]);t='a'+str(Y[1])
lines+=['read b1 = change('+s+','+t+')','read s1 = other(other('+s+','+t+'),b1)']
for h,y in enumerate(Y[2:],2):
    lines+=[f'read b{h} = other(b{h-1},change(other(s{h-1},b{h-1}),a{y}))']
    if h<len(Y)-1:
        lines+=[f'read s{h} = other(other(s{h-1},a{y}),change(s{h-1},a{y}))']
lines+=['read inside = other(unit,b42)','refute covers(s41,member)',
        'prove force(s41,1,member,"free")','prove derive([inside],member)',
        'prove force(unit,1,other(inside,member),0)','prove force(inside,0,member,0)',
        'prove force(inside,1,member,1)']
values,receipt=run(Path(sys.argv[1]),'Vote','\n'.join(lines)+'\n')
assert values['inside']==one and receipt['cost']['checker']==82
save('direct.json',dict(samples=samples,query=x,Y=Y,side=side,traces=traces,rows=cases,
     overBudget=dict(truth=j,flipped=side[:2],answer=T.index(K)),native=receipt))
