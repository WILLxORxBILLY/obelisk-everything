"""One unchanged answer. Three outputs of a deterministic record. Exact arithmetic."""
from math import isqrt
from pathlib import Path
import runpy
globals().update({k:x for k,x in runpy.run_path(str(Path(__file__).with_name("mass.py"))).items() if not k.startswith('_')})
laws=json.loads(Path('mass.json').read_text())['models']
T=150528
assert all(isqrt(35*i*(T-i)//3)**2*3!=35*i*(T-i)for i in range(1,T))
print('No binary split at any of 150527 interior masses')
# Each row stores the flat names and the negative active address events in the mixed cell.
P=list(range(4))
N=list(range(269,273))
flat=[(P,N)]
for a,b,stop in [(P,N,269),(N,P,286)]:
    for t in range(a[-1]+1,stop):
        alt=[t]+a[1:]
        flat.append((alt,b)if a is P else (b,alt))
    for h in range(1,4):
        alt=a[:h]+[a[-1]+1]+a[h+1:]
        flat.append((alt,b)if a is P else (b,alt))
assert len(flat)==285
flat.append((list(range(6)),N[:3]))
E=[(0,1),(1,2),(0,2)]+[(0,t) for t in range(3,8)]
rows3=[(0,x,y,[]) for x,y in flat]+[(j,P,N[:3],list(edge))for j in I for edge in E if j!=511 or edge!=(0,7)]
assert len(set(map(str,rows3)))==len(rows3)==4381
assert all(len(set(x+y))==len(x+y) and min(x)>=0 and max(x)<269<=min(y)<=max(y)<286 for _,x,y,_ in rows3)

def measure(p,q):return 4*p*q/(p+q)
def res(d,v):return 3*(d*d+v)**2-64*v
def expand(m):
    return [Q(x) for x,n in m['flats'] for _ in range(n)]
def weights(m):
    for i,(w,z) in enumerate(zip(m['w'],m['z'])):
        yield [Q(m['a'])*Q(w)*((1-Q(z))/512+(Q(z) if j==0 else 0)) for j in I]
def decompose(m):
    fl=expand(m)
    a=list(weights(m))
    assert min(fl)>0 and min(map(min,a))>0 and sum(fl)+sum(map(sum,a))==1
    # All labels are evaluated from the original sign at the requested delay.
    sig=[[(1-f[(i+j)%512])//2 for i in I] for j in I]
    neg=[]
    for v in a:
        den=1
        from math import lcm
        for t in v:den=lcm(den,t.denominator)
        ints=[int(t*den) for t in v]
        neg.append([Q(sum(w for bit,w in zip(sj,ints)if bit),den)for sj in sig])
    return fl,neg
trials=[]
for m in laws:
    fl,neg=decompose(m)
    negtot=[sum(fl[269:])+sum(t[j]for t in neg) for j in I]
    counts=[0]*3
    for i,(j,x,y,e) in enumerate(rows3):
        p=sum(fl[k]for k in x)
        q=sum(fl[k]for k in y)+sum(neg[k][j]for k in e)
        assert 0<p<1-negtot[j] and 0<q<negtot[j]
        u=measure(p,q)
        d=1-2*negtot[j]
        if not trials:assert (d,u)==(Q(6,7),Q(4,147))
        counts[0 if i<285 else 1 if i==285 else 2]+=int(res(d,u)==0)
    print(m['name'],counts)
    assert (counts==[285,1,4095])==(not trials)
    trials.append(counts)

# Differential in the 286 flat masses and 4096 negative event coordinates.
# Rows are scaled by 441/32. A negative-total perturbation costs -216,
# mixed-cell perturbations cost -819 times the two partials of H(p,q).
L=1000003
def rank(rows):
    piv={}
    for col in rows:
        c={i:v%L for i,v in col.items()if v%L}
        while c:
            i=min(c)
            if i not in piv:
                w=pow(c[i],-1,L)
                piv[i]={k:(v*w)%L for k,v in c.items()}
                break
            w=c[i]
            for k,v in piv[i].items():
                d=(c.get(k,0)-w*v)%L
                if d:c[k]=d
                else:c.pop(k,None)
    return len(piv)
def jac(idx):
    j,p,q,e=rows3[idx]
    term={t:-216 for t in list(range(269,286))+list(range(286,294))}
    # res gradient at the pole is (-768/49, -416/7) in (negative total,U).
    for k in p:term[k]=term.get(k,0)-91*(4 if idx==285 else 9)
    for k in q+[286+r for r in e]:term[k]-=91*(16 if idx==285 else 9)
    return term
first=rank([jac(i)for i in range(294)])
block=[{k:v for k,v in jac(i).items()if k>=286}for i in range(286,294)]
end=block[:7]+[dict.fromkeys(range(286,294),1)]
assert (first,rank(block),rank(end))==(294,8,8)
# g(i)=(1-f(i))/2 must be invertible as a real cyclic convolution.
# Certify by polynomial division mod L, independent of the order test.
def rem(a,b):
    a=a[:]
    while len(a)>=len(b):
        w=a[-1]*pow(b[-1],-1,L)%L
        for j in range(len(b)):a[len(a)-len(b)+j]=(a[len(a)-len(b)+j]-w*b[j])%L
        while a and not a[-1]:a.pop()
    return a
c=[(1-bit)//2 for bit in f]
while not c[-1]:c.pop()
g=[-1]+[0]*511+[1]
while c:g,c=c,rem(g,c)
assert len(g)==1 and all(L%i for i in range(2,isqrt(L)+1))
print('Mod',L,'negative trace rank 512 | blocks',first,rank(block),rank(end),'| 510 middle blocks')
assert first+510*8+rank(end)==4382
assert 294*2**9==T
# Changing settings can still cost nothing in raw sign data. Removing a distinction does matter.
assert rank(block[:7])==7 and rank([jac(i)for i in range(293)])==293
print('Unnormalized tangent equations plus normalization rank 4382. One row removed from an 8-block leaves rank 7.')
save('three',dict(schema=['delay','positive flats','negative flats','active addresses on negative answers'],questions=rows3,passCounts=trials,prime=L,ranks=[first,rank(block),rank(end)]))
print('PASS')
