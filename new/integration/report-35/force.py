"""F12. Find the first cyclic test repairing the complete coefficient list."""
from diagrams import *
from bridge import save,run,write
import json,collections
forms=[cut(19,14,k,v)for k,v in json.load(open('certificates/cuts.json'))]
def compress(rows):
    d={}
    return [d.setdefault(t,len(d))for t in rows]
T=compress(zip(*forms))
@lru_cache(None)
def pair(a,b):
    # Both copy permutations, adjoint, and exchange of the two colors
    return min(canonical((rel(a,g+(3,4,5)),rel(b,g+(3,4,5)),I))[:2]for g in S)
def cls(a,b,e):
    return (pair(a,b),pair(e,I),tuple(sorted([(pair(x,e),pair(x,I))for x in (a,b)])))
P=compress(cls(*p)for p in keys)
groups=[[i for i,p in enumerate(P)if p==k] for k in sorted(set(P))]
twins=[z for z in groups if len(set(T[i]for i in z))>1]
assert twins==[[25,31],[27,30]] and len(groups)==110
def mapping(p):
    d=dict(p);d.update({b:a for a,b in p})
    return tuple(d[i]for i in range(6))
K=[list(map(mapping,(*p,I)))for p in keys]
def fixed(k,w):
    t=tuple(range(6))
    for a in w:t=tuple(k[a][i]for i in t)
    return sum(i==j for i,j in enumerate(t))
def hit(k,w):
    return int(any(fixed(t,w) for t in (k,[k[1],k[0],*k[2:]])))
def repair():
    for n in range(1,5):
        for w in product(range(4),repeat=n):
            H=[hit(k,w)for k in K]
            if all(len(set(H[i]for i in g))==len(g)for g in groups):return w,H
w,H=repair()
assert w==(0,1,2)
def col(a):return '['+','.join(map(str,a))+']'
pack=[2*x+y for x,y in zip(P,H)]
src=['model JointLoops { case 112 }']
src+=['read loopbit = '+col(H),'read pack = '+col(pack)]
for v,name in [(P,'p'),(T,'z')]:
    for i in range(7):src+=['read '+name+str(i)+' = '+col((x>>i)&1 for x in v)]
pnames=','.join('p'+str(i)for i in range(7))
for t in range(7):
    miss=any((T[i]^T[j])>>t&1 for i,j in twins)
    src+=[('refute' if miss else 'prove')+' covers(['+pnames+'],z'+str(t)+')',
          'prove covers(['+pnames+',loopbit],z'+str(t)+')']
for z in twins:
    for i in z:
        for t in range(7):src+=[f'prove force(pack,{pack[i]},z{t},{T[i]>>t&1})']
def native(name,src):
    txt='\n'.join(src)+'\n'
    save(name+'.obl',txt)
    return run(name,txt,True)[1]
t=native('JointLoops',src)
# A second test for the missing distinction on the physical volume interval at 19.
ranks=range(14,20)
a=[int(r>=15)for r in ranks];b=[int(r<15)for r in ranks]
src=['model Corner { case 6 }','read exterior = '+col(a),'read moment = '+col(b),
     'read overlap = change(exterior,moment)','read parity = other(exterior,moment)',
     'read one = '+col([1]*6),'read zero = '+col([0]*6),
     'prove force(one,1,parity,1)','prove force(one,1,overlap,0)',
     'refute covers([one],exterior)','refute covers([one],moment)']
u=native('Corner',src)
rows=[]
for twin in twins:
    i,j=twin
    c=next(t for t,v in enumerate(forms)if v[i]!=v[j])
    rows.append(dict(twin=twin,cut=c,coeffs=[int(forms[c][a])for a in twin]))
print('Signatures',len(groups),len(set(T)),w,'least twins',rows)
write('force',dict(records=P,hit=H,classes=T,edges=K,rows=rows,native=[t,u]))
