"""Two runtime inputs encoded as native profiles, unchanged named bank. One common straight-line body."""
from panel import *
import hashlib,subprocess,os,tempfile
from native import replay
def arr(X):return '['+','.join(map(str,X))+']'
def xo(*xs):
    if len(xs)==1:return xs[0]
    m=len(xs)//2
    return 'other('+xo(*xs[:m])+','+xo(*xs[m:])+')'
def tr(x,y):return 'turn('+x+','+y+')'
def diff(x,y):return xo(tr(x,y),y)
def gate(d,r):
    # Extract the four outputs y_j e from captured arbitrary slot delta d.
    a='a'+str(4**r)
    v=diff(a,d)
    if r==3:return v
    b='a'+str(2*4**r)
    return xo(tr(xo(b,'a64'),v),tr(b,v))
def fixed(rebase):
    parts=[];bill={}
    def charge(k):
        a='\n'.join(parts)
        bill[k]=[a.count('turn('),a.count('other(')]
        parts.clear()
        text.append(a)
    text=[]
    def b(k,e):
        parts.append(k+' = '+e)
        return k
    e=b('a64',xo(*['t'+str(i) for i in range(1,8)]))
    f='p1';ef=b('ef',xo(e,f))
    for j in range(6):
        t='t'+str(1<<j)
        b('a'+str(1<<j),xo(t,tr(ef,diff(f,t))))
    b('nothing',xo(e,e))
    charge('setup')
    bits=[]
    for k in range(6):
        t='t'+str(1<<(k^1))
        bits.append(b(f'h{k}',xo(tr(t,'handle'),tr(xo(t,e),'handle'))))
    def half(prefix,x,y,z):
        yf=b(prefix+'y',tr(ef,y));zf=b(prefix+'z',tr(ef,z))
        q=b(prefix+'q',diff(x,yf));out={}
        for j,r in enumerate((b(prefix+'i',xo(x,q)),b(prefix+'j',xo(y,q)),q),1):
            out[j+4]=b(prefix+str(j+4),diff(r,zf))
            out[j]=b(prefix+str(j),xo(r,out[j+4]))
        out[4]=b(prefix+'4',xo(z,out[5],out[6],out[7]))
        return out
    lo=half('low',*bits[:3]);hi=half('high',*bits[3:])
    S={}
    for j in range(1,8):
        v=b('highF'+str(j),tr(ef,hi[j]))
        for i in range(1,8):
            k=8*j+i;S[k]=b('s'+str(k),diff(lo[i],v))
    for j in range(1,8):
        S[8*j]=b('s'+str(8*j),xo(hi[j],*(S[8*j+i] for i in range(1,8))))
        S[j]=b('s'+str(j),xo(lo[j],*(S[8*i+j] for i in range(1,8))))
    charge('address')
    af=b('actF',tr(ef,diff(e,'actor')))
    b('key',xo('actor',af,f))
    if rebase:
        r=[]
        for k in range(4):
            y=b('y'+str(k),gate('actor',k))
            j=b('j'+str(k),xo(y,diff(y,tr(ef,xo(*r))))) if k else y
            r.append(j)
        b('base',xo(*(xo(diff(xo(f,'a'+str(4**k)),j),tr(ef,j)) for k,j in enumerate(r))))
    charge('actor')
    for i in sites:
        z=S[i]
        b('g'+str(i),xo(diff('key',z),tr(ef,z),diff(af,z)))
    charge('mask')
    for i in sites:
        if rebase:
            b(f'offset{i}',xo(f't{i}','base'))
            b(f'entry{i}',xo(f't{i}',f'offset{i}'))
    charge('prepare')
    start='entry' if rebase else 't'
    for i in sites:b(f'live{i}',tr(f'g{i}',start+str(i)))
    charge('hit')
    rails=[[] for _ in range(10)]
    for i in sites:
        d=b(f'd{i}',xo(start+str(i),f'live{i}'))
        for k in range(4):
            z=b(f'w{i}x{k}',gate(d,k))
            for j in range(10):
                if code(i,1<<k)>>j&1:rails[j].append(z)
    for j,l in enumerate(rails):b(f'out{j}',xo(*l))
    charge('capture')
    for i in sites:
        v=tr(f'g{i}',f'live{i}')
        b(f'end{i}',xo(v,f'offset{i}') if rebase else v)
    charge('restore')
    return text,bill
def source(i,a,rebase,export=False):
    text,bill=body[rebase]
    expr=xo(*['p1' if b==128 else 'a'+str(b) for b in axes(a)])
    launch='handle = '+(f't{i}' if i else 'nothing')+'\nactor = '+expr
    z=receipt(i,a) if i and (rebase or B(tags[i],a)) else 0
    rows=['case taps = '+arr(f'out{r}' for r in range(10)),
          'read expect = '+arr((z>>k)&1 for k in range(10)),
          'read zero = '+arr([0]*10),
          'prove force(zero,0,other(compare(p1,taps),expect),0)',
          'case old = '+arr('t'+str(j) for j in sites),
          'case restored = '+arr('end'+str(j) for j in sites),
          'read black = '+arr([0]*63)]
    for k in range(8):
        p='a'+str(1<<k) if k<7 else 'p1'
        rows.append(f'prove force(black,0,other(compare({p},old),compare({p},restored)),0)')
    return ('\n'.join([Path('Header.txt').read_text().rstrip(),text[0],launch,*text[1:],*rows])+'\n').encode()
if __name__=='__main__':
    tags=installation()
    body={t:fixed(t) for t in [False,True]}
    cases=[('Direct',26,pulse(26),False),('Prepared',26,192,True)]
    if '--write' in sys.argv:
        for name,i,a,r in cases:Path(name+'.obl').write_bytes(source(i,a,r))
    for name,i,a,r in cases:
        path=Path(name+'.obl')
        assert path.read_bytes()==source(i,a,r)
        replay(path)
    costs={k:dict(turns_sums=body[r][1],body_sha256=hashlib.sha256('\n'.join(body[r][0]).encode()).hexdigest())
           for k,r in [('direct',False),('prepared',True)]}
    save('cost',costs)
    if '--short' in sys.argv:sys.exit()
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)/'Case.obl'
        extra=[(i,pulse(i) if i else 3,False) for i in range(64)]
        extra+=[(k%63+1,a,True) for k,a in enumerate(actors)]+[(0,3,True)]
        extra+=[(i,next(a for a in actors if not B(a,tags[i])),False) for i in sites]
        for i,a,r in extra:
            p.write_bytes(source(i,a,r))
            cmd=subprocess.run([os.environ['B'],'run',str(p)],capture_output=True)
            assert cmd.returncode==0,(i,a,r,cmd.stderr[:240],cmd.stdout[-240:])
            tests=json.loads(cmd.stdout)['payload']['result']['judgments']
            assert len(tests)==9 and all(t['satisfied'] for t in tests)
        print(len(extra),'input replays with 9 checks each, including all sites, silences and positive actors')
