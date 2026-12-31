"""Static producer and reversible linker. All gates have fixed addresses."""
from pathlib import Path
import importlib.util, struct, re, json, hashlib, sys
import consumer
ROOT=Path(__file__).resolve().parent
def old(name):
    p=ROOT.parent/'blueprint-literal'/name
    spec=importlib.util.spec_from_file_location('prior',p)
    m=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m
cir=old('machine.py')
literal=old('peers/literal.py')
def sha(b):return hashlib.sha256(b).hexdigest()
def xy(x):return (x&85)*2+(x&170)//2
def hit(x,y):
    return (((xy(x)&63)&y).bit_count()^(x>>6&y>>7)^(x>>7&y>>6))&1
def turn(x,y):return y^(hit(x,y)*x)
def axis(i):return xy(i)&-xy(i)
def bits(x,n):return [x>>i&1 for i in range(n)]
def frame(j):return 128+64*j
def header(private):
    assert 0<=private<1<<63 and (private&127).bit_count()%2
    values=[128]+[i+64*(private>>(i-1)&1) for i in range(1,64)]
    names=['p1']+['t'+str(i) for i in range(1,64)]
    mm=[[hit(i,j) for i in values] for j in values]
    return 'model Link {\n port ['+','.join(names)+']\n compare = '+json.dumps(mm,separators=(',',':'))+'\n}\n'
def fixture(p,a,b,c,private):
    x=literal.unpack(p)[2] if p<literal.limit else 0
    u=turn(a,x);j=turn(b,u)
    bit=lambda v:private>>(v-1)&1 if v else 0
    r=bit(j); nxt=j^axis(j) if j else 0
    follow=nxt if r else j
    return dict(x=x,u=u,j=j,reply=r,receipt=j+64*r+128*c*int(j>0),
                successor=nxt,follow=follow,reply2=bit(follow))
