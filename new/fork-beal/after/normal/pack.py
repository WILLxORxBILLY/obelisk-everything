"""Compile a vector term at fixed inputs to one installed product and public linear decoding.
Parameters are passed only to the test installation and to the independent arithmetic oracle."""
from pathlib import Path
import tempfile, subprocess, json, sys
from random import Random
from itertools import combinations
root=Path(__file__).resolve().parent
sys.path[:0]=[str(root),str(root/'native')]
from normal import (samples,code,vector,fibre,output,frame,active,units,span,signature,
                    total,meet,dot,Rows,save,oracle)
from run import Body,digest,compact

def flip(x):
    return total((1<<(i^1)) for i in range(x.bit_length()) if x>>i&1)

def gram(F):
    assert frame(F) and len(F)%2==0
    n=len(F)
    words=units(n)+F
    names=[f'{s}{i}' for s in ['e','v'] for i in range(n)]
    table=[[dot(flip(x),y) for y in words] for x in words]
    return ('model Test {\n port ['+','.join(names)+']\n compare = '+compact(table)+'\n}\n')

def pack(C,term,data=None):
    r=C['r']
    n=r+r%2
    coeff=code(C,term,data)[-1]
    base=vector(C,coeff,0)
    R=Rows()
    rows=[]
    for c in C['parts']:
        if R.add(c['row']):
            rows.append(c)
    U=[]
    for i,c in enumerate(rows):
        p=fibre(C['d'],[(q['row'],int(i==j)) for j,q in enumerate(rows)]).solve()
        value=vector(C,coeff,p)^base
        if not value:continue
        a,b=c['sides']
        x,y,z=next(t for t in combinations(a,3) if oracle(b)(*t))
        U.append(dict(row=c['row'],x=x,y=y,z=z,value=value))
    x=total(c['x'] for c in U)
    y=total(c['y'] for c in U)
    assert dot(x,y)==0
    if U:
        # W equals the packed product after adding the public correction.
        for u in U:
            assert all(dot(u['z'],meet(active(C,p),x,y))==dot(u['row'],p) for p in [0]+units(C['d']))
    return dict(n=n,base=base,x=x,y=y,parts=U)

def emit(P,mode='exact'):
    n=P['n']
    c=Body(n//4)
    c.axes=range(n)
    cache={}
    def const(t):
        if t not in cache:
            refs=[f'e{i}' for i in range(n) if t>>i&1]
            cache[t]=c.add(*(refs or ['e0','e0']))
        return cache[t]
    outputs=[const(P['base'])]
    steps=[]
    if P['parts']:
        x,y=P['x'],P['y']
        a,z=const(flip(x)),const(flip(y))
        words=[const(x if dot(flip(x),y) else 0)]
        for i in range(n):
            b=f'v{i}'
            def tap(t):return c.turn(b,c.turn(a,c.turn(b,t)))
            v=tap(z)
            if mode!='omit' or i:words.append(c.add(v,z))
            c.undo.append(c.add(tap(v),z))
        W=c.add(*words)
        for u in P['parts']:
            b=flip(u['z'])
            target=u['value']
            path=[b]
            t=c.delta(const(b),W)
            if mode=='erase':t=const(0)
            if b!=target:
                if not dot(flip(target),b):
                    middle=fibre(n,[(flip(b),1),(flip(target),1)]).solve()
                    t=c.delta(const(middle),t)
                    path.append(middle)
                t=c.delta(const(target),t)
                path.append(target)
            outputs.append(t)
            steps.append(path)
    result=c.add(*outputs)
    for j in range(P['n']):c.lines.append(f'out{j} = compare(e{j^1},{result})')
    if c.undo:
        c.lines.append('case checkundo = ['+','.join(c.undo)+']')
        for j in range(n):c.lines.append(f'undo{j} = compare(e{j^1},checkundo)')
    body='\n'.join(c.lines)+'\n'
    assert body.count('turn(')==(6*n if steps else 0)+sum(map(len,steps))
    return body,steps

def fixture():
    # 6 + 4 + 4 + 1, mixed by a fixed isometry. One padding axis for nonsingular B.
    def rotate(x):
        for k in (0x4117,0x221b,0x190b,0x5a5a):
            assert not dot(k,k)
            if dot(x,k):x^=k
        return x
    def make(p):
        F=[]
        for start,length,row in [(0,6,3),(6,4,5),(10,4,6),(14,1,0)]:
            for x in units(length):
                F.append(rotate((x^((2**length-1) if dot(row,p) else 0))<<start))
        assert frame(F)
        return F
    w=signature(make(0),3)
    U=[signature(make(i),3)^w for i in [1,2,4]]
    C=samples(15,w,U)
    for p in range(8):assert sorted(active(C,p))==sorted(make(p))
    assert sorted(len(c['sides'][0]) for c in C['parts'])==[1,4,4,6]
    # A disclosed scalar-free DAG with several products. Each block supplies independent legs.
    x,y,z=[total(rotate(1<<(i+j)) for i in (0,6,10)) for j in range(3)]
    dag=[('const',x),('const',y),('const',z),('meet',0,1),('meet',3,2),('xor',4,0),
         ('meet',5,3),('xor',6,2),('meet',7,4),('xor',8,3),('xor',9,1)]
    return C,w,U,dag

def check(binary):
    C,w,U,T=fixture()
    P=pack(C,T)
    print('rows',[(c['row'],len(c['sides'][0])) for c in C['parts']],'rank',C['rank'])
    assert len(P['parts'])==2
    n=P['n']
    data=[]
    for mode in ['exact','omit','erase','constant']:
        body,paths=emit(pack(C,T[:1]) if mode=='constant' else P,mode)
        results=[]
        with tempfile.TemporaryDirectory() as td:
            for p in range(8):
                F=active(C,p)+[1<<15]
                Random(p+919).shuffle(F)
                src=(gram(F)+body).encode()
                if p==1 and mode=='exact':
                    if '--write' in sys.argv:Path('Packed.obl').write_bytes(src)
                    assert Path('Packed.obl').read_bytes()==src
                Path(td,'Test.obl').write_bytes(src)
                raw=subprocess.check_output([binary,'run','Test.obl'],cwd=td)
                payload=json.loads(raw)['payload']
                assert payload['input']['source_sha256']==digest(src)
                v=payload['result']['values']
                if mode!='constant':assert all(v[f'undo{i}']==[0]*n for i in range(n))
                got=sum(v[f'out{i}']<<i for i in range(n))
                ref=[]
                for op,a,*b in T:
                    if op=='const':val=a
                    elif op=='meet':val=meet(F,ref[a],ref[b[0]])
                    else:val=ref[a]^ref[b[0]]
                    ref.append(val)
                expected=ref[0] if mode=='constant' else ref[-1]
                results.append(dict(p=p,F=F,got=got,want=expected,trace=digest(raw),source=digest(src)))
        bad=sum(z['got']!=z['want'] for z in results)
        print(mode,'bytes',len(body),'turns',body.count('turn('),'XOR',body.count('other('),
              'wrong',bad,'of 8')
        assert bool(bad)==(mode in ['omit','erase'])
        data.append(dict(mode=mode,body=digest(body.encode()),turns=body.count('turn('),paths=paths,results=results))
    save('pack.json',dict(compiler=P,term=T,origin=str(w),columns=list(map(str,U)),runs=data))
    print('PASS fixed body on 8 parameters, independent frame permutations, one installed product')

if __name__=='__main__':check(sys.argv[1])
