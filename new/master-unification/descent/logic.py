"""Extend the native tests using only emitted chart and transition data."""
from pathlib import Path
exec(Path('native.py').read_text().split('def nest(m)')[0])
from itertools import combinations as pairs,product
B=json.loads(Path('data/bank.json').read_text())
O=json.loads(Path('data/orbit.json').read_text())
Y,A,P=B['Y'],B['actors'],B['points']
def hit(x,y):return (Y[x]&Y[y]).bit_count()%2
def xor(terms):return functools.reduce(lambda a,b:'other('+a+','+b+')',terms)
def product_term(terms):return functools.reduce(lambda a,b:'change('+a+','+b+')',terms)
def symmetric(terms,d):
    layer=[product_term(z) for z in pairs(terms,d)]
    while len(layer)>1:layer=[xor(layer[k:k+2]) for k in range(0,len(layer),2)]
    return layer[0]
S=[i for i in range(256) if not B['Q'][i]]
src='model Spin { case 136 }\n'
ys=[f'y{i}' for i in range(10)]
for i,y in enumerate(ys):src+='read '+y+' = '+line(Y[x]>>i&1 for x in S)+'\n'
src+='read fourth = '+symmetric(ys,4)+'\n'
src+='read second = '+symmetric([ys[i] for i in B['blocks'][0]],2)+'\n'
src+='read exposed = other(fourth,second)\nread pos = '+line(int(x in P) for x in S)+'\n'
src+='prove force(fourth,1,pos,"free")\nrefute covers(fourth,pos)\nprove covers(exposed,pos)\nprove derive([fourth,second],pos)\n'
res=test('Spin',src)
assert res['exposed']==res['pos'] and sum(res['pos'])==10
parts=[];src='model Probe { case 12096 }\n'
for i,k in enumerate(O['proof']):
    bits=[int(sum(hit(k,x) for c in z for x in c)==2) for z in O['states']]
    name=f'z{i}';parts.append(name)
    src+='read '+name+' = '+line(bits)+'\n'
src+='read origin = '+line([1]+[0]*12095)+'\n'
src+='prove force(z0,1,origin,"free")\nprove covers('+line(parts)+',origin)\nprove derive('+line(parts)+',origin)\n'
for part in parts:
    src+='refute covers('+line(c for c in parts if c!=part)+',origin)\n'
test('Probe',src)
# Search both inequivalent ways to put the two labels in one five.
T={(a,x):y for a in A for x,y in zip(A,B['T'][str(a)])}
pt=O['base'][0]
edges=[x^y for x,y in pairs(pt,2)]
rows=list(product(range(2),repeat=3))
def actor(x):return f'p{x}' if x in [1<<i for i in range(8)] else f'made{x}'
src=(dst/'intro.txt').read_text()
src+='case full = '+line(map(actor,A))+'\n'
paths=[]
for bits in [edges[:2],[edges[0],pt[2]^pt[3]]]:
    start=tuple(bits[z] for a,b,z in rows)
    for label,f in [('X',lambda a,b:1),('CX',lambda a,b:a),('CCX',lambda a,b:a*b)]:
        end=tuple(bits[z^f(a,b)] for a,b,z in rows)
        ops=[tuple(bits[a] for a,b,z in rows),tuple(bits[b] for a,b,z in rows)]+[(e,)*8 for e in edges]
        seen=[{start:()},{end:()}];front=[[start],[end]]
        for j in range(20):
            i=j%2;new=[]
            for s in front[i]:
                for k,p in enumerate(ops):
                    u=tuple(T[x,y] for x,y in zip(p,s))
                    if u not in seen[i]:seen[i][u]=seen[i][s]+(k,);new.append(u)
            front[i]=new
            both=sorted(set(seen[0])&set(seen[1]))
            if both:break
        path=seen[0][both[0]]+seen[1][both[0]][::-1]
        desc=[(['x','y']+edges)[k] for k in path]
        print(bits,label,len(path),desc,'visited',list(map(len,seen)))
        paths.append([bits,label,desc])
        for r in range(8):
            cmd=actor(start[r])
            for k in path:cmd='turn('+actor(ops[k][r])+','+cmd+')'
            src+=f'g{len(paths)}r{r} = {cmd}\n'
            src+=f'read gt{len(paths)}r{r} = compare(g{len(paths)}r{r},full)\n'
            src+=f'prove covers(gt{len(paths)}r{r},compare({actor(end[r])},full))\n'
vals=test('Lines',src)
for j,(bits,label,path) in enumerate(paths):
    for r,(a,b,z) in enumerate(rows):
        v=1 if label=='X' else a if label=='CX' else a*b
        assert vals[f'g{j+1}r{r}']['coord']==bits[z^v]
save('logic',dict(gates=paths,receipts=receipts))
