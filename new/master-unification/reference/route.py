"""Clean Boolean control from the common native positive stock."""
from pathlib import Path
exec(Path('../descent/native.py').read_text().split('def nest(m)')[0])
from itertools import combinations as choose,product
plan=json.loads((dst/'plan.json').read_text())
def hit(t,a,b):return sum((r&b).bit_count() for i,r in enumerate(plan['B'][t]) if a>>i&1)%2
offered=sorted(list(map(int,plan['production']))+[1<<i for i in range(8)])
star=next([1,2,x,y] for x,y in choose(offered[2:],2) if all(hit(t,a,b) for a,b in choose([1,2,x,y],2) for t in range(2)))
lines=star+[x^y for x,y in choose(star,2)]
print('common star',star,'lines',lines)
assert set(lines)<=set(offered)
def p(a):return ('p' if a.bit_count()==1 else 'made')+str(a)
def init(t):return (dst/('Motion'+t+'.obl')).read_text().split('read gh')[0]
trans={}
for t in 'EU':
    src=init(t)+'case allrows = '+line(map(p,lines))+'\nread rr = compare(p1,allrows)\nprove covers(rr,rr)\n'
    src+=''.join(f't{a}x{x} = turn({p(a)},{p(x)})\n' for a,x in product(lines,repeat=2))
    out=test('Table'+t,src)
    d={(a,x):out[f't{a}x{x}']['coord'] for a,x in product(lines,repeat=2)}
    assert set(d.values())==set(lines) and all(d[a,d[a,x]]==x for a,x in d)
    if trans:assert trans==d
    trans=d
rows=list(product(range(2),repeat=3))
def synth(f):
    start=tuple(z+1 for a,b,z in rows)
    end=tuple((z^f(a,b))+1 for a,b,z in rows)
    cmds=['x','y']+lines
    ops=[tuple(a+1 for a,b,z in rows),tuple(b+1 for a,b,z in rows)]+[(k,)*8 for k in lines]
    seen=[{start:[]},{end:[]}];front=[[start],[end]]
    for level in range(30):
        i=level%2;nxt=[]
        for v in front[i]:
            for k,col in enumerate(ops):
                val=tuple(trans[a,x] for a,x in zip(col,v))
                if val not in seen[i]:seen[i][val]=seen[i][v]+[cmds[k]];nxt.append(val)
        front[i]=nxt
        m=min(set(seen[0])&set(seen[1]),default=None)
        if m is not None:
            path=seen[0][m]+seen[1][m][::-1]
            print('minimum',len(path),path,list(map(len,seen)))
            return path
    raise AssertionError
functions=[lambda a,b:1,lambda a,b:a,lambda a,b:a*b]
X,CX,CCX=paths=[synth(f) for f in functions]
def turnpath(a,b,z,path):
    t=z+1
    for k in path:t=trans[{'x':1+a,'y':1+b}.get(k,k),t]
    assert t in (1,2)
    return t-1
for t in 'EU':
    src=init(t)+'case allrows = '+line(map(p,lines))+'\n'
    for j,path in enumerate(paths):
        for i,(a,b,z) in enumerate(rows):
            v=p(1+z)
            for k in path:v='turn('+p({'x':1+a,'y':1+b}.get(k,k))+','+v+')'
            src+=f'a{j}r{i} = {v}\nprove covers(compare(a{j}r{i},allrows),compare({p(1+(z^functions[j](a,b)))},allrows))\n'
    out=test('Gates'+t,src)
    assert all(out[f'a{j}r{i}']['coord']==1+(z^f(a,b)) for j,f in enumerate(functions) for i,(a,b,z) in enumerate(rows))
for v in range(256):
    bits=[v>>i&1 for i in range(8)]
    for dirty in range(4):
        d,e=dirty//2,dirty%2
        for i in [6,0,1]:d=turnpath(bits[i],0,d,CX)
        e=turnpath(bits[7],0,e,CX)
        for i in (0,2,4):e=turnpath(bits[i],bits[i+1],e,CCX)
        assert d==dirty//2^bits[6]^bits[0]^bits[1]
        assert e==dirty%2^bits[7]^(bits[0]&bits[1])^(bits[2]&bits[3])^(bits[4]&bits[5])
        for i in (4,2,0):e=turnpath(bits[i],bits[i+1],e,CCX[::-1])
        e=turnpath(bits[7],0,e,CX[::-1])
        for i in (1,0,6):d=turnpath(bits[i],0,d,CX[::-1])
        assert 2*d+e==dirty
print('1024 controller starts and inverse. forward F18',4*len(CX)+3*len(CCX))
save('route',dict(lines=lines,gates=paths,receipts=receipts))
