"""Native self-contained recipient. Emit identical turn lists regardless of input."""
from pathlib import Path
from machine import *
import sys,subprocess,tempfile,os
HERE=Path(__file__).resolve().parent
def fixture(n):
    folder=HERE.parents[1]/'internal'
    if n==4:
        h,q,t=json.loads((folder/'game/traces.json').read_text())[0]
        log=[e[1:] for e in t]
    else:
        d=json.loads((folder/'mixed/examples.json').read_text())[0]
        h=d['h'];q=d['q'];log=d['run']
    R=[(u,v) for u,v,b in log if v and b]
    assert len(R)==manifest(n) and q==0 and h==(12 if n==4 else 656)
    return h,R
def tape(n,R):return num(sum((bits(u,n)+bits(v,n)+[1,1] for u,v in R),[]))
def call(g,A,P,a,x,b,status=0,o=0):
    n=g.n
    assert 0<=A<1<<g.w and 0<=P<1<<g.w and 0<=x<1<<n and 0<=a<1<<n and 0<=b<2 and 0<=status<2 and 0<=o<2
    return A+(P<<g.w)+(a<<(2*g.w))+(x<<(2*g.w+n))+(b<<g.private)+(status<<g.status)+(o<<g.out)
def fixture_call(g,kind):
    n=g.n;h,R=fixture(n)
    A=tape(n,R);P=A;u=2;v=1<<(n-2);b=1;t=0;o=0
    ok=1;hit=1
    if kind=='omit':
        P&=(1<<((1 if n==4 else 5)*(2*n+2)))-1;ok=hit=0
    elif kind in ['swap','collude']:
        def change(x):return x^(3 if ((x&1)^(x>>1&1)) else 0)
        P=tape(n,[(change(u),change(v)) for u,v in R]);hit=0
        if kind=='collude':
            A=P
            h=sum((dot(bits(h,len(edges(n))),wedge(bits(change(1<<i),n),bits(change(1<<j),n))))<<k for k,(i,j) in enumerate(edges(n)))
        else:ok=0
    elif kind=='forge':
        P^=1<<((2*n+2)*(manifest(n)-1));ok=hit=0
    elif kind=='repeat':
        P=A=tape(n,R[:-1]+R[:1]);ok=hit=0
    elif kind=='failSite':
        # Same valid law, only the echo leg will be removed for a fault experiment.
        pass
    elif kind=='cold':b=0
    elif kind=='prior':t=o=1
    elif kind=='miss':v=2;hit=0
    elif kind!='hit':raise ValueError(kind)
    x=call(g,A,P,u,v,b,t,o);y=call(g,A,P,u,v,b,t^ok,o^(hit&b))
    return x,y,h,ok,hit
def run_slots(g,x,inverse=False,fault=False):
    R=[1+v for v in bits(x,g.size)];cnt=0;site=None;check=None
    for i,(a,t) in enumerate(g.ops[::-1] if inverse else g.ops,1):
        if fault and i==g.checked+4:continue
        z=-a if a<0 else R[a]
        bit=((((z&5)<<1)|((z&10)>>1))&R[t]).bit_count()&1
        R[t]^=bit*z;cnt+=bit
        if not inverse and i==g.checked:check=[num([R[k.i]-1 for k in g.law]),R[g.valid.i]-1,R[g.s.i]-1]
        if not inverse and i==g.contact:site=R[g.site]
    return R,cnt,site,check
def inp(i):return 'p2' if i else 'p1'
HEADER="""model Receipt {
 port [p1,p3,p5,p8]
 compare = [[0,1,0,0],[1,0,1,0],[0,1,0,1],[0,0,1,0]]
}
p2 = turn(p3,p1)
"""
def emit(g,kind,pop=False,full=False,anchor=None):
    x,y,h,ok,hit=fixture_call(g,kind)
    if pop:x,y=y,x
    names=list(map(inp,bits(x,g.size)))
    out=[HEADER];ops=g.ops[::-1] if pop else g.ops
    if anchor is not None:
        pre,tapeNames,y=anchor
        assert len(tapeNames)==g.w and not pop
        out=[pre];names[:g.w]=tapeNames
    def inspect(tag,L):
        out.append('case '+tag+' = ['+','.join(L)+']\n')
        for a in '1358':out.append(f'read r{tag}{a} = compare(p{a},{tag})\n')
    for i,(a,t) in enumerate(ops,1):
        if kind=='failSite' and i==g.checked+4:continue
        left='p'+str(-a) if a<0 else names[a]
        out.append(f'z{i} = turn({left},{names[t]})\n');names[t]=f'z{i}'
        if not pop and i==g.checked:inspect('open',[names[k.i] for k in g.law+[g.valid,g.s]])
        if not pop and i==g.contact:inspect('site',[names[g.site]])
    inspect('end',names)
    out.append('case pair = ['+names[g.status]+','+names[g.out]+']\n')
    out.append('read proof = compare(p1,pair)\n')
    out.append('read zero = other(proof,proof)\n')
    out.append(f'read goal = [{y>>g.status&1},{y>>g.out&1}]\n')
    out.append('prove force(zero,0,other(proof,goal),0)\n')
    if full:
        # An observer explicitly checks restoration of every slot.
        out.append('case exact = ['+','.join(map(inp,bits(y,g.size)))+']\n')
        out.append('read empty = other(rend1,rend1)\n')
        for a in '1358':out.append(f'prove force(empty,0,other(rend{a},compare(p{a},exact)),0)\n')
    return ''.join(out).encode()
