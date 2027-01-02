"""Discover protected readers by actual exploration of both original tables."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import combinations as choose,product
from collections import Counter
first='84b335c834776c4ea9aaab076dcae8ec1982e53e:new/first-act/data/'
def old(file):return sp.check_output(['git','show',first+file+'.obl']).decode()
for f in ['Join','Return','Polar']:test(f,old(f))
T=[[22,41,73,134,97,146,148,104],[230,217,185,118,110,157,155,103]]
V=range(256);axes=[1<<i for i in range(8)]
def par(a):return a.bit_count()%2
def xor(v):return functools.reduce(int.__xor__,v,0)
def X(v):return functools.reduce(lambda a,b:f'other({a},{b})',v)
def span(v):return [xor(t for i,t in enumerate(v) if x>>i&1) for x in range(1<<len(v))]
def pairs(v):return zip(v[::2],v[1::2])
header=[];maps=[];B=[];Q=[]
for name,t in zip('EU',T):
    src=f'model Root{name} {{ port [a0,a1,a2,a3,a4,a5,a6,a7] compare = '+line(t)+' }\n'
    for x in V:src+=f'p{x} = '+(X([f'a{i}' for i in range(8) if x>>i&1]) if x else 'other(a0,a0)')+'\n'
    src+='case bank = '+line(f'p{i}' for i in V)+'\n'
    header.append(src)
    src+=''.join(f'read hit{i} = compare(p{i},bank)\n' for i in V)
    src+='prove covers('+line('hit'+str(i) for i in axes)+','+line(V)+')\nrefute covers(hit1,hit2)\n'
    out=test('Root'+name,src)
    b=[out[f'hit{i}'] for i in V]
    assert all(b[x][y]==par(xor(t[i] for i in range(8) if x>>i&1)&y) for x,y in product(V,repeat=2))
    def eta(x,y):return par(x&y)^par(xor(t[i]&((1<<i)-1) for i in range(8) if x>>i&1)&y)
    q=[eta(x,x) for x in V]
    assert sum(q)==120 and all(q[x^y]^q[x]^q[y]==b[x][y] for x,y in product(V,repeat=2))
    B.append(b);Q.append(q)
assert B[0][3]==B[1][3]
h=1^2;A=96
assert all(b[1][2] and b[h][A] and q[h] and not q[A] for b,q in zip(B,Q))
tree={};stock=axes[:];growth=[8]
while True:
    new={}
    for a,c in choose(stock,2):
        if a^c not in stock and all(b[a][c] for b in B):new.setdefault(a^c,(a,c))
    if not new:break
    tree.update(new);stock+=list(new);growth.append(len(stock))
def p(x):return ('p' if x in axes else 'made')+str(x)
print('joint production',growth,'Q intersection',sum(all(q[x] for q in Q) for x in V))
assert tree[h]==(1,2)
W=[i for i in V if not B[0][h][i]]
actors=sorted(set(stock)&set(W)-{h})
print('joint silent actors',actors)
for t in range(2):
    b=B[t];q=Q[t];src=header[t]
    for k,(i,j) in tree.items():src+=f'made{k} = produce({p(i)},{p(j)})\n'
    src+='read gh = compare(made3,bank)\nprove covers(gh,compare(p3,bank))\n'
    header[t]=src
    src+=''.join(f't{i}x{j} = turn({p(i)},p{j})\n' for i in actors for j in W if not q[j] and j)
    out=test('Motion'+'EU'[t],src)
    assert all(out[p(i)]['coord']==i for i in tree)
    maps.append({(i,j):out[f't{i}x{j}']['coord'] for i in actors for j in W if not q[j] and j})
paths={(6,6):()};stack=list(paths)
for pt in stack:
    for i in actors:
        u=tuple(maps[k][i,pt[k]] for k in range(2))
        if u not in paths:paths[u]=paths[pt]+(i,);stack.append(u)
print('joint orbit',len(paths),sorted(Counter(map(len,paths.values())).items()))
assert len(paths)==63**2
probe=dst/'Ask.obl';probe.write_text(old('Ask'))
def ask():
    r=sp.run([exe,'run',probe],capture_output=True)
    js=json.loads(r.stdout)['payload']['result']['judgments']
    assert r.returncode==2 and len(js)==64 and all(j['evidence']['status']=='forced' for j in js)
    return [int(j['evidence']['value']) for j in js]
ans=ask()
assert ans==ask()==[B[0][x][y] for x,y in product(axes,repeat=2)]
print('Ask oracle, exit 2 as designed',sum(ans),'positive of 64')
def pick(t):
    b,q=B[t],Q[t]
    todo=[i for i in W if i and not q[i] and not b[A][i]]
    return [(x,y) for x,y in choose(todo,2) if b[x][y]]
def cost(pr):return sum(len(paths[z]) for z in pr)
choices=[]
for (i,j),(c,d) in product(pick(0),pick(1)):
    choices.append(min([[(i,c),(j,d)],[(i,d),(j,c)]],key=cost))
choices.sort(key=cost)
def find(v):
    if len(v)==6:return v
    for x,y in choices:
        if all(not B[t][r[t]][s[t]] for r in v for s in (x,y) for t in range(2)):
            u=find(v+[x,y])
            if u:return u
basis=find([])
basis.append(tuple(h^a^b for a,b in zip(*basis[:2])))
print('spectator and parity probes',basis,'issued words',[paths[v] for v in basis], 'sum',cost(basis))
assert all(len(set(span(w)))==128 for w in zip(*basis))
for t in range(2):
    b,q=B[t],Q[t];keys=[v[t] for v in basis]
    J=[A,A^h]+keys[:6]
    def coord(y):
        return sum(b[y][v]<<(2*i) for i,(u,v) in enumerate(pairs(J)))+sum(b[y][u]<<(2*i+1) for i,(u,v) in enumerate(pairs(J)))
    assert all(x==xor(j for i,j in enumerate(J) if coord(x)>>i&1) for x in V)
    src='model Words { case 256 }\n'
    for y in V:
        fac=[]
        for i in range(8):
            if coord(y)>>i&1:
                fac.append('word("'+'I'*(i//2)+'XZ'[i%2]+'I'*(3-i//2)+'")')
        src+=f'w{y} = '+(functools.reduce(lambda x,y:'enact('+x+','+y+')',fac) if fac else 'word("IIII")')+'\n'
    src+='read signs = '+line(f'enact(enact(w{i},w{i}),"sign")' for i in V)+'\n'
    src+='prove covers(signs,'+line(q)+')\nrefute covers(signs,'+line(b[h])+')\n'
    signs=test('Words'+'EU'[t],src)['signs']
    assert signs==q
    src=header[t]
    for j,pair in enumerate(basis):
        expr='p6'
        for i in paths[pair]:expr=f'turn({p(i)},{expr})'
        src+=f'v{j} = {expr}\nread r{j} = compare(v{j},bank)\n'
    src+='read sw = '+line(signs)+'\n'
    src+='read odd = other(r6,other(r0,r1))\nread spectator = '+X(f'change(r{i},r{i+1})' for i in [0,2,4])+'\n'
    src+='read recovered = other(sw,spectator)\nread passbit = other(recovered,change(recovered,odd))\n'
    src+='read want = other(compare(p96,bank),change(odd,compare(p96,bank)))\n'
    r=[f'r{i}' for i in range(7)]
    src+='refute covers('+line(r)+',want)\nprove force(odd,0,want,"free")\nprove force(odd,1,want,0)\n'
    src+='prove derive('+line(r+['sw'])+',want)\nprove covers(passbit,want)\n'
    rec=[2*b[h][x]+(b[A][x] if not b[h][x] else 0) for x in V]
    for i in range(7):src+='refute covers('+line(r[:i]+r[i+1:]+['sw'])+','+line(rec)+')\n'
    result=test('Bridge'+'EU'[t],src)
    assert result['odd']==b[h] and result['passbit']==result['want']==[v%2 for v in rec]
    assert all(result[f'r{i}']==b[k] for i,k in enumerate(keys))
    assert len({(b[h][x],b[A][x],*[b[k][x] for k in keys]) for x in V})==256
save('plan',dict(B=T,h=h,anchor=A,actors=actors,basis=basis,paths=[paths[v] for v in basis],production=tree))
save('native',receipts)
