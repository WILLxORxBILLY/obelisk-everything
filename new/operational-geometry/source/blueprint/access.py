"""One addressing schedule on a 64-name installation, no data dependent calls."""
from machine import *
from geometry import Tree,I,STD,ALT,interleave,F,bit,END
import subprocess as sp,tempfile,lzma

def digits(v,n):
    assert 0<=v<1<<n
    return [bit(v,i) for i in range(n)]

class Native:
    def __init__(self,t):
        self.t=t
        tags=[f't{i}' for i in range(1,64)]
        def value(i,j):
            if not i or not j:return 1^t.Q(i+j) if i+j else 0
            return t.B(i,j)
        matrix=[[value(i,j) for j in range(64)] for i in range(64)]
        self.header='model Coupled {\n port [p1,'+','.join(tags)+']\n compare = '+json.dumps(matrix,separators=(',',':'))+'\n}\n'
        self.lines=[];self.instrument=[];self.checks={};self.turns=0;self.other=0;self.groups=[]
        # p1=f, p3=e, p2=e+f. The sum over a punctured 3-plane
        # is e for every quadratic refinement.
        self.put('p3',self.sum(tags[:7]))
        self.put('p2',self.xor('p1','p3'))
        self.zero=self.put('absent',self.xor('p1','p1'))
        self.law={}
        for k,(i,j) in enumerate(I):
            a,b=f't{1<<i}',f't{1<<j}'
            self.law[i,j]=self.put('edge'+str(k),self.test(a,b))
        self.axes=[];self.chart=[]
        for i in range(6):
            a=f't{1<<i}'
            rho=self.put(f'role{i}',self.turn('p2',self.xor(self.turn('p1',a),a)))
            self.axes.append(self.put('axis'+str(i),self.xor(a,rho)))
            self.chart.append(self.put('charge'+str(i),self.turn(rho,'p2')))
        self.params=[self.put('bond'+str(k),self.turn(mask,'p1')) for k,mask in enumerate(self.law.values())]+self.chart
        self.put('p5',self.xor('p1','axis0'))
        self.put('p8',self.dual(1))
        self.group('acquire')
    def put(self,key,text):
        self.lines.append(key+' = '+text+'\n')
        return key
    def turn(self,a,b):
        self.turns+=1
        return f'turn({a},{b})'
    def xor(self,a,b):
        self.other+=1
        return f'other({a},{b})'
    def sum(self,v):
        if not v:return 'absent'
        if len(v)==1:return v[0]
        m=len(v)//2
        return self.xor(self.sum(v[:m]),self.sum(v[m:]))
    def test(self,a,b):
        # a,b in e-perp. Pure e or zero.
        return self.xor(self.turn(a,b),self.turn(self.xor(a,'p3'),b))
    def mask(self,control,w):
        return self.sum([self.turn(self.xor(w,'p1'),control),control,self.turn('p2',control)])
    def dual(self,x):
        y='absent'
        for j in range(6):
            entries=[self.law[min(i,j),max(i,j)] for i in F(x) if i!=j]
            if not entries:continue
            c=self.auto(self.sum(entries))
            # Replace y on every hit, including the last.
            y=self.auto(self.xor(y,self.mask(c,self.xor(y,self.axes[j]))))
        return y
    def auto(self,expr):return self.put('z'+str(len(self.lines)),expr)
    def group(self,name):
        self.groups.append([name,self.turns-sum(r[1] for r in self.groups),self.other-sum(r[2] for r in self.groups)])
    def issue(self,reg,w):
        for op in w:
            t=slot(op[0]);v=reg[t]
            for k in word(op):
                u=reg[op[1]] if k=='x' else reg[op[2]] if k=='y' else 'p'+k
                v=self.turn(u,v)
            reg[t]=self.auto(v)
    def expect(self,key,exprs,want):
        # Full coordinate check on the eight-dimensional carrier.
        assert len(exprs)==len(want)
        name='cut'+key
        self.instrument.append('case '+name+' = ['+','.join(exprs)+']\n')
        for i,a in enumerate(['p1','p3',*self.axes]):
            k=key+'r'+str(i)
            self.instrument.append(f'read {k} = compare({a},{name})\n')
            self.checks[k]=[bit(x,6) if i==0 else bit(x,7) if i==1 else self.t.B(1<<(i-2),x&63) for x in want]
    def rails(self,key,reg,want):
        self.expect(key,reg,[128+64*b for b in want])
    def payload(self):
        return (self.header+''.join(self.lines+self.instrument)).encode()
    def prepare(self,end,vs):
        reg=['p1']*end
        for start,val,n in vs:reg[start:start+n]=['p'+str(1+b) for b in digits(val,n)]
        return reg
    def tag(self,i):
        return i + 64*(1^self.t.Q(i)) if i else 0
    def contact(self,address,expected):
        """Both directions of an incident encounter. No indexed Port operation."""
        w=fan()
        bank=address+['p1']*93
        self.issue(bank,w)
        self.rails('strobes',bank,digits(expected,6)+[int(x==expected) for x in range(1,64)]+[0]*30)
        self.group('oneHot')
        touched=[];answers=[];returned=[];reply=[];want=[]
        for x in range(1,64):
            s=self.auto(self.xor(bank[5+x],'p1'))
            y=self.dual(x)
            g=self.auto(self.mask(s,y))
            name=f't{x}'
            # The recipient is the actual, declared boundary. The result is a profile.
            active=self.auto(self.turn(g,name))
            touched.append(active)
            # In the opposite orientation the same actual name can reply.
            response=self.auto(self.turn(name,g))
            reply.append(self.auto(self.xor(response,g)))
            answers.append(self.auto(self.test(active,name)))
            returned.append(self.auto(self.turn(g,active)))
            k=max(i for i in range(6) if self.t.B(x,1<<i))
            want.append(self.tag(x)^((1<<k) if x==expected else 0))
        chosen=self.auto(self.sum(reply))
        self.expect('changes',touched,want)
        self.expect('restore',returned,[self.tag(i) for i in range(1,64)])
        self.expect('proof',answers,[64*int(x==expected) for x in range(1,64)])
        self.expect('answer',[chosen],[self.tag(expected)])
        self.group('ports')
        # A selected reply acts as a live profile on two independently
        # supplied recipients. The reference is not moved during writing.
        payload='t1'
        v=self.auto(self.turn(chosen,payload))
        rho=self.auto(self.turn(chosen,'p1'))
        p=self.tag(expected)
        def tr(a,b):
            h=self.t.B(a&63,b&63)^bit(a,6)*bit(b,7)^bit(a,7)*bit(b,6)
            return b^(a if h else 0)
        self.expect('motion',[v,rho],[tr(p,self.tag(1)),tr(p,128)])
        self.expect('undo',[self.auto(self.turn(chosen,v)),self.auto(self.turn(chosen,rho))],[self.tag(1),128])
        self.group('transport')
        self.issue(bank,inv(w));self.rails('ackclean',bank,digits(expected,6)+[0]*93)
        self.group('unfan')
