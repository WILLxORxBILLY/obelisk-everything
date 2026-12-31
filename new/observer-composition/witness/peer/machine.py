"""Static reversible register circuits for the archived turn and other words.
Nothing in this file executes a call or selects a wire from an observed value.
"""
from pathlib import Path
from collections import Counter
from hashlib import sha256
import struct,json
ROOT=Path(__file__).resolve().parent
E,F,A,H,R,K,BIT,NEXT,S,FREE=1,5,72,73,74,84,85,86,87,97
def dot(p,q):return ((p&q).bit_count()&1)
def hit(p,q):return dot(p>>4,q)^dot(q>>4,p)
def pos(a):return dot(a>>4,a)
def mul(a,b):
    t=0
    for _ in range(6):
        if b&1:t^=a
        b>>=1
        a=(a<<1)^(0x43 if a&32 else 0)
    return t
def col(i,k,n=2):
    m,x=1,0
    for j in range(n):
        x|=mul(m,1<<k)<<(0 if not j else 4+6*(j-1))
        m=mul(m,i)
    return x
def bank(bit):
    return [1<<(i-1) if i<=8 else (1+2*bit if i==26 else 1 if i==27 else 37*i%256) for i in range(1,64)]
def bits(i,n):return [(i>>k)&1 for k in range(n)]
def digest(b):return sha256(b).hexdigest()
def tape(cmd):return b''.join(struct.pack('<HHB',*op) for op in cmd)

