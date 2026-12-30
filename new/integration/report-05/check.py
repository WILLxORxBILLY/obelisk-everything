"""Exact graph saturation and copy controls. No SDP or tolerance comparisons."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json,sys
from flint import arb as R,ctx
ctx.prec=170
bit=range(2)
def file(name,src):
    if '--write' in sys.argv:Path(name).write_text(src)
    assert src==Path(name).read_text(),name
def save(name,data):
    file(name,json.dumps(data,indent=1,sort_keys=True)+'\n')
def bank(k):
    out={'u':{'a0':'u','a1':'v','x':'0L0'},'v':{'a0':'u','a1':'v','x':'0R0'}}
    for b,s,i in product(range(k),'LR',bit):
        t=f'{b}{s}{i}'
        out[t]={f'c{j}':f'{b}{s}{j}' for j in bit}
        if (s=='R')==i:
            for h,j in product(range(k),bit):out[t][f'g{h}{j}']=f'{h}{s}{j}'
    return out
nine={'u':dict(a='u',b='v',x='p'),'v':dict(a='u',b='v',x='q'),'s':{}}
for t in 'pq':
    for i in ('','0','1'):nine[t+i]=dict(c=t+'0',d=t+'1')
for t in ('p0','q1'):nine[t]['z']='s'
def images(g,S):
    out=defaultdict(set)
    for q in S:
        for a,t in g[q].items():out[a].add(t)
    return {a:tuple(sorted(v)) for a,v in out.items()}
def reach(g,S):
    seen=set(S)
    while True:
        new=seen|{x for q in seen for x in g[q].values()}
        if new==seen:return seen
        seen=new
def saturation(g,conflict):
    pool={('u',)}
    stages=[]
    while True:
        while True:
            nxt=pool|{t for q in pool for t in images(g,q).values()}
            if nxt==pool:break
            pool=nxt
        graph={q:images(g,q) for q in pool}
        down={q:reach(graph,[q]) for q in pool}
        cs=sorted({tuple(sorted(t for t in down[q] if q in down[t])) for q in pool})
        add=set()
        for C in cs:
            edges=[(q,a,t) for q in C for a,t in graph[q].items() if t in C]
            col={q:q for q in C}
            while True:
                merge=set()
                for q,a,t in edges:
                    for r,b,u in edges:
                        if a!=b:continue
                        if col[q]==col[r] and col[t]!=col[u]:merge.add(tuple(sorted((col[t],col[u]))))
                        if col[t]==col[u] and col[q]!=col[r]:merge.add(tuple(sorted((col[q],col[r]))))
                if not merge:break
                l,r=min(merge)
                col={x:l if y==r else y for x,y in col.items()}
            mask={v:{y for q in C if col[q]==v for y in q} for v in set(col.values())}
            while True:
                old=sum(map(len,mask.values()))
                for q,a,t in edges:mask[col[t]].update(images(g,mask[col[q]]).get(a,()))
                if sum(map(len,mask.values()))==old:break
            add.update(tuple(sorted(v)) for v in mask.values())
        stages.append(dict(size=len(pool),scc=len(cs),added=sorted(add-pool),
                           bad=[v for v in sorted(pool) if conflict(v)]))
        if add<=pool:break
        pool|=add
    return stages
def conflict(row):
    return any(a[1]=='L' and b[1]=='R' and a[0]!=b[0]
               for a,b in product(row,repeat=2) if len(a)>1 and len(b)>1)
nineStages=saturation(nine,lambda row:{'p0','q1'}<=set(row))
assert not any(z['bad'] for z in nineStages[:-1]) and nineStages[-1]['bad']
print('Second fold conflict',nineStages[-1]['bad'])
def widths(k):
    w=[]
    n=l=1
    for t in range(41):
        w.append([n,l,1+2*k*k*n+2*l])
        h=(2*k*n+k)//(k+1)
        assert (k+1)*(h-1)<2*k*n<=(k+1)*h
        n,l=h,l+k*(k-1)*n
    return w
def slots(k,n,l):
    q=[('u','v')]
    for b in range(k):
        q+=[tuple(f'{b}{s}{i}' for s,i in product('LR',bit))]*(2*n)
        for i in bit:q+=[tuple(f'{b}{s}{i}' for s in 'LR')]*((k-1)*n)
    for s in 'LR':q+=[tuple(f'{b}{s}{i}' for b,i in product(range(k),bit))]*l
    return q
def assignment(k,ss,tt,g):
    # Explicit injection into the next level for every letter.
    available=defaultdict(list)
    for j,t in enumerate(tt):
        s={v[1] for v in t if len(v)==3}
        if not s:available['top'].append(j)
        elif len(s)==1:available[next(iter(s))].append(j)
        else:
            for i in {v[2] for v in t}:available[t[0][0]+i].append(j)
    pointers=defaultdict(int)
    assigned=set()
    for row in ss:
        assert not conflict(row)
        for a,tar in images(g,row).items():
            if a[0]=='a':key='top'
            elif len({s[1] for s in tar})==1:key=tar[0][1]
            else:key=tar[0][0]+tar[0][2]
            j=available[key][pointers[a,key]]
            pointers[a,key]+=1
            assert set(tar)<=set(tt[j]) and (a,j) not in assigned
            assigned.add((a,j))
    return len(assigned)
out={}
for k in (2,3,4,5,6):
    g=bank(k)
    stages=saturation(g,conflict)
    assert not any(z['bad'] for z in stages)
    w=widths(k)
    counts=[]
    for a,b in zip(w[:6],w[1:]):
        counts.append(assignment(k,slots(k,*a[:2]),slots(k,*b[:2]),g))
    lam=F(2*k,k+1)
    # The two recurrence inequalities use multiplier k and 1.
    assert k*2==lam*(k+1)
    rate=(R(2*k)/(k+1)).log()/R(2).log()
    l=int((rate*10**12).mid().floor().unique_fmpz())
    assert rate*10**12>l and rate*10**12<l+1
    out[k]=dict(n=len(g),graph=g,stages=stages,counts=counts,widths=w,base=str(lam),rate=[l,l+1])
    print('Banks',k,'stages',[(s['size'],s['scc']) for s in stages],'updates',sum(counts))
save('data/graphs.json',dict(banks=out,nine=nine,nineStages=nineStages,scale=10**12))
# Exact amortized inequality at all endpoints of its three affine pieces.
def potential(delta):
    V=0
    data=[]
    for rank in range(6):
        A=delta.denominator
        B=(A+V+1)*delta.denominator
        for t in (1,A,A+1,B,B+1):
            charge=(t-B if t<=A else
                    (1-delta)*(A+1+V)+delta*(t-B) if t<=B else
                    (1-delta)*(A+1+V)+delta*(B+1+V))
            assert charge<=2*delta*t
        data.append([A,B,V,V+B])
        V+=B
    return data
save('certificates/potential.json',{str(n):potential(F(1,n)) for n in range(9,26)})
# A rational four-block terminal example. Displacements depend on the local prefix.
cases={}
for m in range(1,6):
    for bits in product(bit,repeat=m):
        w=''.join(map(str,bits))
        x,z=F(1,5),F(4-8*bits[-1],5)
        ex,ez=F(1-2*bits[0],256),F(1-2*(sum(bits)%2),256)
        vectors=[[x+i*ex,z+i*ez] for i in (0,1,-3)]
        det=[(1-u*u-v*v)/4 for u,v in vectors]
        assert min(det)>0
        assert all(3*y+w==4*x for x,y,w in zip(*vectors))
        cases[w]=dict(vectors=[list(map(str,q)) for q in vectors],det=list(map(str,det)))
save('data/blocks.json',cases)
print('510 potential endpoints and',len(cases),'rational signal corrections')
def col(key,fun):
    return 'read '+key+' = ['+','.join(str(int(fun(*t))) for t in product(bit,repeat=4))+']'
src=['model Boundary {',' port [a,b]',' compare = [[0,1],[1,0]]','}',
     col('p',lambda p,q,r,s:p),col('q',lambda p,q,r,s:q),
     col('r',lambda p,q,r,s:r),col('s',lambda p,q,r,s:s),col('one',lambda *t:1),
     'read zero = other(one,one)',
     'read owner = change(other(one,other(p,r)),other(one,other(q,s)))',
     col('expected',lambda p,q,r,s:p==r and q==s),
     'prove force(zero,0,other(owner,expected),0)',
     'refute covers([p,q],owner)','prove covers([p,q,r,s],owner)',
     'read tag = other(p,other(q,r))',
     'prove covers([p,q,tag],r)','prove covers([q,r,tag],p)',
     'refute covers([q,r],tag)',
     'read enabled = other(one,other(q,r))',
     'read asked = other(one,other(q,p))',
     'prove force(enabled,1,other(q,r),0)',
     'refute covers([p,r],enabled)','refute covers([p,r],asked)',
     'prove covers([enabled,r,p],asked)',
     'read right = change(other(one,q),r)',
     'read left = change(q,r)',
     'prove force(zero,0,other(other(right,left),r),0)',
     'prove force(left,1,right,0)']
file('Boundary.obl','\n'.join(src)+'\n')
