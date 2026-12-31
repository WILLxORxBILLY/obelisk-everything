"""Fixed synthetic rack. The host generates the native program before disclosing its readings."""
import sys,subprocess,hashlib,tempfile,json
from pathlib import Path
from random import Random
sys.path.insert(0,str(Path(__file__).resolve().parent))
from certify import *
from inspect_rack import validate

B=[36,20,11,4,2,1]
def dual(x):return next(v for v in range(64) if coords(B,v)==x)
racks={0:axes(6),75:[7,11,13,14,16,32],656:[1,2,8,11,31,47,52,59],800:[1,2,4,7,31,47,55,56]}
def kernel(columns):
    piv={};basis=[]
    for j,v in enumerate(columns):
        m=1<<j
        while v:
            k=v.bit_length()
            if k not in piv:
                piv[k]=(v,m);break
            h,z=piv[k];v^=h;m^=z
        if not v:basis.append(m)
    return basis
def tags(W):
    # Commissioning fixture design. No compiler use of W or of the kernel basis.
    return kernel(W)
class Rack:
    def __init__(self,W,route=None):
        self.W=W;self.T=tags(W);self.m=len(W)
        self.route=list(range(self.m)) if route is None else route
        # Fresh lane workspaces share a contact plane representation. No signal crosses workspaces.
        ports={'e':(0,0,1),'f':(0,0,2)}
        for i,u in enumerate(axes(6)):
            ports['p'+str(i)]=(dual(u),0,0);ports['q'+str(i)]=(0,dual(u),0)
        for i,w in enumerate(W):
            ports['a'+str(i)]=(w,0,1)
            ports['b'+str(i)]=(0,w,2)
        def pair(a,b):
            x,y,k=a;u,v,l=b
            return dot(coords(B,x),u)^dot(coords(B,y),v)^dot(k,(l%2)*2+l//2)
        M=[[pair(a,b) for a in ports.values()] for b in ports.values()]
        self.head='model Channel { port ['+','.join(ports)+'] compare = '+str(M)+' }'
    def program(self,requests):
        lines=[self.head];ans=[]
        def op(f,x,y):
            n='s'+str(len(lines))
            body=f'compare([{x}],[{y}])' if f=='compare' else f'{f}({x},{y})'
            lines.append(n+' = '+body)
            return n
        def add(xs):return reduce(lambda x,y:op('other',x,y),xs)
        def word(t,u):return add([t+str(i) for i in bits(u)]) if u else op('other','e','e')
        for x,y,z in requests:
            launch=word('p',x);target=word('q',y);reader=word('q',z)
            live=[];vals=[];tag=[]
            for i,j in enumerate(self.route):
                a=op('turn','a'+str(i),launch)
                b=op('turn','b'+str(j),a) if j>=0 else a
                live.append(b)
                tag.append(op('compare','e',b))
                vals.append(op('other',op('turn',b,target),target))
            s=add(live)
            ans.extend(op('compare','q'+str(i),s) for i in range(6))
            for row in self.T:
                ans.append(add([tag[i] for i,j in enumerate(self.route) if j>=0 and row>>j&1]) if any(j>=0 and row>>j&1 for j in self.route) else op('compare','e','e'))
            ans.append(op('compare',reader,add(vals)))
        return '\n'.join(lines+['read observed = ['+','.join(ans)+']'])+'\n'

def execute(exe,source):
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)/'Run.obl';p.write_text(source)
        res=subprocess.run([exe,'run',str(p)],capture_output=True,text=True)
        assert res.returncode==0,(res.stdout[:400],res.stderr[:400])
        out=json.loads(res.stdout)['payload']
        assert out['input']['source_sha256']==hashlib.sha256(source.encode()).hexdigest()
        return out['result']['values']['observed']

def install(exe,dev,seed):
    # Commissioning at first endpoints only. A separate physical observation.
    # Per row, use first-actor incidence tags and input comparisons to form [W;T][W;T]^t.
    m=dev.m;lines=[dev.head];out=[]
    def op(cmd):
        n='r'+str(len(lines));lines.append(n+' = '+cmd);return n
    one=op('compare([e],[f])');zero=op('compare([e],[e])')
    runs=[[op(f'compare([a{i}],[p{k}])') for i in range(m)] for k in range(6)]
    runs+=[[one if (t>>j)&1 else zero for j in range(m)] for t in dev.T]
    for a,b in product(runs,repeat=2):
        items=[op(f'change({x},{y})') for x,y in zip(a,b)]
        out.append(reduce(lambda x,y:op(f'other({x},{y})'),items))
    source='\n'.join(lines+['read observed = ['+','.join(out)+']'])+'\n'
    gram=execute(exe,source)
    assert len(gram)==m*m
    assert all(gram[i*m+j]==int(i==j) for i in range(6) for j in range(m))
    assert not kernel([pack(gram[i*m:(i+1)*m]) for i in range(m)])
    dig=hashlib.sha256(source.encode()+bytes(gram))
    pinned=(dev.head,tuple(dev.T))
    def read(x,y,z):
        assert pinned==(dev.head,tuple(dev.T))
        text=dev.program([(x,y,z)])
        assert validate(text,[(x,y,z)],dev.T,dev.route)==dev.head
        b=execute(exe,text)
        dig.update(text.encode());dig.update(bytes(b))
        require(pack(b[:-1])==x,'receipt')
        return b[-1]
    decoder=Receiver(6,m-6,read,Random(seed))
    try:
        got=decoder.compile()
    except Reject as e:got=str(e)
    print('m',m,'Gram bits',m*m,'calls',len(decoder.trace),'result',got,'digest',dig.hexdigest())
    return got

def run(exe):
    result=[]
    for k,w in racks.items():
        out=install(exe,Rack(w),0)
        if k in (0,75):assert out==w
        else:assert out=='mixed'
        result.append(out)
    w=racks[656];T=tags(w)
    mask=T[0]
    route=[-1 if mask>>j&1 else j for j in range(len(w))]
    honest=Rack(w);bad=Rack(w,route)
    # One unit query. A dependent subset disappears.
    asks=[(63,i,j) for i in axes(6) for j in axes(6)]
    h=execute(exe,honest.program(asks))
    b=execute(exe,bad.program(asks))
    assert all(pack(b[k:k+6])==63 and pack(b[k+6:k+8])!=0 for k in range(0,len(b),9))
    assert all(pack(h[k:k+8])==63 for k in range(0,len(h),9))
    delta=sum(x!=y for x,y in zip(h[8::9],b[8::9]))
    assert delta
    print('omitted mask',mask,'data receipt',pack(b[:6]),'tag',pack(b[6:8]),'changed unit entries',delta)
    swap=list(range(8));swap[0],swap[1]=swap[1],swap[0]
    assert h==execute(exe,Rack(w,swap).program(asks))
    print('active swap passes both receipts and all unit entries; token proof fails')
    # A different representation of a valid frame with two redundant, cancelling entries.
    assert install(exe,Rack(racks[75]+[16,16]),0)==racks[75]
    f=Path('native-frame.json')
    if '--write' in sys.argv:f.write_text(json.dumps({'recovered':result[1]})+'\n')
    assert json.loads(f.read_text())['recovered']==result[1]

if __name__=='__main__':
    assert Rack(racks[656]).program([(17,2,32)])==Path('Channel.obl').read_text()
    print('Channel.obl source regenerated')
    if len(sys.argv)>1:run(sys.argv[1])
