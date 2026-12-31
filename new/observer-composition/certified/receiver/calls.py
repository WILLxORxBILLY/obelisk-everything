"""Shared native control word for a pair of physically supplied resident populations."""
from search import *

def pad(i):return F[i] if i>=2 else F[i]+[16,16]
plans={'short':[S], 'learn':[A,B], 'certify':[A,B,C]}

class Receiver(Tape):
    def __init__(self,i,j,route):
        self.i,self.j,self.route_name=i,j,route
        self.names=['a'+str(k) for k in range(6)]+[l+str(k) for l in ('r','s') for k in range(8)]
        self.inputs=E+pad(i)+pad(j)
        self.trials=[]
        if route=='shuffle':
            assert (i,j)==(2,3)
            self.inputs.extend(pad(0))
            self.names.extend('t'+str(k) for k in range(8))
        self.axis={0:0, **{k:n+1 for n,k in enumerate(E)}}
        self.ops=[];self.width=1+len(self.inputs)
        self.sessions=[];self.boundary=[]
    def aggregate(self,x,y,base):
        summed=self.reg()
        for k in range(8):
            # Each r or s is the actual operand in both outer turns.
            v=base+k
            d=self.reg(y)
            self.emit(d,v,1)
            self.emit(d,x,1)
            self.emit(d,v,1)
            self.emit(d,y)
            self.emit(summed,d)
        return summed
    def bitAnd(self,s,t):
        # s,t are 0 or 32. Both possible control actors 1 and 33 are charged.
        a=self.reg(1,s)
        w=self.reg(t)
        self.emit(w,self.constant(33),1)
        z=self.reg(w)
        self.emit(z,a,1)
        self.emit(z,w)
        self.emit(z,1,1)
        return z
    def bitMove(self,s,w):
        d=self.reg(s)
        self.route(d,32,w)
        return d
    def install(self,plan):
        self.test=[]
        for item in plans[plan]:
            x,y,z=item
            t=self.constant(I[x]);w=self.constant(I[y])
            src,back=7,15
            model=(self.i,self.j)
            if self.route_name=='shuffle':
                assert plan=='certify'
                src,back,model=[(15,15,(3,3)),(7,7,(2,2)),(23,7,(0,2))][len(self.trials)]
            self.trials.append(model)
            a=self.aggregate(t,w,src)
            point=len(self.ops)
            relay=self.inverse(a)
            carry=len(self.ops)
            if self.route_name=='bypass':r=self.reg(a)
            elif self.route_name=='same':r=self.aggregate(t,relay,7)
            elif self.route_name=='shadow':
                # Return only after copying the first aggregate. Both input and
                # output of the second product are bypassed in 'bypass', not here.
                r=self.aggregate(t,self.reg(relay),15)
            else:r=self.aggregate(t,relay,back)
            self.boundary.append([point,carry,len(self.ops)])
            self.sessions.append((a,relay,r))
            for p in z:self.test.append((self.weighted(a,I[p],32),self.weighted(r,I[p],32)))
        self.release=[]
        self.instrument=len(self.ops)
        if plan!='learn':
            self.ok=6
            for p,r in self.test:
                self.ok=self.bitAnd(self.ok,self.reg(6,p,r))
            rival=self.bitAnd(self.ok,self.reg(6,self.test[-1 if plan=='short' else 0][0]))
            mask=self.bitMove(rival,15)
            self.release=[self.bitMove(self.ok,e) for e in E]
            for d in self.release[:4]:self.emit(d,mask)
        self.mid=len(self.ops)
        self.ops+=self.ops[::-1]
        self.plan=plan
    def execute(self):
        table=csv([csv([b(i,j) for j in self.inputs]) for i in self.inputs])
        lines=['model Repeat {',' port '+csv(self.names),' compare = '+table,'}','nilp = other(a0,a0)']
        names=['nilp']+self.names+['nilp']*(self.width-1-len(self.inputs))
        boot=[0]+self.inputs+[0]*(self.width-1-len(self.inputs))
        x=boot[:]; history=[]; audit=[];values=[];changes=0;actors=set()
        checks={};status=None;frame=None
        for k,(d,s,t) in enumerate(self.ops,1):
            assert len(self.inputs)<d<self.width and d!=s
            u=x[s];v=x[d]
            if t:
                assert q(u)
                actors.add(u)
            x[d]=act(u,v) if t else u^v
            changes+=x[d]!=v
            new='v'+str(k)
            lines.append(new+' = '+('turn(' if t else 'other(')+names[s]+','+names[d]+')')
            names[d]=new;history.append(x[d]); audit.append(new)
            if k==self.mid:
                if self.release:
                    status=x[self.ok]
                    frame=[x[r] for r in self.release]
                    lines.append('case frame = '+csv([names[d] for d in self.release]))
                    for l,v0 in enumerate(E):
                        key='frame'+str(l)
                        lines.append('read '+key+' = compare(a'+str(l)+',frame)')
                        checks[key]=[b(v0,w0) for w0 in frame]
                values=[[x[a],x[relay],x[r]] for a,relay,r in self.sessions]
                p=[];q2=[]
                for item,(first,relay,last),(i,j) in zip(plans[self.plan],values,self.trials):
                    raw=chain(i,j,item)
                    assert first==raw['first'] and relay==raw['secondLaunch']
                    assert last==(first if self.route_name=='bypass' else raw['second'])
                    p.extend(raw['firstBits'])
                    q2.extend(raw['firstBits'] if self.route_name=='bypass' else raw['secondBits'])
                for j,(label,desired) in enumerate([('start',p),('finish',q2)]):
                    cells=[v[j]for v in self.test]
                    assert [b(1,x[d])for d in cells]==desired
                    lane=label+'case'
                    lines.extend(['case '+lane+' = '+csv([names[d]for d in cells]),
                                  'read '+label+' = compare(a0,'+lane+')'])
                    checks[label]=desired
        assert x==boot
        history.extend(x);audit.extend(names)
        lines.append('case audit = '+csv(audit))
        for k,s in enumerate(E):
            key='col'+str(k)
            lines.append('read '+key+' = compare(a'+str(k)+',audit)')
            checks[key]=[b(s,v)for v in history]
        ok=p==q2
        if self.release:
            assert status==32*int(ok)
            predicted=E if p[-1 if self.plan=='short' else 0] else U
            assert frame==(predicted if ok else [0]*6)
            if self.route_name not in ('bypass','shuffle'):
                assert frame==(F[self.i] if self.i==self.j<2 else [0]*6)
        lines+=['read nils = '+csv([0]*len(p)),('prove'if ok else 'refute')+' force(nils,0,other(start,finish),0)']
        raw=('\n'.join(lines)+'\n').encode()
        assert raw.count(b'turn(')==sum(t for d,s,t in self.ops)
        assert raw.count(b'other(')==sum(1-t for d,s,t in self.ops)+2
        assert run(os.environ['B'],raw,checks)==1
        return raw,dict(sources=self.trials,first=p,status=status,emitted=frame,instrument=self.instrument,second=q2,trial=values,passes=ok,actorAlphabet=sorted(actors),
              boundaries=self.boundary,slots=self.width,diagnostics=len(history)*6,
              directions=len(set((d,s)for d,s,t in self.ops)),mid=self.mid,changes=changes,
              turns=raw.count(b'turn('),instructions=len(self.ops),attained=len(set(history)),
              body=hashlib.sha256(b''.join(struct.pack('<HHB',*w) for w in self.ops)).hexdigest(),
              source=hashlib.sha256(raw).hexdigest(),bytes=len(raw))

