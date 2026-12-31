"""Exact closure and compiling 510-bit affine transport from the raw nine-bit packet."""
import json, math
from pathlib import Path
from itertools import combinations
p=json.loads(Path('../packet/data.json').read_text())
S=list(map(int,p['trace']))
N=512
T=list(range(N))
Q=[sum(S[(i+j)%512]<<j for j in range(9)) for i in T]
assert sorted(Q)==T
a=[Q[(Q.index(i)+1)%N] for i in T]
b=[i^1 for i in T]
assert [Q.index(Q[i]^1) for i in T]==p["pulsePrescribed"]
def cycles(permutation):
    assert sorted(permutation)==T
    seen=set()
    z=[]
    for x in T:
        if x in seen:continue
        n=0
        while x not in seen:
            seen.add(x)
            n+=1
            x=permutation[x]
        z.append(n)
    return sorted(z)
def order(q):
    assert all(q%i for i in range(2,math.isqrt(q)+1))
    return next(k for k in range(1,q) if pow(2,k,q)==1)
runs=[81,280,154,6,381]
f=Q[:]
for n in runs:
    for _ in range(n):f=[a[i] for i in f]
    f=[b[i] for i in f]
lengths=cycles([Q.index(i) for i in f])
assert lengths==[139,373]
orders=list(map(order,lengths))
assert orders==[138,372] and math.lcm(*orders)>sum(orders)
def anf(xs):
    r=list(xs)
    for j in range(9):
        for i in T:
            if (i>>j)&1:r[i]^=r[i^(1<<j)]
    return [i for i in T if r[i]]
def rows(g):
    return [max(anf((int((x&k)==k) for x in g)))+1 for k in range(511)]
def close(v,u):
    while True:
        z=max(u,max(v[:u]))
        if z==u:return u
        u=z
sign=anf(S)
assert max(sign)==264 and [j for j in sign if j>=256]==[264]
heights=[rows(p[k]) for k in ('pulsePrescribed','pulseOptimized')]
assert [[close(v,u) for v in heights] for u in [257,265]]==[[511,257],[511,265]]
assert heights[0][22]==511 and max(heights[1][:257])==257

# Independent bit-parallel Boolean net, evaluated at all 512 cases.
full=(1<<512)-1
def bits(test):
    return sum(int(test(i))<<i for i in T)
inputs=[bits(lambda i:(i>>j)&1) for j in range(9)]
lines=['# Exact affine register on raw packet codes. Test references enter only after the network.',
    'model Store {',' port [u,v]',' compare = [[0,1],[1,0]]','}']
V={}
def read(z,x):
    lines.append('read '+z+' = ['+','.join(str(x>>i&1) for i in T)+']')
    V[z]=x
def gate(u,v,op='other'):
    z='r'+str(len(V))
    lines.append('read '+z+' = '+op+'('+u+','+v+')')
    V[z]=V[u]^V[v] if op=='other' else V[u]&V[v]
    return z
def add(*v):
    if len(v)==1:return v[0]
    i=len(v)//2
    return gate(add(*v[:i]),add(*v[i:]))
def mul(u,v):return gate(u,v,'change')
read('ones',full)
X=['x'+str(j) for j in range(9)]
for z,v in zip(X,inputs):read(z,v)
D=[add(X[0],'ones'),X[0]]
for r in range(1,8):
    hi=[mul(x,X[r]) for x in D[:-1]]
    hi+=[add(*hi,X[r])]
    D=[add(x,y) for x,y in zip(D,hi)]+hi
assert len(D)==256
G=[mul(add(d,D[255]),X[8]) for d in D[:254]]
G.append(add(*G,X[8]))
pairs=[add(d,y) for d,y in zip(D,G)]+[D[255]]+G
assert len(pairs)==511
cur=pairs[:510]
assert sum('change(' in l for l in lines)==501
assert all(V[x]==(1<<i)|(1<<511) for i,x in enumerate(pairs))

def live(ids):
    # v510 is derived from the current register using its affine parity constraint.
    return ids+[add('ones',*ids),gate('ones','ones')]
def move(ids,perm):
    bank=live(ids)
    ip=[perm.index(i) for i in T]
    return [add(bank[ip[i]],bank[ip[511]]) for i in range(510)]
def decoder(ids):
    return add(*live(ids)[1::2])
def check(ids,values):
    for j,z in enumerate(ids):
        assert V[z]==bits(lambda i: values[i] in (j,511))
    y=decoder(ids)
    assert V[y]==bits(lambda i:values[i]&1)
    return y
assert V[check(cur,T)]==inputs[0]
adv=move(cur,a)
pul=move(cur,b)
y=check(adv,a);z=check(pul,b)
chain=move(adv,b)
w=check(chain,[b[i] for i in a])
assert sum('change(' in l for l in lines)==501
network=len(V)
# Use external answers only as the independent harness. Full vector truth columns
# are validated by the Python compiler above. Probe once, then again after feedback.
lines.append('# Final-answer tests only. No dependency back into the register.')
for name,wanted,out in [('nextbit',inputs[1],y),('pulsebit',full^inputs[0],z),('jointbit',full^inputs[1],w)]:
    read(name,wanted)
    lines.append('prove force(ones,1,other('+name+','+out+'),0)')
lines.append('refute covers(x0,'+y+')')
Path('Store.obl').write_text('\n'.join(lines)+'\n')
info=dict(runs=runs,lengths=lengths,orders=orders,lcm=math.lcm(*orders),code=510,
          gateCount=501,wireDefinitions=network,signHeight=max(sign)+1,
          pulseHeight=heights[0][22],maxFreeHeight=max(heights[1][:257]))
Path('affine.json').write_text(json.dumps(info,indent=2)+'\n')
print('Order witness and affine register',info)

if __name__=='__main__':
    import subprocess,os
    verdict=json.loads(subprocess.check_output([os.environ['B'],'run','Store.obl']))['payload']['result']
    assert verdict['all_satisfied']
    assert set(verdict['values'])==set(V)
    for name,col in verdict['values'].items():
        assert len(col)==512 and sum(int(c)<<j for j,c in enumerate(col))==V[name]
    print(len(V),'columns × 512 assignments matched, including the loader, both updates and joint feedback.')