def fan():
    front=[(69+j,j,'N') for j in range(6)]
    def literal(j,b):return j if b else 69+j
    for k in [0,3]:
        base=75+4*k
        for v in range(4):front.append((base+v,literal(k,v&1),literal(k+1,v>>1),'A'))
        for v in range(8):front.append((base+4+v,base+v%4,literal(k+2,v>>2),'A'))
    return front+[(5+i,79+i%8,91+i//8,'A') for i in range(1,64)]+inv(front)

def trial(t,op,negative=False,reverse=False):
    n=Native(t)
    tree=t.ten()
    a,b=map(t.code,tree);parent=t.code(tree)
    size,z,_,_=t.describe(tree)
    end,w=program(op)
    status=True
    if op in ('Zip','Unzip'):
        child=[interleave(x) for x in tree]
        total=interleave(tree)
        x=[(0,child[0],192),(192,child[1],192)]
        y=[(384,total,192)]
        fields,out=(x,y) if op=='Zip' else (y,x)
        parent=None
    elif op=='Join':
        if negative:b=a;status=False
        fields=[(21,a,45),(66,b,45)]
        out=[(111,parent,45)] if status else fields
    elif op=='Split':
        if negative:parent=END;status=False
        fields=[(111,parent,45)]
        out=[(21,a,45),(66,b,45)] if status else fields
    elif op=='Open':
        fields=[(21,parent,45)]
        out=fields+[(66,z,6),(72,size,3)]
    elif op=='Load':
        name=t.fresh[2]
        fields=[(21,name,6)];out=fields+[(27,t.code(name),45)]
    else:raise ValueError(op)
    expected=[0]*end
    for j,val,k in out:expected[j:j+k]=digits(val,k)
    reg=n.prepare(end,fields)
    if parent is not None:
        reg[:21]=n.params
        expected[:21]=digits(t.law,15)+digits(t.chart,6)
        expected[sum(shape('Typed',op))]=int(status)
    n.rails('parameters',n.params,digits(t.law,15)+digits(t.chart,6))
    n.issue(reg,w)
    n.group(op)
    n.rails('result',reg,expected)
    if op=='Open':n.contact(reg[66:72],z)
    if reverse:
        n.issue(reg,inv(w))
        n.group('reverse')
        before=[0]*end
        for j,val,k in fields:before[j:j+k]=digits(val,k)
        if parent is not None:before[:21]=expected[:21]
        n.rails('back',reg,before)
    return n

def sha(b):return hashlib.sha256(b).hexdigest()
def run(n,op,exe,directory,record):
    raw=n.payload()
    assert raw.count(b'turn(')==n.turns and raw.count(b'other(')==n.other
    path=directory/(op+'.obl.xz')
    if record:path.write_bytes(lzma.compress(raw,preset=1))
    else:assert lzma.decompress(path.read_bytes())==raw
    checks=json.dumps(n.checks,sort_keys=True).encode()
    if exe!='-':
        with tempfile.TemporaryDirectory() as d:
            f=Path(d)/'Trial.obl'
            f.write_bytes(raw)
            r=json.loads(sp.check_output([exe,'run',f]))['payload']
            assert r['input']['source_sha256']==sha(raw) and r['result']['all_satisfied']
            actual=r['result']['values']
            for k,expected in n.checks.items():
                if expected!=actual[k]:
                    bad=[i for i,(a,b) in enumerate(zip(expected,actual[k])) if a!=b]
                    raise ValueError((op,k,len(bad),bad[:7],expected[:15],actual[k][:15]))
    print(op,n.t.law,n.t.chart,n.turns,n.other,len(n.lines),len(raw),sum(map(len,n.checks.values())),sha(raw),sha(raw.split(b'}\n',1)[1]),sha(checks),json.dumps(n.groups,separators=(',',':')),flush=True)
def typed(exe,record):
    a,b=Tree(),Tree(*ALT)
    for op,t,neg,rev in [('Load',b,0,1),('Zip',b,0,1),('Unzip',b,0,1),('Open',a,0,1),('Open',b,0,1),
                         ('Split',a,0,0),('Split',b,0,0),('Join',a,0,0),('Join',b,0,0),
                         ('Split',b,1,0),('Join',b,1,1),('Join',b,0,1)]:
        label=op+('Refuse' if neg else '')+('Undo' if rev else '')+('Alt' if t is b else '')
        run(trial(t,op,neg,rev),label,exe,ROOT/'native/live',record)
if __name__=='__main__':typed(sys.argv[1],'--record' in sys.argv)