def runall():
    retain={('short',0,0,'same'):'Five',('short',1,1,'same'):'Nine',
            ('short',2,2,'same'):'Excess',('short',2,2,'bypass'):'Bypass',
            ('certify',0,1,'banks'):'Substitute',('certify',0,0,'shadow'):'Shadow'}
    data={}
    for plan in plans:
        cases={'banks':list(product(range(4),repeat=2))}
        if plan!='learn':
            for mode in ('same','shadow','bypass'):cases[mode]=[(i,i) for i in range(4)]
        population={}
        for mode,entries in cases.items():
            record={}
            for i,j in entries:
                r=Receiver(i,j,mode)
                r.install(plan); buf,row=r.execute()
                save=retain.get((plan,i,j,mode))
                if save:
                    path=Path(save+'.obl')
                    if '--record' in sys.argv:path.write_bytes(buf)
                    assert path.read_bytes()==buf
                assert row['passes']==(mode=='bypass' or (i==j and (plan=='learn' or i<2)))
                record[str(i)+str(j)]=row
                if mode in ('same','shadow'):
                    assert record[str(i)+str(j)]['trial']==population['banks'][str(i)+str(j)]['trial']
            assert len({r['body'] for r in record.values()})==1
            population[mode]=record
            row=record['00']
            print(plan,mode,len(entries),row['instructions'],row['turns'],row['directions'],row['slots'],row['diagnostics'])
        data[plan]=population
    moved=Receiver(2,3,'shuffle')
    moved.install('certify')
    buf,movedRecord=moved.execute()
    p=Path('Shuffle.obl')
    if '--record' in sys.argv:p.write_bytes(buf)
    assert p.read_bytes()==buf
    for k in ('first','second','emitted','status','passes'):
        assert movedRecord[k]==data['certify']['banks']['00'][k]
    data['shuffle']=movedRecord
    t=json.dumps(data,separators=(',',':'),sort_keys=True)+'\n'
    p=Path('ledger.json')
    if '--record' in sys.argv:p.write_text(t)
    assert p.read_text()==t
    print('73 native executions, full inverses and 73 independent judgment reversals passed.')
if __name__=='__main__':runall()
