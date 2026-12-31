"""One charged circuit for both rank-six installations. No position test in the decoder."""
import hashlib,json,os,sys,struct
from itertools import permutations
from functools import reduce
from pathlib import Path
from operator import xor
sys.path.insert(0,"../../witness/peer")
from native import run,csv
M=[36,20,11,4,2,1]
E=[1<<i for i in range(6)]
U=[14,13,11,7,16,32]
L=[sum(((x&m).bit_count()%2)<<j for j,m in enumerate(M)) for x in range(64)]
I=[L.index(x) for x in range(64)]
def b(x,y):return (L[x]&y).bit_count()%2
def q(x):
    return (x.bit_count()+sum((m&x&((1<<i)-1)).bit_count() for i,m in enumerate(M) if x>>i&1))%2
def axes(x):return [e for e in E if e&x]
def total(v):return reduce(xor,v,0)
def act(x,y):return y^b(x,y)*x
def direct(f,p,x,y):
    return total(w for v,w in zip(f,[f[j] for j in p])
                 if b(v,y) and (b(v,w) ^ (b(v,x)&b(w,x))))
def same(f,x,y):return total(v for v in f if b(v,x) and b(v,y))
identity=tuple(range(6)); orth=(1,0,2,3,4,5); edge=(0,1,3,2,4,5)
def count(f):
    n=[0]*4
    for p in permutations(identity):
        a=direct(f,p,16,32)
        n[0]+=not any(direct(f,p,0,y) for y in E)
        n[1]+=all(direct(f,p,15,y)==L[y] for y in (19,38))
        n[2]+=a==direct(f,p,16,I[a]) and a!=same(f,16,32)
        n[3]+=all(direct(f,p,15,y)==L[y] for y in E)
    assert n[1]==n[3]==1
    return n
class Tape:
    def __init__(self,f,mode):
        self.f=f; self.mode=mode
        self.names=['a'+str(i) for i in identity]+['r'+str(i) for i in identity]+['c'+str(i) for i in identity]
        self.inputs=E+f+f
        self.axis={0:0, **{k:i+1 for i,k in enumerate(E)}}
        self.ops=[]; self.width=19; self.groups=[];self.words=[];self.slots=[]
    def reg(self,*xs):
        d=self.width; self.width+=1
        for x in xs:self.emit(d,x)
        return d
    def emit(self,d,s,t=0):
        assert s!=d and d>18
        self.ops.append((d,s,t))
    def constant(self,value):
        if value not in self.axis:self.axis[value]=self.reg(*(self.axis[a] for a in axes(value)))
        return self.axis[value]
    def route(self,d,u,v):
        if u==v:return
        assert q(u) and q(v)
        if not b(u,v):
            t=next(w for w in range(64) if q(w) and b(w,u) and b(w,v))
            self.emit(d,self.constant(t^u),1)
            u=t
        self.emit(d,self.constant(u^v),1)
    def weighted(self,src,a,w):
        # Return B(a,src) w. w may be singular.
        assert q(a)
        d=self.reg(src)
        self.emit(d,self.constant(a),1)
        self.emit(d,src)
        if q(w):
            self.route(d,a,w)
            return d
        z=self.reg()
        for v in axes(w):
            e=self.reg(d)
            self.route(e,a,v)
            self.emit(z,e)
        return z
    def inverse(self,d):
        # L^-2 times the six B-axis readings gives L^-1 d.
        return self.reg(*(self.weighted(d,k,I[I[k]]) for k in E))
    def echo(self,x,src):
        p={'Orth':orth,'Edge':edge,'Drift':edge if x==16 else identity}.get(self.mode,identity)
        self.words.append(p)
        dx=self.constant(x); dy=self.reg(); lanes=[]
        for k in identity:
            first=self.reg(src)
            self.emit(first,7+k,1)
            one=len(self.ops)
            self.emit(first,dx,1)
            two=len(self.ops)
            last=self.reg(first) if self.mode=='Shadow' else first
            if self.mode!='Skip':self.emit(last,(13 if self.mode=='Clone' else 7)+p[k],1)
            three=len(self.ops)
            lanes.append([one,two,three,first,last])
            self.emit(last,src)
            self.emit(dy,last)
        if x:
            # n even. Cancel B(Lx,y)x and B(x,y)Lx.
            self.emit(dy,self.weighted(src,L[x],x))
            self.emit(dy,self.weighted(src,x,L[x]))
        self.slots.append((x,src,dy,lanes))
        return dy
    def finish(self):
        self.groups.append(len(self.ops))
    def build(self):
        tests=[]; public=[]
        for x in (0,15):
            for y in (19,38):
                out=self.echo(x,self.constant(y));public.append(out)
                tests.append(self.reg(out,self.constant(L[y])) if x else out)
                self.finish()
        one=self.echo(16,self.constant(32)); public.append(one)
        self.finish()
        second=self.inverse(one); self.finish()
        two=self.echo(16,second); public.append(two)
        tests.append(self.reg(one,two)); self.finish()
        self.probes=[self.weighted(s,a,32) for s in tests for a in E]
        self.public=public; self.finish()
        self.mid=len(self.ops)
        self.ops+=self.ops[::-1]
    def program(self):
        mat=csv([csv([b(u,v) for v in self.inputs]) for u in self.inputs])
        lines=['model Echo {',' port '+csv(self.names),' compare = '+mat,'}','nilp = other(a0,a0)']
        labels=['nilp']+self.names+['nilp']*(self.width-19)
        regs=[0]+self.inputs+[0]*(self.width-19)
        initial=regs[:]; checks={}; diag=[]; diagtruth=[]; hist=[]
        changes=0; actors=set()
        for step,(d,s,t) in enumerate(self.ops,1):
            lab='z'+str(step)
            lines.append(lab+' = '+('turn' if t else 'other')+'('+labels[s]+','+labels[d]+')')
            labels[d]=lab
            u,v=regs[s],regs[d]
            if t:
                assert not u or q(u)
                actors.add(u)
            regs[d]=act(u,v) if t else u^v
            changes+=regs[d]!=v
            diag.append(lab);diagtruth.append(regs[d]);hist.append(regs[d])
            if step==self.mid:
                view=[regs[i] for i in self.public]
                witness=[b(1,regs[i]) for i in self.probes]
                lines+=['case press = '+csv([labels[i] for i in self.probes]),
                        'read latch = compare(a0,press)',
                        'case answer = '+csv([labels[i] for i in self.public[4:]]),
                        'read result = compare(a0,answer)']
                checks['latch']=witness;checks['result']=[b(1,v) for v in view[4:]]
                assert witness==[b(a,v) for v in (view[0],view[1],view[2]^50,view[3]^30,view[4]^view[5]) for a in E]
                assert regs[self.slots[-1][1]]==I[view[4]]
                if self.mode!='Skip':
                    assert view==[direct(self.f,p,x,regs[s]) for (x,s,d,_),p in zip(self.slots,self.words)]
        assert regs==initial
        diag.extend(labels);diagtruth.extend(regs)
        lines+=['case trace = '+csv(diag)]
        for i,a in enumerate(E):
            lines.append(f'read t{i} = compare(a{i},trace)')
            checks['t'+str(i)]=[b(a,v) for v in diagtruth]
        accept=not any(witness)
        lines.extend(['read nils = '+csv([0]*len(witness)),
                      ('prove' if accept else 'refute')+' force(nils,0,latch,0)'])
        raw=('\n'.join(lines)+'\n').encode()
        assert raw.count(b'turn(')==sum(t for _,_,t in self.ops)
        assert raw.count(b'other(')==1+sum(1-t for _,_,t in self.ops)
        assert run(os.environ['B'],raw,checks)==1
        all_lanes=[[[a,b1,c,u,v,[hist[j-1] for j in (a,b1,c)]] for a,b1,c,u,v in lanes]
                   for _,_,_,lanes in self.slots]
        record=dict(passes=accept,actualBaselineRoute=self.mode=='Genuine',view=view,checks=witness,
            blocks=self.groups,paths=all_lanes,frameBit=checks['result'],inputs=self.inputs,
            actions=len(self.ops),turns=raw.count(b'turn('),nilTurns=sum(i==0 and t for _,i,t in self.ops),
            changes=changes,distinctValues=len(set(diagtruth)),actors=sorted(actors),
            directed=len(set((d,s) for d,s,t in self.ops)),slots=self.width,
            entryCount=len(self.inputs),diagnostics=len(diagtruth)*6,
            tape=hashlib.sha256(b''.join(struct.pack('<HHB',*op) for op in self.ops)).hexdigest(),
            bytes=len(raw),source=hashlib.sha256(raw).hexdigest())
        return record,raw