class Circuit:
    def __init__(self,free=FREE):
        self.top=self.high=free
        self.cmd=[];self.groups=[];self.trace=[];self.cursor=0
        self.masks={1<<i:1+i for i in range(8)}
        self.paths=[]
        for k in range(8):
            x=1<<k
            if k==0:path=[]
            elif k==4:path=[17]
            else:
                p=16^(1<<(k^4))
                assert hit(p,x) and hit(p,1)
                path=[p^x,p^1]
            self.paths.append([self.const(q) for q in path])
        self.ef=self.const(17)
        self.startwork=self.top
        self.group('calibrate')
    def mark(self):return len(self.cmd),self.top
    def clear(self,m,end):
        n,self.top=m
        # Every operation is an involution with untouched separate source.
        self.cmd.extend(reversed(self.cmd[n:end]))
    def op(self,t,a,kind=0):
        assert 0<t<self.top and 0<=a<self.top and t!=a
        self.cmd.append((t,a,kind))
    def add(self,*src):
        x=self.top;self.top+=1;self.high=max(self.high,self.top)
        for s in src:self.op(x,s)
        return x
    def const(self,q):
        if q not in self.masks:self.masks[q]=self.add(*(k+1 for k,v in enumerate(bits(q,8)) if v))
        return self.masks[q]
    def turn(self,a,x):
        t=self.add(x);self.op(t,a,1);return t
    def group(self,label):
        s=self.cmd[self.cursor:];n=sum(x[2] for x in s)
        self.cursor=len(self.cmd)
        self.groups.append([label,self.cursor,n,len(s)-n])
    def rot(self,x,k,back=False):
        for c in (reversed(self.paths[k]) if back else self.paths[k]):self.op(x,c,1)
        return x
    def probe(self,r,k):
        # B(dual axis,r) times that axis, transported onto E.
        j=k^4
        v=self.turn(j+1,r);self.op(v,r)
        return self.rot(v,j)
    def to_axis(self,s,k):return self.rot(self.add(s),k,True)
    def prod(self,s,t):
        u=self.turn(self.ef,t)
        z=self.turn(s,u);self.op(z,u)
        return z
    def fan(self,J):
        layer=[E]
        for k in range(6):
            d=self.probe(J,k)
            right=[self.prod(s,d) for s in layer[1:]]
            right=[self.add(d,*right)]+right
            layer=[self.add(s,t) for s,t in zip(layer,right)]+right
        return layer
    def tap(self,slot,i,dest,n):
        for k in range(4):
            mark=self.mark()
            s=self.probe(slot,k+4)
            end=len(self.cmd)
            for j,b in enumerate(bits(col(i,k,n),6*n-2)):
                if b:self.op(dest+j,s)
            self.clear(mark,end)
    def prepare(self,actor,J):
        x=[self.probe(actor,k) for k in range(8)]
        q=self.add(*(self.prod(u,v) for u,v in zip(x[:4],x[4:])))
        kf=self.turn(self.ef,x[4])
        return self.fan(J),q,kf,self.add(actor,kf,F)
    def pulse(self,terms,i):
        fan,q,kf,p=terms
        s=self.prod(q,fan[i])
        return self.add(*(self.turn(a,s) for a in (kf,p,self.ef)))
    def capture(self,actor,J,dest,mode='live',n=2):
        start=self.mark();terms=self.prepare(actor,J)
        prep=len(self.cmd)
        for i in range(1,64):
            w=self.mark()
            idx=53-i if mode=='wrong' and i in (26,27) else i
            g=self.pulse(terms,idx)
            site=8+i
            rec=self.add(site) if mode=='shadow' else site
            pre=len(self.cmd)
            self.tap(rec,i,dest,n)
            self.op(rec,0 if mode=='bypass' else g,1)
            self.trace.append((len(self.cmd),i,site,rec))
            self.tap(rec,i,dest,n)
            self.op(rec,0 if mode=='bypass' else g,1)
            self.clear(w,pre)
        self.clear(start,prep)
    def any(self,rails):
        r=E
        for s in rails:
            r=self.add(r,self.prod(r,s))
        return self.add(E,r)
    def respond(self,private=1):
        # Only the receipt and restored bank are accessible at this cut.
        start=self.mark()
        active=self.any(range(R,R+4))
        selected=[];answers=[]
        for i in range(1,64):
            p=active
            for j in range(6):
                d=self.add(R+4+j,*(R+k for k in range(4) if mul(i,1<<k)>>j&1))
                p=self.add(p,self.prod(p,d))
            selected.append(p)
            w=self.to_axis(p,private+4)
            answers.append(self.add(self.turn(8+i,w),w))
        # T_{r_i}(p f_private)+p f_private = p x_private(r_i) r_i. Read the same bit again.
        ans=self.probe(self.add(*answers),private)
        name=self.add(*(self.to_axis(self.add(*(s for i,s in enumerate(selected,1) if i>>k&1)),k) for k in range(6)))
        end=len(self.cmd)
        self.op(K,name);self.op(BIT,ans);self.op(NEXT,name);self.op(NEXT,ans)
        self.clear(start,end)
    def final(self):
        self.cmd.extend(reversed(self.cmd[:]))
        self.group('undo')
        return self
    def build(self,mode='live',stop=False):
        self.capture(A,H,R,mode)
        self.group('capture')
        self.respond()
        self.group('respond')
        if not stop:self.capture(A,NEXT,S)
        self.group('follow')
        return self.final()
    def ledger(self):
        b=tape(self.cmd)
        count=Counter((t,s) for t,s,_ in self.cmd)
        return dict(width=self.high,groups=self.groups,cuts={g[0]:g[1] for g in self.groups},
                    turns=sum(row[2] for row in self.groups),adds=sum(row[3] for row in self.groups),
                    gates=len(self.cmd),directed=len(count),wireBytes=len(b),sha256=digest(b),
                    constants=self.startwork-FREE,
                    writes=2*sum(col(i,k).bit_count() for i in range(1,64) for k in range(4)),
                    trace=self.trace)
def replay_source(directory):
    p=Circuit().build()
    (directory/'tape.bin').write_bytes(tape(p.cmd))
    (directory/'ledger.json').write_text(json.dumps(p.ledger(),indent=2)+'\n')
if __name__=='__main__':
    import sys
    replay_source(Path(sys.argv[1]))