def native(g,kind,rev=False):
    P=emit(g,kind,rev)
    with tempfile.TemporaryDirectory() as td:
        f=Path(td)/'Use.obl';f.write_bytes(P)
        proc=subprocess.run([os.environ['B'],'run',str(f)],stdout=subprocess.PIPE,stderr=subprocess.PIPE)
        if proc.returncode:raise ValueError(proc.returncode,proc.stderr[:512],proc.stdout[:512])
        ob=json.loads(proc.stdout)['payload']
        assert ob['input']['source_sha256']==hashlib.sha256(P).hexdigest()
        res=ob['result'];v=res['values']
        assert len(res['judgments'])==1 and res['judgments'][0]['satisfied']
        x,y,h,ok,hit=fixture_call(g,kind)
        if rev:x,y=y,x
        r,c,site,k=run_slots(g,x,rev)
        assert r==[1+i for i in bits(y,g.size)]
        assert v['rend1']==bits(y,g.size) and all(v['rend3']) and v['rend5']==v['rend1'] and not any(v['rend8'])
        probes=g.size
        if not rev:
            assert k[1:]==[ok,hit] and (not ok or k[0]==h)
            assert v['ropen1']==bits(k[0],len(edges(g.n)))+[ok,hit]
            assert all(v['ropen3']) and v['ropen5']==v['ropen1'] and not any(v['ropen8'])
            assert [int(v['rsite'+a][0]) for a in '1358']==[1,1-hit,1,0]
            assert site==2+hit
            probes+=len(edges(g.n))+3
        print('native recipient',g.n,kind,'inverse' if rev else 'forward',c,site,k,flush=True)
        return dict(kind=kind,reverse=rev,sha256=hashlib.sha256(P).hexdigest(),hit=hit,valid=ok,
           effective=c,silent=len(g.ops)-c,inputStatus=x>>g.status&1,inputResponse=x>>g.out&1,
           private=x>>g.private&1,outputStatus=y>>g.status&1,outputResponse=y>>g.out&1,
           siteAtContact=site,readbacks=4*probes+2)
if __name__=='__main__':
    if len(sys.argv)>1:
        n=int(sys.argv[1]);g=Graph(n)
        if len(sys.argv)>3:Path(sys.argv[3]).write_bytes(emit(g,sys.argv[2],'pop' in sys.argv,'full' in sys.argv))
        else:native(g,sys.argv[2])
    else:
        d={}
        for n in [4,6]:
            g=Graph(n);r=[]
            for k in ['hit','cold','omit','swap','collude']+(['forge','repeat','prior','miss'] if n==4 else []):
                r.append(native(g,k))
            r.append(native(g,'hit',True))
            d[n]=r
        with tempfile.TemporaryDirectory() as td:
            g=Graph(4);f=Path(td)/'Control.obl'
            f.write_bytes(emit(g,'hit',False,True))
            audit=HERE.parents[1]/'boundary/native.py'
            subprocess.run([sys.executable,'-B',str(audit),f.name],cwd=td,check=True)
            fault=emit(g,'failSite',False,True);f.write_bytes(fault)
            z=subprocess.run([os.environ['B'],'run',str(f)],capture_output=True)
            assert z.returncode==2
            b=json.loads(z.stdout)['payload']['result']['judgments']
            assert b[0]['satisfied'] and any(not t['satisfied'] for t in b[1:])
            d['missingEcho']=dict(sha256=hashlib.sha256(fault).hexdigest(),checks=[t['satisfied'] for t in b])
            print('Fault held both status and private reply correct but corrupted cleanup',d['missingEcho'],flush=True)
        Path('native.json').write_text(json.dumps(d,indent=2)+'\n')