def main():
    data={}
    for tag,f in [('E',E),('U',U)]:
        assert all(q(v) and b(v,15) for v in f)
        assert [total(v for v in f if b(v,x)) for x in range(64)]==L
        data[tag]={'permutations':count(f)}
        for mode in ('Genuine','Orth','Edge','Drift','Clone','Shadow','Skip'):
            tape=Tape(f,mode);tape.build()
            row,raw=tape.program()
            if (tag,mode) in [('E','Genuine'),('U','Genuine'),('U','Drift'),('U','Shadow')]:
                p=Path(tag+mode+'.obl')
                if '--record' in sys.argv:p.write_bytes(raw)
                assert p.read_bytes()==raw
            print(tag,mode,row['view'],row['passes'],row['actions'],row['turns'],row['directed'],row['slots'])
            data[tag][mode]=row
            assert row['passes']==(mode in ('Genuine','Clone','Shadow','Drift'))
        for kind in ('Clone','Shadow'):
            assert data[tag][kind]['view']==data[tag]['Genuine']['view']
        assert data[tag]['Orth']['view'][:2]==[0,0]
        assert data[tag]['Edge']['view'][:2]!=[0,0]
    assert data['U']['Drift']['view']==data['E']['Genuine']['view']
    assert data['U']['Genuine']['tape']==data['E']['Genuine']['tape']
    for x in range(64):
        p=edge if x==16 else identity
        for y in range(64):
            d=direct(U,p,x,y)
            assert direct(U,p,x,I[d])==d
    assert direct(U,edge,16,16)!=L[16]
    print('All idempotence checks on the U drifting slices passed. Calibrated diagonal fails.')
    path=Path('evidence.json');text=json.dumps(data,sort_keys=True,separators=(',',':'))+'\n'
    if '--record' in sys.argv:path.write_text(text)
    assert path.read_text()==text
if __name__=='__main__':main()
