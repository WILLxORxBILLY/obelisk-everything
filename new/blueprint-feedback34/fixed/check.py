"""Forward reachability and all 24-column tests. OBL must name the pinned interpreter."""
from pathlib import Path
import hashlib, itertools, json, os, re, struct, subprocess as sp, tempfile
here=Path(__file__).resolve().parent
p=here.parents[1]/'blueprint-demand33/generated'
assert __debug__
b=Path(os.environ.get('DEMAND33',p/'derived.bin')).read_bytes()
assert hashlib.sha256(b).hexdigest()=='abdcfd707db656ed0541f6b6657d4fe07d382b0d7cb583be5511db1dbf6ff8d5'
Y=struct.unpack('<8192Q',b)
K=[x for x in range(1024) if any(y!=x<<48 for y in Y[8*x:8*x+8])]
f=json.loads((p/'sender.json').read_text())
def encode(x):
    b=[(x&i).bit_count()%2 for i in f]
    return sum(v<<i for i,v in enumerate(b[:8])) ^ ((b[8]&b[9])<<7)
keys=sorted(map(encode,K));assert len(set(keys))==len(keys)==231
def send(x,b):return (x^48,0) if b and not(x&1) and (x&48).bit_count()!=1 and (x&192).bit_count()!=1 else (x,b)
def chart(X):
    lines=['model Fixed {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',' compare = [22,41,73,134,97,146,148,104]','}']
    for j in range(9):
        row=[((x+(t<<8))>>j)&1 for x,t in X]
        lines.append(f'read x{j} = '+str(row))
    lines+=['read u = '+str([1]*len(X)),'read a = other(x0,u)','read b = other(other(x4,x5),u)',
        'read c = other(other(x6,x7),u)','read toggle = change(change(a,b),change(c,x8))',
        'read y4 = other(x4,toggle)','read y5 = other(x5,toggle)','read y8 = other(x8,toggle)']
    return lines
def verify(w):
    X=list(itertools.product(keys,range(2)));out=[send(*t) for t in X]
    assert len(set(out))==462
    rec='[x0,x1,x2,x3,y4,y5,x6,x7,y8]'
    body=chart(X)+[f'prove perp({rec})',f'prove covers({rec},x8)',f'prove derive({rec},x8)']
    Q=next([(x,1),(x^48,0)] for x in range(256) if send(x,1)==(x^48,0))
    assert Q[0][0] not in keys and Q[1][0] in keys
    tw=chart(Q)+[f'refute covers({rec},x8)','prove force(y8,0,x8,"free")']
    for name,ls,X in [('Live',body,X),('Padding',tw,Q)]:
        data=('\n'.join(ls)+'\n').encode();path=here/(name+'.obl')
        if '--emit' in __import__('sys').argv:path.write_bytes(data)
        assert path.read_bytes()==data
        def run(src,fail):
            file=w/path.name;file.write_bytes(src)
            z=sp.run([os.environ['OBL'],'run',file],capture_output=True)
            assert z.returncode==(2 if fail else 0),z.stderr
            obj=json.loads(z.stdout)['payload'];assert obj['input']['source_sha256']==hashlib.sha256(src).hexdigest()
            r=obj['result'];assert [j['index'] for j in r['judgments'] if not j['satisfied']]==fail
            r=r['values']
            for j,(x,t) in enumerate(X):
                y,b=send(x,t)
                assert (r['y4'][j],r['y5'][j],r['y8'][j])==(y>>4&1,y>>5&1,b)
            return r
        expected=run(data,[])
        for j,m in enumerate(re.finditer(rb'^(prove|refute)\b',data,re.M)):
            flipped=data[:m.start()]+(b'prove' if m[0]==b'refute' else b'refute')+data[m.end():]
            assert expected==run(flipped,[j])
        print(name,len(X),'cases',j+1,'inverted judgments')
def lift(X,n,r):
    h=[x for x in range(1,1<<r) if x.bit_count()>1][:n]
    H=h+[1<<i for i in range(r)]
    syndrome=[0]*(1<<n)
    for i,m in enumerate(h):
        for x in range(1<<i):syndrome[x+(1<<i)]=syndrome[x]^m
    out=set()
    for x in X:
        y=x+(syndrome[x]<<n)
        for j in range(n+r+1):
            z=y^((1<<j)>>1)
            assert z not in out
            out.add(z)
    assert len(out)==len(X)*(n+r+1)
    return out
with tempfile.TemporaryDirectory() as t:
    w=Path(t)
    verify(w)
    X=lift([x+256*r for x in keys for r in range(8)],11,4)
    Y2=lift(X,15,5)
    assert len(Y2)==620928
    # A direct, independent check of the 13 copied-coordinate extremizer.
    D=16503
    assert D.bit_count()==7
    m=[0]*(1<<20)
    for x in Y2:m[x&~D]+=1
    masks=[1<<i for i in range(20) if not (1<<i)&D]
    def P(j):return (11*13+13)*m[j]+24*sum(m[j^v] for v in masks)+2*sum(m[j^a^b] for a,b in itertools.combinations(masks,2))
    assert max(P(j) for j in range(1<<20) if not j&D)==49330
    print('Forward supports',len(X),len(Y2),'direct pressure',49330)
    sp.run(['g++','-std=c++17','-O3','-march=native',here/'pressure.cpp','-o',w/'pressure'],check=True)
    print(sp.check_output([w/'pressure'],input=' '.join(map(str,keys)),text=True).strip())
    print(sp.check_output(['lean',here/'Fixed.lean'],text=True).strip())
