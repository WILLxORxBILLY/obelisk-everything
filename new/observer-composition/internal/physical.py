"""Native graph emissions. Same recipient/actor schedule for every specimen and both orders."""
from controller import *
import os,tempfile,subprocess
def basis(n):
    return dict(zip(['p1','p3','p5','p8'],[1,3,5,8]))|{'d'+str(i):16<<i for i in range(3*n+2)}
def standard(n):
    return sum(1<<k for k,(i,j) in enumerate(pairs(n)) if i%2==0 and i+1==j)
def polar(n,h,x,y):
    return sum((h>>k&1)*((x>>i&y>>j&1)^(x>>j&y>>i&1)) for k,(i,j) in enumerate(pairs(n)))%2
def comp(n,h,q,x,y):
    # W=H + U + J + J*. Length J=n+1 for referee and role axes.
    t=((x&5)<<1)|((x&10)>>1)
    b=(t&y).bit_count()&1
    b^=polar(n,h,x>>4,y>>4)
    X=x>>(n+4);Y=y>>(n+4);m=(2<<n)-1
    b^=((X&1)*(q&(Y>>1)).bit_count()+(Y&1)*(q&(X>>1)).bit_count())%2
    return b^((X&m&(Y>>(n+1))).bit_count()+(Y&m&(X>>(n+1))).bit_count())%2
def initial(d):
    n=d['n'];A=[1,2,3,5,8]
    for k in d['names'][5:]:
        if k.startswith('mix'):a=(int(k[3:])<<4)|9
        elif k.startswith('hook'):a=(int(k[4:])<<4)|1
        elif k.startswith('role'):a=(int(k[4:])<<(n+4))|1
        elif k=='ref':a=(1<<(n+4))|9
        else:a=1
        A.append(a)
    return A
def prelude(n,h,q):
    names=basis(n)
    grid=[[comp(n,h,q,x,y) for y in names.values()] for x in names.values()]
    body=['model Net {',' port ['+','.join(names)+']',' compare = '+json.dumps(grid,separators=(',',':')),'}','p2 = turn(p3,p1)']
    for u in range(1,1<<n):
        s=u&-u
        body.append(f'pure{u} = other(pure{s},pure{u-s})' if s!=u else f'pure{u} = d{s.bit_length()-1}')
        body.append(f'hook{u} = other(pure{u},p1)')
        body.append(f'mix{u} = other(hook{u},p8)')
    body+=['nine = other(p1,p8)',f'ref = other(d{n},nine)']
    for j in range(n):
        body.extend([f'role{2<<j} = other(d{n+1+j},p1)',f'role{(2<<j)+1} = other(role{2<<j},d{n})'])
    return body
def expected(d,h,q,order):
    n=d['n'];P=initial(d)
    def write(ids,x):
        assert 0<=x<1<<len(ids)
        for j,i in enumerate(ids):P[i]=1+(x>>j&1)
    saved=next(s for v,c,k,s in records(n) if h==v)
    for ids,(u,v,k) in zip(d['evidence'],struct.iter_unpack('BBB',saved)):write(ids,u|(v<<n)|(k<<(2*n)))
    write(d['roles'],q);write(d['C'],code(n,h,q))
    if order is None:return P,[]
    for i,v in zip(d['ins']+d['out'],order+order[::-1]):write(i,v)
    def role(q,x):
        return ((q&x).bit_count()+sum((h>>k&x>>i&x>>j&1) for k,(i,j) in enumerate(pairs(n))))%2
    x=10;initial_q=q;snap=[]
    for j,a in enumerate(order+order[::-1]):
        b=polar(n,h,a,x)
        before=role(q,x)
        P[d['F'][2*j]]=1+b;P[d['F'][2*j+1]]=1+before
        if not role(q,a):q^=sum(polar(n,h,a,1<<l)<<l for l in range(n))
        x^=b*a
        assert role(q,x)==before
        snap.append([x,q,code(n,h,q),int(order[0]==1),b,before])
    write(d['x'],x)
    assert x==10 and initial_q==q and len(set(z[4] for z in snap))==1 and snap[0][4]==1
    return P,snap
def native(d,h,q,order,export=None):
    n=d['n'];P=initial(d);body=prelude(n,h,q);end=d['turns'] if order else d['stop']
    R=[k if a!=1 else 'p1' for k,a in zip(d['names'],P)]
    if order:
        for ids,x in zip(d['ins']+[d['x']],order+[10]):
            for i,j in enumerate(ids):R[j]='p2' if x>>i&1 else 'p1'
    def inspect(tag,ids):
        body.append(f'case {tag} = ['+','.join(R[i] for i in ids)+']')
        body.append(f'read see{tag} = compare(p1,{tag})')
    checks={p['end']:p['name'] for p in d['phases'][-6:-1]}
    for j,(a,t) in enumerate(d['ops'][:end],1):
        body.append(f'w{j} = turn({R[a]},{R[t]})')
        R[t]=f'w{j}'
        if j in checks:inspect(checks[j],d['x']+d['C']+[d['J']])
    ids=[i for i,x in enumerate(P) if i>=5 and x==1]
    inspect('final',ids)
    for p in list(basis(n))[1:]:body.append(f'read test{p} = compare({p},final)')
    src=('\n'.join(body)+'\n').encode()
    if export:Path(export).write_bytes(src);return
    with tempfile.TemporaryDirectory() as td:
        f=Path(td)/'Whole.obl';f.write_bytes(src)
        payload=json.loads(subprocess.check_output([os.environ['B'],'run',str(f)]))['payload']
    sha=hashlib.sha256(src).hexdigest()
    assert payload['input']['source_sha256']==sha
    v=payload['result']['values']
    expectedFinal,snap=expected(d,h,q,order)
    assert all(v['testp3']) and v['testp5']==v['seefinal']
    assert not any(any(v['test'+p]) for p in list(basis(n))[3:])
    goal=[expectedFinal[i]-1 for i in ids]
    assert v['seefinal']==goal,[(d['names'][i],a,b) for i,a,b in zip(ids,v['seefinal'],goal) if a!=b][:20]
    assert num(v['seeinstalled'][n:-1])==code(n,h,q)
    for name,(x,w,c,m,_,_) in zip(['middle','outer','undo0','undo1'],snap):
        obs=v['see'+name]
        assert [num(obs[:n]),num(obs[n:-1]),int(obs[-1])]==[x,c,m]
    print('native',n,d['short'],h,q,order,end,sha,snap,flush=True)
    return dict(n=n,short=d['short'],h=h,q=q,order=order,code=code(n,h,q),snap=snap,source=sha,
                issued=end,setup=1,other=sum(' = other(' in k for k in body),instrumentation=len(ids)*len(basis(n))+(5 if order else 1)*(n+width(n)+1))
if __name__=='__main__':
    if len(sys.argv)>1:
        _,n,o,file=sys.argv
        n=int(n);o=int(o);assert o in (1,4) and n in (4,6)
        native(machine(n),standard(n),0,[o,5-o],file)
    else:
        rows=[]
        for n in [4,6]:
            d=machine(n)
            for order in [[1,4],[4,1]]:rows.append(native(d,standard(n),0,order))
            rows.append(native(machine(n,True),(1<<len(pairs(n)))-1,1 if n==4 else 3,None))
        (here/'native.json').write_text(json.dumps(rows,indent=2)+'\n')