E,EF,F1,Y1=64,65,66,67
AX,AR,SOURCE=68,74,86
HANDLE,R,OUTPUT,NEXT,FOLLOW,SECOND=range(87,93)
OPEN=93
WIDTH,WORDS=cir.program('Dense','Open')
CAP=OPEN+WIDTH
class Plan:
    def __init__(self):
        self.top=CAP;self.high=CAP
        self.cmd=[];self.groups=[];self.checkpoints={}
        self.static={};self.cursor=0
    def op(self,t,a,method=0):
        assert t!=a and 0<=min(a,t) and max(a,t)<self.top
        self.cmd.append((t,a,method))
    def add(self,*xs):
        t=self.top;self.top+=1;self.high=max(self.high,self.top)
        for x in xs:self.op(t,x)
        return t
    def tr(self,a,b):
        t=self.add(b);self.op(t,a,1);return t
    def flip(self,cmd):self.cmd.extend(reversed(cmd))
    def __len__(self):return len(self.cmd)
    def group(self,name):
        s=self.cmd[self.cursor:]
        self.groups.append([name,len(self),sum(x[2] for x in s),sum(not x[2] for x in s)])
        self.cursor=len(self)
    def cut(self,name,slots):
        self.checkpoints[len(self)]=(name,list(slots))
    def read(self,p):return self.tr(EF,self.add(self.tr(0,p),p))
    def sense(self,p,q):return self.add(self.tr(p,q),self.tr(self.add(p,E),q))
    def mask(self,s,w):return self.add(self.tr(self.add(w,0),s),s,self.tr(EF,s))
    def product(self,s,t):
        u=self.tr(EF,t)
        return self.add(self.tr(s,u),u)
    def setup(self):
        for i in range(1,8):self.op(E,i)
        self.op(EF,E);self.op(EF,0)
        for k in range(6):
            i=1<<k
            m=len(self)
            s=self.read(i)
            self.op(AX+k,i);self.op(AX+k,s)
            self.flip(self.cmd[m:-2]);self.top=CAP
        self.op(F1,0);self.op(F1,AX)
        self.op(Y1,AX+1)
        self.group('calibrate')
    def inject(self,pins):
        return self.add(*(self.mask(self.add(p,0),AX+i) for i,p in enumerate(pins)))
    def fan(self,x):
        prefix=[E]
        for k in range(6):
            d=self.sense(AX+(k^1),x)
            ones=[self.product(u,d) for u in prefix[1:]]
            ones=[self.add(d,*ones)]+ones
            prefix=[self.add(u,v) for u,v in zip(prefix,ones)]+ones
        return prefix
    def produce(self):
        m=len(self)
        x=self.inject(range(OPEN+74,OPEN+80))
        a=self.inject(range(AR,AR+6));b=self.inject(range(AR+6,AR+12))
        u=self.tr(a,x);routed=self.tr(b,u)
        self.cut('route',[x,u,routed])
        s=self.fan(routed);owner=self.add(SOURCE,0)
        self.group('route')
        replies=[];acq=[[],[]];active=[]
        for i in range(1,64):
            second=self.product(s[i],owner)
            for lane,permit in enumerate((self.add(s[i],second),second)):
                g=self.mask(permit,AX+(axis(i).bit_length()-1))
                self.op(i,g,1)
                observed=self.add(i)
                active.append(observed)
                self.op(i,g,1)
                ack=self.sense(observed,i)
                acq[lane].append(ack)
                answer=self.add(self.tr(i,g),g)
                replies.append(self.mask(ack,answer))
        self.group('contact')
        tag=self.add(*replies)
        pb=self.read(tag)
        lane=self.add(*acq[1])
        self.cut('contact',active+acq[0]+acq[1]+[tag,pb,lane])
        pure=self.add(tag,pb)
        receipt=self.add(tag,self.tr(EF,lane))
        self.group('sample')
        fwd=self.cmd[m:]
        self.op(R,receipt);self.op(HANDLE,pure)
        self.group('write')
        self.flip(fwd);self.top=CAP
        self.group('unmake')
    def compile_client(self,handle,alias):
        """Lower a fixed assignment subset, preserving actual literal line operands."""
        env={'handle':handle,'p1':0,**{f't{i}':i for i in range(1,64)}}
        extra=[]
        def expr(s):
            if s in env:return env[s]
            fn,tail=s.split('(',1)
            assert tail.endswith(')') and fn in ('turn','other')
            depth=0
            for k,c in enumerate(tail):
                if c==',' and depth==0:break
                depth+=(c=='(')-(c==')')
            x,y=expr(tail[:k]),expr(tail[k+1:-1])
            return self.tr(x,y) if fn=='turn' else self.add(x,y)
        for line in consumer.body().splitlines():
            name,text=line.split(' = ')
            if ' ' in name:
                extra.append(line);continue
            found=re.fullmatch('cb(Active|Site)([0-9]+)',name)
            if found:
                i=int(found[2])
                before=f't{i}' if found[1]=='Active' else f'cbActive{i}'
                assert text==f'turn(cbPulse{i},{before})' and env[before]==i
                self.op(i,env[f'cbPulse{i}'],1)
                env[name]=i
            else:
                assert 'cbActive' not in text
                env[name]=expr(text)
        assert all(env[f'cbSite{i}']==i for i in range(1,64))
        self.static[len(self)]=(alias,extra,env)
        return [env[k] for k in ('cbReply','cbNext','cbTag')]
    def client(self,alias,port,outs):
        start=len(self)
        ys=self.compile_client(port,alias)
        self.cut(alias,ys);fwd=self.cmd[start:]
        for t,v in zip(outs,ys):self.op(t,v)
        self.flip(fwd);self.top=CAP
        self.group(alias)
    def build(self):
        self.setup();base=len(self)
        static={3:E,5:F1,8:Y1}
        for t,a in cir.flat(WORDS):self.op(OPEN+t,OPEN+a if a>=0 else static[-a],1)
        open_code=self.cmd[base:];self.group('open')
        self.produce()
        self.flip(open_code)
        self.group('close')
        self.cut('handoff',list(range(64))+[HANDLE,R]+list(range(OPEN,OPEN+WIDTH))+['work'])
        self.client('cb',HANDLE,[OUTPUT,NEXT])
        m=len(self)
        u=self.mask(OUTPUT,self.add(HANDLE,NEXT));fwd=self.cmd[m:]
        self.op(FOLLOW,HANDLE);self.op(FOLLOW,u)
        self.flip(fwd);self.top=CAP;self.group('feedback')
        self.client('cc',FOLLOW,[SECOND])
        self.cut('out',[HANDLE,R,OUTPUT,NEXT,FOLLOW,SECOND]+list(range(1,64))+['work'])
        self.flip(self.cmd[base:])
        self.group('undo')
        self.cut('restored',list(range(CAP))+['work'])
        return self
def export(plan):
    return {'width':plan.high,'base':CAP,'open':WIDTH,'groups':plan.groups,
            'cuts':{name:[pos,[a for a in taps if a!='work']] for pos,(name,taps) in plan.checkpoints.items()},
            'wordBytes':5,'gates':len(plan),'directed':len({(t,a) for t,a,k in plan.cmd}),
            'couplings':len({(min(t,a),max(t,a)) for t,a,k in plan.cmd}),
            'turns':sum(k for _,_,k in plan.cmd),'adds':sum(1-k for _,_,k in plan.cmd)}
def schedule(p):
    return b''.join(struct.pack('<HHB',*op) for op in p.cmd)
if __name__=='__main__':
    dst=Path(sys.argv[1]);p=Plan().build()
    raw=schedule(p)
    (dst/'link.bin').write_bytes(raw)
    (dst/'ledger.json').write_text(json.dumps(dict(**export(p),sha256=sha(raw)),indent=2)+'\n')
