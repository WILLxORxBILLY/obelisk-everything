"""Compile contact leases to the unmodified Dec 21 dictionary. No branch interpreter."""
import sys, json, re, hashlib
from pathlib import Path
from collections import Counter
from itertools import combinations,product
H=Path(__file__).resolve().parent
sys.path.insert(0,str(H.parent/'blueprint-lease'))
from bank import Bank,B,lin,dot,axes,frame,arr,sha

class Contact(Bank):
    def put(self,rhs,width=1,name=None):
        if name and name.startswith('nextroot'):
            name+='v'+str(self.stage)
        return super().put(rhs,width,name)
    def pr(self,a,b):return self.pair('produce',a,b,self.dim)
    def zeroes(self,*bits):
        row=list(bits)+['0']
        return self.pair('covers',arr(['0']*len(row)),arr(row))
    def cross(self,P,Q,R,S):
        m=[self.bit(a,b) for a in (P,Q) for b in (R,S)]
        same=self.zeroes(*(self.add(b,m[0]) for b in m[1:]))
        return m,same
    def readout(self,fields,label='packet'):
        self.put(arr(fields),len(fields),'read '+label)
    def boundary(self,check):
        # Every declared checkpoint has a computed status, even for failed evidence.
        self.valid=self.put(self.mul(self.valid,*check),1,'check'+str(self.stage))
        self.stage+=1
    def seal_roles(self,mode,fault,swap):
        n=self.n
        F,ok=self.mount(fault if fault in ('copy','skip','extra','swap','move','duplicate') else '',
                        end=fault!='noend')
        # The service needs only two specific installed grades. Bind those roles.
        a,b=F[5],F[self.second]
        for i in (5,self.second):ok.append(self.eq(F[i],self.pi[i],self.base))
        self.boundary(ok)
        self.mark('open')
        x=self.const(7)
        p=self.const(1 if n==6 else 3)
        y=self.turn(a,x)
        q=self.turn(a,p)
        z=self.turn(b,y)
        P,Q=(q,p) if swap else (p,q)
        u=self.turn(P,x);v=self.turn(y,Q)
        r=self.turn(u,v)
        A=self.pr(P,Q)
        measured=self.pr(y,z)
        if mode=='silent':r=self.xor(r,A)
        s=self.turn(measured,r)
        if fault=='mixed':r,s=y,z
        D=self.pr(r,s)
        checks=[self.bit(P,Q),self.bit(r,s),self.bit(x,y),self.bit(y,z),
                self.eq(A,a,self.base),self.eq(D,b,self.base)]
        # The two separate decoders deliberately decline every joint phase assertion.
        self.c='0';self.common='0'
        if mode!='separate':
            M,same=self.cross(P,Q,r,s)
            self.c=M[0];self.common=same
            checks.append(same)
        self.boundary(checks)
        self.mark('chart')
        # Inverse of each working preparation. Persist the separate derived records.
        rs=self.turn(measured,s)
        back= self.xor(rs,A) if mode=='silent' else rs
        checks=[self.eq(rs,r),self.eq(self.turn(b,z),y),self.eq(self.turn(a,y),x),
                self.eq(self.turn(a,q),p)]
        if fault!='mixed':
            vb=self.turn(u,back)
            checks += [self.eq(vb,v),self.eq(self.turn(P,u),x),self.eq(self.turn(y,vb),Q)]
        self.boundary(checks)
        self.mark('return')
        return A,D
    def record(self,state,hits,e):
        # Site first, then lease epoch. Epoch order is monotone on the issued path.
        xs,z=state
        X,Y=[a.copy() for a in xs]
        if self.mode!='separate':
            old=self.add('0',*Y)
            z=self.add(z,self.mul(self.c,old,hits[0]))
        for v,b in zip((X,Y),hits):v[e]=self.add(v[e],b)
        return (X,Y),z
    def flatten(self,s):
        (x,y),z=s
        return x+y+([] if self.mode=='separate' else [z])
    def rep(self,mode='shared',word='UVUV',fault='',swap=False,budget=4):
        self.mode=mode;self.second=4 if self.n==6 else 6
        self.stage=0;self.valid='1'
        assert len(word)<=4 and 0<=budget<8
        K={'fresh':4,'renew':2}.get(mode,1)
        self.zero=self.put('other(p0,p0)',self.dim,'blank')
        self.fixed[0]=self.zero
        left=[str(budget>>i&1) for i in range(3)]
        t=h=self.const(7)
        secret=([['0']*K,['0']*K],'0')
        path=[];caps=0;self.common='0'
        self.mark('init')
        for j,letter in enumerate(word):
            epoch=j*K//4
            if j==0 or epoch!=path[-1][0]:
                problem=fault if j==0 else ('copy' if fault=='latecopy' else '')
                pair=self.seal_roles(mode,problem,swap)
                caps+=1
            grant=self.put('0' if fault=='revoke' and j==1 else '1',1,'grant'+str(j))
            borrow='1';nextleft=[]
            for i,x in enumerate(left):
                nextleft.append(self.add(x,borrow))
                borrow=self.mul(self.inv(x),borrow)
            left=nextleft
            self.boundary([grant,self.inv(borrow)])
            self.mark('authorize')
            i=int(letter=='V')
            selected=self.put(str(i),1,'role'+str(j))
            source=(5,self.second)[i]
            actor=self.a[source]
            if fault=='substitute' and j==1:actor=self.a[(5,self.second)[1-i]]
            if fault=='idle' and j==1:actor=self.zero
            # Live hits use attached tagged actors and a carried tagged target.
            # A replay job uses only the two produced grades.
            physical=mode!='replay'
            used=actor if physical else pair[i]
            nh=self.turn(used,h)
            nt=self.turn(pair[i],t)
            delta=self.xor(nh,h)
            if physical:delta=self.xor(delta,self.e[source])
            check=[self.bit(h,nh),self.eq(delta,pair[i],self.base),
                   self.eq(delta,self.xor(t,nt),self.base)]
            self.boundary(check)
            self.mark('act')
            hit=self.bit(h,nh)
            hits=[self.mul(hit,self.inv(selected)),self.mul(hit,selected)]
            secret=self.record(secret,hits,epoch)
            path.append((epoch,used,pair[i],h,t,self.c,selected))
            t,h=nt,nh
            self.mark('retain')
        # This is the literal class as a FUNCTION on unknown sign assignments.
        # Identity comparison is certified only with no surviving local token.
        record=self.flatten(secret)
        x,y=secret[0]
        known=self.mul(self.common,self.zeroes(*(x+y)))
        sign=self.mul(secret[1],known)
        self.readout([self.valid,*record,known,sign],'beforeundo')
        self.mark('test')
        for j,(epoch,used,a,oldh,oldt,c,sel) in enumerate(reversed(path)):
            h0=self.turn(used,h) if not (fault=='broken' and j==0) else h
            t0=self.turn(a,t)
            self.c=c
            hit=self.bit(h,h0)
            hits=[self.mul(hit,self.inv(sel)),self.mul(hit,sel)]
            secret=self.record(secret,hits,epoch)
            self.boundary([hit,self.eq(t0,oldt,self.base),self.eq(h0,oldh,self.base)])
            t,h=t0,h0
        self.boundary([self.zeroes(*self.flatten(secret))])
        self.mark('undo')
        self.readout([self.valid]+[self.mul(self.valid,b) for b in record+[known,sign]])
        self.put(self.mul(self.valid,'0'),1,'closed')
        self.mark('release')
        return self.end(dict(rank=self.n,mode=mode,word=word,calls=len(word),captures=caps,fault=fault))
    def end(self,meta):
        body=(self.head()+'\n'.join(self.lines)+'\n').encode()
        ops=Counter(re.findall(rb'([a-z]+)\(',body))
        ops={k.decode():v for k,v in ops.items()}
        assert len(self.lines)==sum(c['statements'] for c in self.chunks)
        # Sum all allocated data widths, and last-use peak for expression results
        # over the entire declared program including outputs (physical ports separate).
        loc={r.split(' = ')[0].removeprefix('read '):i for i,r in enumerate(self.lines)}
        end=loc.copy()
        for j,r in enumerate(self.lines):
            for s in re.findall(r'\b\w+\b',r.split(' = ')[1]):
                if s in loc:end[s]=j
        drops=Counter();live=peak=total=0
        for v,j in loc.items():
            w=self.width.get(v,self.width.get('read '+v));total+=w;live+=w
            peak=max(peak,live);drops[end[v]]+=w;live-=drops[j]
        meta.update(sites=sum(c['sites'] for c in self.chunks),turns=ops.get('turn',0),
           compares=ops.get('compare',0),change=ops.get('change',0),produce=ops.get('produce',0),
           assignments=len(self.lines),ports=len(self.pv),bytes=len(body),width=self.dim,peak=peak,
           allocated=total,ops=ops,source=sha(body),phases=self.chunks)
        return body,meta

def expected(mode,w,passes=True):
    K={'fresh':4,'renew':2}.get(mode,1)
    x=[0]*(2*K);z=0
    for j,l in enumerate(w):
        if l=='U' and mode not in ('silent','separate'):z^=sum(x[K:])%2
        x[K*int(l=='V')+j*K//4]^=1
    known=int(mode!='separate' and not any(x) and bool(w))
    reply=[1]+x+([] if mode=='separate' else [z])+[known,known*z]
    return reply if passes else [0]*len(reply)

