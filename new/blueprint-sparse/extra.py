"""Additional installed programs. Only fixed register addresses and archived words."""
from native import *

class Field(Circuit):
    def xor(self,*v):return [self.add(*c) for c in zip(*v)]
    def const_mul(self,c,a):
        return [self.add(*(s for k,s in enumerate(a) if mul(c,1<<k)>>b&1)) for b in range(6)]
    def times(self,a,b):
        v=[[] for _ in range(6)]
        for j,x in enumerate(a):
            for k,y in enumerate(b):
                u=self.prod(x,y)
                for i in range(6):
                    if mul(1<<j,1<<k)>>i&1:v[i].append(u)
        return [self.add(*r) for r in v]
    def square(self,v):
        return [self.add(*(x for k,x in enumerate(v) if mul(1<<k,1<<k)>>i&1)) for i in range(6)]
    def inv(self,v):
        v2=self.square(v)
        v6=self.times(v2,self.square(v2))
        v14=self.times(v2,self.square(v6))
        return self.times(v6,self.square(self.square(v14))) # v^62, zero on zero
    def decode2(self,m,o):
        start=self.mark()
        a=list(range(m,m+4))+[0,0]
        b,c,d=[list(range(k,k+6)) for k in (m+4,m+10,m+16)]
        D=self.xor(self.times(a,c),self.square(b))
        P=self.xor(self.times(b,c),self.times(a,d))
        Q=self.xor(self.square(c),self.times(b,d))
        two=self.any(D)
        single=self.prod(self.add(E,two),self.any(a))
        g=self.times(D,self.inv(P))
        intercept=self.xor(a,self.times(g,b))
        slope=self.times(g,a)
        mid=len(self.cmd)

        for i in range(1,64):
            mark=self.mark()
            one=self.add(E,self.any(self.xor(b,self.const_mul(i,a))))
            pair=self.add(E,self.any(self.xor(Q,self.const_mul(i,P),self.const_mul(mul(i,i),D))))
            found=self.add(self.prod(single,one),self.prod(two,pair))
            payload=self.xor(intercept,self.const_mul(i,slope))
            yy=[found]+[self.prod(found,w) for w in payload[:4]]
            end=len(self.cmd)
            for k,x in enumerate(yy):self.op(o+5*(i-1)+k,x)
            self.clear(mark,end)
        self.clear(start,mid)
    def paired(self):
        start=self.mark();terms=self.prepare(A,H)
        end=len(self.cmd)
        for i in range(1,64):
            w=self.mark();g=self.pulse(terms,i)
            s=8+i
            keep=self.add(s)
            pre=len(self.cmd)
            self.op(s,g,1)
            self.trace.append((len(self.cmd),i,s,s))
            h=self.mark()
            bit=self.add(*(self.prod(self.probe(keep,k),self.probe(s,k^4)) for k in range(8)))
            edge=len(self.cmd)
            for k,v in enumerate(bits(i,6)):
                if v:self.op(R+k,bit)
            self.clear(h,edge)
            self.op(s,g,1)
            self.clear(w,pre)
        self.clear(start,end)
        self.group('paired')
        return self.final()

def pair():
    z=Field().paired()
    sites=bank(1)
    s=Source(z,*init(sites,83,26))
    taps={p:[(r,sites[i-1]^(83 if i==26 else 0))] for p,i,r,_ in z.trace}
    cuts={z.groups[1][1]:list(enumerate(bits(26,6),R)),len(z.cmd):list(enumerate(s.boot))}
    raw,q=s.render(cuts,taps)
    before,after=raw.split(b'case observed = ')
    lines=['pair'+str(i)+' = compare(r'+str(i)+','+s.targets[i-1]+')' for i in range(1,64)]
    for k in range(6):
        key=f'packed{k}'
        lines.append(key+' = '+plus([f'pair{i}' for i in range(1,64) if i>>k&1]))
        q[key]=26>>k&1
    return (before+('\n'.join(lines)+'\ncase observed = ').encode()+after,q),z

