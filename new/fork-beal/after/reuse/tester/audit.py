"""Native all-pairs audit, with an independent contraction via acquire.calibrated."""
import json
import sys
from collections import Counter
from hashlib import sha256
from itertools import combinations,product
from pathlib import Path
from subprocess import check_output
from tempfile import TemporaryDirectory

root=Path(__file__).resolve().parent
sys.path[:0]=[str(root),str(root.parent),str(root.parent/'native')]
from batch import Print,trial
from acquire import calibrated,units,meet,total,frame,oracle
from emit import Circuit
from routing import Board,fixtures
F=[4,8,13,14,44,35,47,16]

def sha(z):return sha256(z).hexdigest()

def write(name,b):
    if '--record' in sys.argv:(root/name).write_bytes(b)
    assert b==(root/name).read_bytes(),name

def native(binary,name,src):
    with TemporaryDirectory() as tmp:
        (Path(tmp)/name).write_bytes(src)
        out=check_output([binary,'run',name],cwd=tmp)
    payload=json.loads(out)['payload']
    assert payload['input']['source_sha256']==sha(src)
    assert payload['result']['all_satisfied']
    return payload['result']['values'],out

def run(binary,r,d,cert=False):
    size=1<<r
    pairs=trial if cert else list(product(range(size),repeat=2))
    src,groups=Print(r,d,pairs).emit(cert)
    src=src.encode()
    if cert:write('Counter.obl',src)
    data,out=native(binary,'Counter.obl',src)
    if cert:assert out==(root/'Counter.json').read_bytes()
    c=calibrated(r,d)
    E=units(r)
    U=[14,13,11,7]+E[4:]
    op=[[sum(e*c(a,b,e) for e in E) for b in E] for a in E]
    def P(x,y):
        return total(w for i,col in enumerate(op) if x>>i&1
                     for j,w in enumerate(col) if y>>j&1)
    assert all(P(a,a)==a==P(a,size-1) for a in range(size))
    counts=Counter()
    rows=[]
    def values(k):
        return [sum(data[v][k]<<j for j,v in enumerate(g)) for g in groups]
    for k,(x,y) in enumerate(pairs):
        a=P(x,y)
        b=P(x,a)
        if r==6 and d==3:assert a==meet(F,x,y)
        u=meet(U,x,y)
        got=values(k)
        assert got==[a,b,u,meet(U,x,u),x&y,x&(x&y)]
        assert data['bad'][k]==(a!=b)
        assert data['twinBad'][k]==data['baseBad'][k]==0
        assert data['firstDiff'][k]==(a!=u) and data['secondDiff'][k]==(b!=u)
        counts[a!=b,a==u]+=1
        rows.append([x,y,*got])
    bad=sum(data['bad'])
    print(r,d,'pairs',len(pairs),'reject',bad,'reject & equal U first',counts[True,True])
    meta=dict(r=r,mask=d,total=len(pairs),bad=bad,hidden=counts[True,True],bytes=len(src),
              change=src.count(b'change('),other=src.count(b'other('),input=sha(src),output=sha(out))
    if cert:
        assert rows[0][:6]==[2,1,12,0,12,12]
        board=json.loads((root.parent/'native/route.json').read_bytes())['boards'][0]
        assert board['rows'][4:6]==[2,1]
        for name,index in [('E',6),('U',4)]:
            twin=next(row for row in board['controls'] if row['name']=='Complete' and row['frame']==name)
            assert [twin['profiles'][i] for i in [1,3]]==rows[0][index:index+2]
        meta.update(rows=rows)
    else:
        flags=data['bad']
        grid=[''.join(map(str,flags[i:i+size])) for i in range(0,len(flags),size)]
        hist=Counter(a.count('1') for a in grid)
        assert hist=={0:14*(size//32),3*size//4:18*(size//32)}
        assert bad*64==len(pairs)*27
        assert all(flags[x*size+y]==0 for x in range(size) for y in (x,0,size-1))
        meta.update(grid=grid,nonzero=18*(size//32),rowWeight=3*size//4)
    return meta

def relabel(x):
    return (x&48) | ((x&3)<<2) | ((x>>2)&3)

def closure(c,b,seeds,names,label):
    bank=dict(zip(seeds,names))
    chain=[]
    prev=0
    while len(bank)>prev:
        prev=len(bank)
        for x,y in combinations(sorted(bank),2):
            z=x^y
            if b.B(x,y) and z not in bank:
                bank[z]=c.op('produce',bank[x],bank[y])
                chain.append([x,y,z])
    assert all(x^y in bank for x,y in combinations(bank,2) if b.B(x,y))
    c.lines.append('case '+label+' = ['+','.join(bank[x] for x in sorted(bank))+']')
    for i in b.indices:c.op('compare','e'+str(i),label,label+str(i))
    return sorted(bank),chain

def redundant(binary,F,name,d,expected):
    from functools import reduce
    b=Board(*fixtures[0])
    c=Circuit(b)
    names=[f'e{i}' for i in b.indices]+[f'v{i}' for i in range(len(F))]+['idle']
    actors=[f'v{i}' for i in range(len(F))]
    vals=b.E+F+[0]
    table=[[b.B(x,y) for y in vals] for x in vals]
    prefix='model Eight {\n port ['+','.join(names)+']\n compare = '+json.dumps(
        table,separators=(',',':'))+'\n}\n'
    def call(a,z):
        lanes=[]
        for v in actors:
            last=c.turn(v,c.turn(c.const(a),c.turn(v,z)))
            lanes.append(c.xor(last,z))
            back=c.turn(v,c.turn(c.const(a),c.turn(v,last)))
            c.back.append(c.xor(back,z))
        return reduce(c.xor,lanes)
    assert len(set(F))==8 and all(v.bit_count()%2==1 for v in F)
    assert all(meet(F,e,e)==e for e in b.E)
    op=oracle(F)
    assert sum(op(x,y,z)<<k for k,(x,y,z) in enumerate(combinations(b.E[:5],3)))==d
    proof={}
    if d==731:
        G=[62,61,47,31,59,55]
        assert frame(G)
        assert [total(g for i,g in enumerate(G) if v>>i&1) for v in [4,8,13,14,44,35,47,16]]==F
        proof['isometry']=G
        A,proof['fromE']=closure(c,b,b.E,[f'e{i}' for i in b.indices],'axis')
        H,proof['fromH']=closure(c,b,F,actors,'extra')
        assert A==H and len(A)==36
        proof['bank']=A
    L=[]
    for y in b.E:
        z=c.const(y)
        L.append(reduce(c.xor,[c.xor(c.turn(v,z),z) for v in actors]))
    panel=[call(b.x,c.const(y)) for y in b.tests]
    raw1=call(16,c.const(32))
    once=c.correct(16,c.const(32),raw1)
    lift=c.lift(once)
    raw2=call(16,lift)
    twice=c.correct(16,lift,raw2)
    good=c.test(c.xor(once,twice))
    c.lines.append(f'read verdict = [{good}]')
    c.lines.append('case answers = ['+','.join(L+panel+[raw1,once,lift,raw2,twice])+']')
    c.lines.append('case restored = ['+','.join(c.back)+']')
    for i in b.indices:
        c.op('compare','e'+str(i),'answers','q'+str(i))
        c.op('compare','e'+str(i),'restored','b'+str(i))
    src=(prefix+'\n'.join(c.lines)+'\n').encode()
    write(name,src)
    v,out=native(binary,name,src)
    if d==731:
        for label in ['axis','extra']:
            actual=[b.inverse[sum(v[f'{label}{i}'][j]<<i for i in b.indices)] for j in range(36)]
            assert actual==A
    words=[b.inverse[sum(v[f'q{i}'][j]<<i for i in b.indices)] for j in range(15)]
    assert all(v[f'b{i}']==[0]*48 for i in b.indices)
    assert words[:6]==b.rows and words[6:10]==[b.expected(y) for y in b.tests]
    assert words[10:]==[12,12,60,b.correction(16,60)^expected,expected] and v['verdict']==[0]
    print(name,F,'aggregate',words[:6],'challenge',words[6:10],'reuse',words[10:])
    cost={s:src.count((s+'(').encode()) for s in ['turn','other','compare','covers','produce']}
    return dict(mask=d,proof=proof,factors=F,aggregate=words[:6],panel=words[6:10],profiles=words[10:],cost=cost,
                bytes=len(src),input=sha(src),output=sha(out))

if __name__=='__main__':
    binary=Path(sys.argv[1]).resolve()
    assert sha(binary.read_bytes())=='b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606'
    small=run(binary,6,3,True)
    eight=redundant(binary,F,'Eight.obl',3,0)
    pos=redundant(binary,[47,31,14,13,7,52,4,59],'Positive.obl',731,60)
    cases=[run(binary,r,d) for r,d in [(5,3),(6,3),(6,72)]]
    grid,other=[a['grid'] for a in cases[1:]]
    assert all(grid[x][y]==other[relabel(x)][relabel(y)] for x,y in product(range(64),repeat=2))
    code=(json.dumps(dict(small=small,cases=cases,eight=eight,positive=pos),separators=(',',':'))+'\n').encode()
    write('audit.json',code)
    print('PASS',sha(code))
