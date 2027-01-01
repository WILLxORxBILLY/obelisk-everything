"""Independent call filtration. Check the raw words as star transpositions and inversion lifts."""
import runpy,json
from pathlib import Path
from math import comb
from itertools import permutations
assert __debug__
s=runpy.run_path("slices.py");Basis=s["Basis"]
words=['01020102','0120310213','012304210324','01234105321435']
def parity(k,w):
    z=list(range(k+1));E=set()
    for j in w:
        E^={tuple(sorted((z[j],z[k])))}
        z[j],z[k]=z[k],z[j]
    assert z==list(range(k+1))
    return sorted(E)
def value(x,E):
    return sum(x>>a & x>>b & 1 for a,b in E)%2
def lifted(x,k,w):
    mask=sign=0
    for j in w:
        if (x>>j^x>>k^mask>>j^mask.bit_count())&1:
            sign^=(mask>>(j+1)).bit_count()%2
            mask^=1<<j
    assert mask==0
    return sign
def cost(k):
    return 0 if k==0 else max(8,2*k+2*((k+5)//6))
proof=[]
for k,word in enumerate(words,3):
    w=list(map(int,word));E=parity(k,w)
    assert len(w)==cost(k)
    for x in range(2<<k):
        assert lifted(x,k,w)==value(x,E)==value((2<<k)-1-x,E)
    raw=sum((-1)**(x.bit_count()+value(x,E))for x in range(1<<k))
    assert raw
    print(k,word,E,raw)
    proof.append(dict(k=k,w=w,E=E,raw=raw))
def ranks(row):
    t=0 if min(row['p'],row['N']-row['p'])==1 else min(row['p']-int(2*row['p']==row['N']),row['N']-row['p'])
    n=row['N']-int(2*row['p']==row['N'])
    steps={cost(j):comb(n,j)for j in range(t+1)}
    price=last=0
    for j,v in steps.items():
        price+=j*(v-last);last=v
    assert last==row['h']
    return dict(N=row['N'],p=row['p'],rank=steps,calls=price)
grid=[ranks(z)for z in json.load(open("slices.json"))["grid"]]
# Obtain lower certificates from actual lifted sign words, modulo 127.
for r in grid:
    n,p=r['N'],r['p']
    if p>n//2 or n>11 or p==1:continue
    X=s["grades"](n,p);B=Basis(len(X));B.add(B.mask//127)
    for c,goal in r['rank'].items():
        if not c:continue
        w=words[(c-8)//2]
        for P in permutations(range(n-1),max(map(int,w))+1):
            m=[P[int(j)]for j in w]
            E=parity(n-1,m)
            b=sum(value(x,E)<<16*i for i,x in enumerate(X))
            B.add(b)
            if len(B.piv)==goal:break
        assert len(B.piv)==goal
    print(n,p,r['rank'],r['calls'])
Path("calls.json").write_text(json.dumps(dict(proof=proof,grid=grid),separators=(',',':'))+'\n')
# Same calibrated inputs. Reuse original grade declarations, no lookup output wires.
a=[x for x in Path("native/Subset5.obl").read_text().split('read spin')[0].splitlines() if not x.startswith(('prove','refute'))]
def read(name,v):
    a.append('read '+name+' = '+v);return name
def xor(x):
    return 'blank' if not x else x[0] if len(x)==1 else 'other('+xor(x[:-1])+','+x[-1]+')'
def compile(w):
    x=['m'+str(i)for i in range(4)];h=['hit'+str(i)for i in range(4)];z='z'
    for j in (ord(t)-65 for t in w):
        y=str(len(a))
        z=read('ans'+y,f'other({z},change({h[j]},{xor(x[j+1:])}))')
        x[j]=read('coord'+y,xor([x[j],h[j]]))
        h=[v if i==j else read('guard'+y+'a'+str(i),xor([v,h[j]]))for i,v in enumerate(h)]
    return x,z
def test(x,y,b):
    a.append(f'prove force(blank,0,other({x},{y}),{b})')
old='ABDACBACDBCD';new='ABCABDCBDACD'
for w in [old,new,new[:-2],new[:8]]:
    if len(w)==12:assert len(parity(4,[ord(t)-65 for t in w]))==10
    x,z=compile(w)
    if len(w)==12:
        for j,h in enumerate(x):test(h,'m'+str(j),0)
        test(z,'z',1)
        if w==new:test(z,previous,0)
        previous=z
    else:
        a.append('refute force(blank,0,other('+z+',z),1)')
Path('Diameter.obl').write_text('\n'.join(a)+'\n')
