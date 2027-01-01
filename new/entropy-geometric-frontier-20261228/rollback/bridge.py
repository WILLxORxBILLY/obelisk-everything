"""Two peer interfaces, checked against the same labels. All outputs are finite."""
import json
from pathlib import Path
from collections import Counter
from fractions import Fraction as F
L=json.loads(Path('ledger.json').read_text())
words=[];codes={};fix={}
for line in Path('blueprint.tsv').read_text().splitlines()[1:]:
    i,g,c,q,l,j,s,p,a,h,b=map(int,line.split())
    assert i==len(words) and (g,c) not in codes
    codes[g,c]=i
    if i:
        assert 0<=p<i and 0<=a<=4 and h==int(a!=4)
        u=words[p]+'ABCDE'[a]
    else:
        assert p==a==-1
        u=''
    words.append(u)
    k=L['node'][u]
    assert (g,q,j,b,s)==(k['g'],k['q'],k['j'],k['b'],L['Q'][q]['n'])
    fix[(g,k['r'])]=c
assert set(words)==set(L['node']) and len(fix)==len(codes)==231
print('Blueprint 24 agrees on all 231 (G,Q,j,b) and predecessor histories, peak',max(c for g,c in codes)+1)
D=json.loads(Path('../marked/data.json').read_text())
B=D['B']
def hit(x,y):
    return sum((y&r).bit_count() for i,r in enumerate(B) if x>>i&1)%2
nb=[[v for v in range(64) if hit(u,v)] for u in range(64)]
assert [len(y) for y in nb]==[0]+[32]*63
def prod(v):
    return [sum(v[x]*v[x^y] for x in nb[y]) for y in range(64)]
def vec(s):
    c=Counter(s)
    return [c[k] for k in range(64)]
def project(v):
    c=[0]*16
    for i,x in enumerate(v):c[(i&3)+((i>>2)&12)]+=x
    return c
def err(v):
    return max(F(v[i],v[j]) for i in range(1,64) for j in nb[i])-1
def U(c):
    return sum(F(4*x*c[i^4],x+c[i^4])for i,x in enumerate(c) if i&4==0)/sum(c)
seed=vec(D['X']);assert min(seed)>0
T=seed
series=[]
for n in range(8):
    m=sum(T);c=project(T)
    series.append([n,str(m),str(err(T)),str(U(c)),str(min(T[1:])),str(1+min(T[1:])//(n+1)**2)])
    print('complete',n,'digits',len(str(m)),'min',str(min(T[1:])),'edge excess',format(float(err(T)),'.9g'),'U',format(float(U(c)),'.10g'))
    T=[x+y for x,y in zip(seed,prod(T))]
# Four orders of the very same real seeds. A complete row is compared with the square.
curves=[]
for S in (D['X'],D['X'][::-1],sorted(D['X']),sorted(D['X'],reverse=True)):
    row=seed[:];f=[];Y=[]
    for j,y in enumerate(S):
        for x in S[:j]:
            if hit(x,y):
                Y.extend([x^y]*2);row[x^y]+=2
        if j%16==15:
            assert row==[x+y for x,y in zip(seed,prod(vec(S[:j+1])))]
        if j%4==3 or j in (0,511):
            f.append([j+1,sum(row),str(U(project(row))),str(err(row))])
    assert vec(S+Y)==row and row==[x+y for x,y in zip(seed,prod(seed))]
    curves.append(f)
assert len({f[-1][2] for f in curves})==1 and len({f[63][2]for f in curves})>=3
print('First boundary',curves[0][-1], 'distinct internal profiles',len({str(v)for v in curves}))
Path('bridge.json').write_text(json.dumps(dict(series=series,curves=curves),separators=(',',':'))+'\n')