def two(key):
    i,j,a,b=26,27,83,17
    if key=='EqualY':b=a
    if key=='Singleton':j=0
    if key=='Cancel':j=i;b=a
    if key=='Swap':i,j,a,b=j,i,b,a
    z=Field(414)
    z.capture(A,H,76,n=4);z.group('first')
    z.capture(74,75,76,n=4);z.group('second')
    z.decode2(76,98);z.group('decode')
    z.final()
    sites=bank(1)
    src,reg,boot=init(sites,a,i)
    for name,v in [('secondActor',b),('secondHandle',j)]:
        src.append(name+' = '+plus([f'axis{k}' if c else 'nilp' for k,c in enumerate(bits(v,8))]))
        reg.append(name);boot.append(v)
    s=Source(z,src,reg,boot)

    taps={};values=[0]*64
    for h,(cmd,t,r,_) in enumerate(z.trace):
        x,u=(i,a) if h<63 else (j,b)
        old=sites[t-1];delta=u if x==t and hit(old,u) and pos(u) else 0
        taps[cmd]=[(r,old^delta)]
        values[t]^=delta>>4
    moments=[0]*4;out=[]
    for t,v in enumerate(values[1:],1):
        out+=[int(v!=0)]+bits(v,4)
        for k in range(4):
            moments[k]^=v
            v=mul(t,v)
    answer=bits(moments[0],4)+sum([bits(u,6) for u in moments[1:]],[])
    cuts={z.groups[2][1]:list(enumerate(answer,76)),z.groups[3][1]:list(enumerate(answer+out,76)),len(z.cmd):list(enumerate(s.boot))}
    return s.render(cuts,taps),z

def grid():
    # Whole positive projected alphabet, installed and tapped, one window at a time.
    z=Field()
    sites=[16]*63
    taps={}
    used=set()
    for y in range(1,16):
        x=1 if y&1 else 1+(y&-y)
        a=x+16*y
        assert pos(a) and hit(a,16)
        m=z.mark()
        actor=z.add(*(k+1 for k,b in enumerate(bits(a,8)) if b))
        for i in range(1,64):
            w=z.mark()
            z.tap(i+8,i,R,2)
            z.op(i+8,actor,1)
            taps[len(z.cmd)]=[(i+8,16^a)]
            z.tap(i+8,i,R,2)
            z.op(i+8,actor,1)
            value=count_code(i,a)
            taps[len(z.cmd)]=list(enumerate(bits(value,10),R))+[(i+8,16)]
            used.add(value)
            z.clear(w,len(z.cmd))
        z.clear(m,m[0]+a.bit_count())
    assert len(used)==945 and not 0 in used
    z.group('windows')
    z.cmd.extend(reversed(z.cmd[:z.groups[0][1]]))
    z.group('release')
    s=Source(z,*init(sites,83,0,True))
    return s.render({len(z.cmd):list(enumerate(s.boot))},taps),z

def repeat():
    z=Field(96);sites=bank(0)
    b=z.add(1,2,5) # 0x13
    m=len(z.cmd)
    r=34
    taps={}
    for passno,second in enumerate((A,b)):
        w=z.mark()
        z.tap(r,26,R,4)
        z.op(r,A,1)
        taps[len(z.cmd)]=[(r,16)]
        z.tap(r,26,R,4)
        taps[len(z.cmd)]=list(enumerate(bits(1,4)+sum([bits(t,6) for t in (26,mul(26,26),mul(26,mul(26,26)))],[]),R))
        z.tap(r,26,R,4)
        z.op(r,second,1)
        z.tap(r,26,R,4)
        taps[len(z.cmd)]=[(r,1+2*passno)]+[(R+k,0) for k in range(22)]
        z.clear(w,len(z.cmd))
    z.cmd.extend(reversed(z.cmd[:m]))
    z.group('twoWindows')
    s=Source(z,*init(sites,17,26))
    return s.render({len(z.cmd):list(enumerate(s.boot))},taps,range(8)),z
MORE=['Paired','Repeat','Dual','EqualY','Singleton','Cancel','Swap','Grid']
def issue(arg):
    key,exe,record=arg
    (raw,q),z={'Paired':pair,'Repeat':repeat,'Grid':grid}.get(key,lambda:two(key))()
    path=ROOT/'native'/(key+'.obl.xz')
    if record:path.write_bytes(lzma.compress(raw,preset=1))
    assert raw==lzma.decompress(path.read_bytes())
    r=run(exe,raw,q)
    body=raw.split(b'wired = other(nilp,nilp)',1)[1].split(b'case observed',1)[0]
    if key=='Dual':
        start,end=z.groups[2][1],z.groups[3][1]
        target=ROOT/'evidence/decoder.bin'
        if record:target.write_bytes(tape(z.cmd[start:end]))
        assert target.read_bytes()==tape(z.cmd[start:end])
    return [key,z.high,len(z.cmd),sum(x[2] for x in z.groups),len(set((d,a) for d,a,k in z.cmd)),
            len(raw),sum(len(u) if isinstance(u,list) else 1 for u in q.values()),r,digest(raw),digest(body),
            digest(json.dumps(q,sort_keys=True).encode()),json.dumps(z.groups,separators=(',',':'))]
if __name__=='__main__':
    keys=[k for k in MORE if k in sys.argv] or MORE
    with concurrent.futures.ThreadPoolExecutor(max_workers=int(os.getenv('JOBS','1'))) as pool:
        for row in pool.map(issue,[(k,sys.argv[1],'--record' in sys.argv) for k in keys]):
            print(*row,flush=True)

