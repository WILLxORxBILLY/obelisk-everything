"""Join native, Swift and Bristol rows. Derive the exact S5/S6 graph from the register."""
import sys,json,hashlib
from itertools import combinations,permutations
from pathlib import Path
def read(p):return json.loads(Path(p+'.json').read_text())
def emit(p,b):
    if '--write'in sys.argv:Path(p).write_bytes(b)
    assert b==Path(p).read_bytes()
    print(p,len(b),hashlib.sha256(b).hexdigest())
def rank(X):
    piv={}
    for x in X:
        while x and x.bit_length() in piv:x^=piv[x.bit_length()]
        if x:piv[x.bit_length()]=x
    return len(piv)
def parity(t):return t.bit_count()%2
def mask(s):return sum(1<<i for i in s)
def bits(a):return [i for i in range(16)if a>>i&1]
def pack(bits):return sum(b<<i for i,b in enumerate(bits))
x=read('../cell');a=read('../orbit');b=read('../../orbit')
t=read('../build')['tests'];w=read('../../../dynamic23/comparison')['histories']
s=read('../solver');f=x['signs'];N=b['actions'];z=x['labels']
assert len(t)==len(w)==len(z)==44 and len(set(z))==16
assert x['actions']==N[:4] and b['truth'][0]==pack(f)
assert all(pack(r[:4])==j and r[-1]==f[j]==y for r,j,y in zip(t,z,s['requests'][0]['targets']))
steps=Path('../sign.bristol').read_text().strip().splitlines()[4:]
ops=[[o.split()[-1],*map(int,o.split()[2:-1])]for o in steps]
for r in t:
    for op,*args,out in ops:
        u,v=r[args[0]],r[args[-1]]
        assert r[out]==dict(INV=1^u,XOR=u^v,AND=u&v)[op]
repair=s['results'][0]['repair']
assert repair['probes']==[1,3,5,6] and repair['optimal_count']==1
assert s['results'][1]['memory']['ids']==list(range(16))
coll=s['results'][0]['current']['collision']
assert coll==[0,3] and s['results'][1]['current']['collision']==[1,2]
C=[[pack(q)for q in a['columns']],b['truth']]
P=[a['words'],b['paths']]
R=[]
for m,(cols,paths)in enumerate(zip(C,P),4):
    for y,u in zip(cols,paths,strict=True):
        r=list(range(16))
        for k in u:r=[N[k][j]for j in r]
        assert pack(f[j]for j in r)==y
        assert all(pack((y>>j)&1 for j in n)in cols for n in N[:m])
    assert len(set(cols))==len(cols)
    table=[]
    for h in range(max(map(len,paths))+1):
        J=[y for y,u in zip(cols,paths)if len(u)<=h]
        table.append([len(J),len(set(tuple(q>>i&1 for q in J)for i in range(16))),rank(J),rank([q^J[0]for q in J])])
    R.append(table)
    print(m,'turns, horizons 0 to',len(table)-1,'questions, classes, rank, contrast rank',table)
# Search smallest parity witness on nonzero coordinates, with no stipulated geometry.
U=min((bits(v)for v in range(0,1<<16,2)if all(parity(c&v)for c in C[0])),key=len)
assert U==[5,10,12,13,14]
vertices=[0,5,13,12,14,10] # 0 here denotes the star, not cell zero
assert set(vertices)=={0,*U}
edges=list(combinations(vertices,2))
assert sorted(x^y for x,y in edges)==list(range(1,16))
swaps=[]
for n in N:
    def match(a,b):
        def s(u):return b if u==a else a if u==b else u
        return all(n[i^j]==s(i)^s(j)for i,j in edges)and n[0]==0
    pair,=[p for p in edges if match(*p)]
    swaps.append(pair)
assert len(set(swaps))==5 and set(swaps[:4])==set(zip(vertices[1:],vertices[2:])) and swaps[4]==(0,5)
def displaced(a,b):
    def rename(v):return b if v==a else a if v==b else v
    return sorted(i^j for i,j in edges if f[i^j]!=f[rename(i)^rename(j)])
assert displaced(5,10)==sorted([13^5,13^10])
assert displaced(13,14)==sorted([13,14,14^10,13^10])
assert sum(f[j]for j in U)==1 and sum(f[N[4][j]]for j in U)==2
print('contrast support after swapping 5 and 10',displaced(5,10),'after swapping 13 and 14',displaced(13,14))
for m in range(2):
    orbit=[]
    for p in permutations(vertices):
        if m==0 and p[0]!=0:continue
        g=dict(zip(vertices,p))
        r=[0]*16
        for i,j in edges:r[i^j]=f[g[i]^g[j]]
        orbit.append(pack(r))
    assert set(orbit)==set(C[m])
    print('generated permutations, stabilizer, orbit, XOR odd',len(orbit),orbit.count(pack(f)),len(C[m]),sum(parity(q&mask(U))for q in C[m]))
out=dict(z=z,words=w,menu=x['menu'],probes=x['probes'],tests=t,ops=ops,selection=repair['probes'],repair=repair['record_ids'],collision=coll,states=x['states'],signs=f,actions=N,paths=P,truth=C,rows=R,V=vertices,swaps=swaps)
emit('data.json',(json.dumps(out,separators=(',',':'))+'\n').encode())
pin='https://github.com/WILLxORxBILLY/obelisk-everything/blob/codex/fork-beal-saturation-24d3d68/new/fork-beal/after/bank24/'
emit('index.html',Path('page.html').read_text().replace('@ROOT@',pin).replace('@RAW@',json.dumps(out,separators=(',',':'))).encode())
