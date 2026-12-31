"""Positive shared populations with no promise of prior basis checks."""
from calls import *
from itertools import combinations
def columns():
    P=[v for v in range(1,64) if q(v)]
    # independent equations for WW^t, W diag(W^t c) W^t
    rows={}
    for unit in (0,1):
        for i in range(6):
            for j in range(i,6):
                bit=int(i==j)
                w=sum(1<<k for k,v in enumerate(P) if v>>i&v>>j&1 and (not unit or D(v,63)))
                while w:
                    t=w.bit_length()-1
                    if t not in rows:rows[t]=(w,bit);break
                    a,b0=rows[t];w^=a;bit^=b0
                else:assert not bit
    ids={}
    for l in product([0,1],repeat=len(P)-len(rows)):
        w=sum((1<<j)*bit for j,bit in zip(sorted(set(range(len(P)))-rows.keys()),l))
        for i,(r,b0) in sorted(rows.items()):w^=(b0^D(r,w))<<i
        f=[v for i,v in enumerate(P) if w>>i&1]
        p=sum(1<<h for h,(i,j,k) in enumerate(combinations(E[:5],3)) if sum(D(i,v)*D(j,v)*D(k,v)for v in f)%2)
        ids.setdefault(p,[]).append(f)
    assert len(P)==36
    assert len(rows)==30 and len(ids)==32
    for p,l in ids.items():
        l.sort(key=len)
        assert len(l)==2 and set(l[0])^set(l[1])==set(P)
    return dict(sorted(ids.items()))
bank=columns()
ps=list(bank)
def prod(f,x,y):return total(v for v in f if D(v,x)&D(v,y))
def good(x,y):return q(I[x]) and not b(I[x],I[y]) and not b(x,I[y])
def search():
    Ls=[]
    for x,y in product(range(64),repeat=2):
        m=[prod(bank[p][0],x,y)for p in ps]
        n=[prod(bank[p][0],x,t)for p,t in zip(ps,m)]
        Ls.append((len(set(zip(m,n))),sum(a!=c for a,c in zip(m,n)),x,y,m,n))
    print('max',max(a for a,*_ in Ls),max(b for a,b,*_ in Ls))
    print('sizes', [len(l[0]) for l in bank.values()],ps)
    rows={}
    for a,c,x,y,m,n in Ls:
        if not good(x,y):continue
        if len(set(m))<4:continue
        sig={sum(D(z,t)<<i for i,t in enumerate(m)):z for z in range(1,64) if q(I[z])}
        rows[x,y]=sig
    def uniq(res):
        return len({sum((v>>i&1)<<j for j,v in enumerate(res)) for i in range(32)})
    for (x,y),h in rows.items():
        if uniq(list(h))!=8:continue
        for (w,v),j in rows.items():
            if uniq(list(h)+list(j))!=32:continue
            for m in combinations(h,3):
                if uniq(m)!=8:continue
                for l in combinations(j,2):
                    if uniq(m+l)==32:
                        print([(x,y,[h[r]for r in m]),(w,v,[j[r]for r in l])]);return

panel=[(1,2,[59,55,47]),(1,16,[59,55])]
class Full(Receiver):
    def __init__(self,f):
        self.inputs=E+f
        self.names=['a'+str(i) for i in range(6)]+['r'+str(i)for i in range(30)]
        self.axis={0:0,**{k:i+1 for i,k in enumerate(E)}}
        self.ops=[];self.width=len(self.inputs)+1;self.blocks={}
        self.W=list(range(7,37))
    def combine(self,X,Y,W):
        acc=self.reg()
        for v in W:
            d=self.reg(Y)
            self.emit(d,v,1)
            if X:self.emit(d,X,1);self.emit(d,v,1)
            self.emit(d,Y);self.emit(acc,d)
        return acc
    def mark(self,s):self.blocks[s]=[len(self.ops),sum(u[2] for u in self.ops),self.width]
    def build(self):
        # Calibration under positive profiles, no free metric of the population.
        self.ok=6
        for x,key in [(0,'transfer'),(63,'unit')]:
            for y in E:
                v=self.combine(self.constant(I[x]),self.constant(I[y]),self.W)
                # n even. Remove echo cross terms assuming the earlier transfer passed.
                if x:
                    if b(I[x],I[y]):self.emit(v,self.constant(x))
                    if b(x,I[y]):self.emit(v,self.constant(I[x]))
                self.emit(v,self.constant(y))
                for a in E:
                    self.ok=self.bitAnd(self.ok,self.reg(6,self.weighted(v,a,32)))
            self.mark(key)
            if not x:self.lok=self.ok
        self.cal=self.ok
        self.bits=[]
        for x,y,Z in panel:
            assert good(x,y)
            v=self.combine(self.constant(I[x]),self.constant(I[y]),self.W)
            for z in Z:self.bits.append(self.weighted(v,I[z],32))
        self.mark('identify')
        a,t,*rest=self.bits
        for b0 in [self.reg(a,t)]+rest:self.ok=self.bitAnd(self.ok,self.reg(6,b0))
        self.rival=self.bitAnd(self.ok,a)
        mask=self.bitMove(self.rival,15)
        # Keep a safe actor palette on failure. No actors with q=0.
        self.compiled=[self.reg(i+1,mask) if i<4 else i+1 for i in range(6)]
        self.release=[self.reg(v,e+1,self.bitMove(self.ok,1<<e))for e,v in enumerate(self.compiled)]
        self.mark('decode')
        X=self.constant(I[17]);Y=self.reg(*(self.bitMove(self.ok,a)for a in axes(I[21])))
        self.first=self.combine(X,Y,self.W)
        self.mark('serve')
        replay=self.inverse(self.first)
        self.again=self.combine(X,replay,self.W)
        self.mark('repeat')
        self.copy=self.combine(X,Y,self.compiled)
        self.mark('compiled')
        self.mid=len(self.ops);self.ops+=self.ops[::-1]
        self.mark('undo')
    def check(self,p):
        boot=[0]+self.inputs+[0]*(self.width-len(self.inputs)-1)
        values=boot[:];names=['nilp']+self.names+['nilp']*(len(boot)-37)
        table=csv([csv([b(i,j)for j in self.inputs])for i in self.inputs])
        src=['model Discover {',' port '+csv(self.names),' compare = '+table,'}','nilp = other(a0,a0)']
        history=[];logs=[];actors=set();checks={};changes=0
        for k,(i,j,t) in enumerate(self.ops,1):
            x,y=values[j],values[i]
            if t:assert q(x);actors.add(x)
            assert i>36 and i!=j
            values[i]=act(x,y) if t else x^y
            changes+=int(values[i]!=y)
            v='d'+str(k)
            src.append(v+' = '+('turn' if t else 'other')+'('+names[j]+','+names[i]+')')
            names[i]=v;logs.append(v);history.append(values[i])
            if k==self.mid:
                def at(a):return values[a]
                status=[at(a)//32 for a in [self.lok,self.cal,self.ok]]
                code=[at(a)//32 for a in self.bits]
                used=[at(a) for a in [self.first,self.again,self.copy]]
                emitted=list(map(at,self.release))
                if p>=0:
                    assert status[:2]==[1,1]
                    assert code==[D(z,prod(self.inputs[6:],x,y)) for x,y,Z in panel for z in Z]
                else:assert status[:2]==[int(p==-2),0]
                assert status[2]==int(p in [0,75])
                assert used==[{0:17,75:27}.get(p,0)]*3
                assert emitted=={0:E,75:U}.get(p,[0]*6)
                src.extend(['case signal = ['+names[self.ok]+']','read decision = compare(a0,signal)'])
                checks['decision']=[status[2]]
        assert boot==values
        src.append('case history = '+csv(logs+names))
        for i,a in enumerate(E):
            key='read'+str(i);src.append('read '+key+' = compare(a'+str(i)+',history)')
            checks[key]=[b(a,z)for z in history+values]
        src+=['read nils = [0]',('refute' if status[2] else 'prove')+' force(nils,0,decision,0)']
        raw=('\n'.join(src)+'\n').encode()
        assert run(os.environ['B'],raw,checks)==1
        return raw,dict(id=p,code=code,status=status,output=emitted,live=used,changes=changes,
          alphabet=sorted(set(history+boot)),actors=sorted(actors),checks=len(checks['read0'])*6,
          source=hashlib.sha256(raw).hexdigest(),body=hashlib.sha256(str(self.ops).encode()).hexdigest())
def main():
    search()
    assert [p for p in ps if all(prod(bank[p][0],x,prod(bank[p][0],x,y))==prod(bank[p][0],x,y)
                         for x in range(64) for y in range(64))]==[0,75]
    # A second transfer-preserving control breaks just the unit. Seek a
    # parity dependency of the positive second moments that changes the unit.
    basis={};bad=None
    for v in range(1,64):
        if not q(v):continue
        f={v};u=sum(D(v,i)*D(v,j)<<h for h,(i,j) in enumerate(product(E,repeat=2)))
        while u:
            t=u.bit_length()
            if t not in basis:basis[t]=u,f;break
            a,l=basis[t];u^=a;f=f^l
        if not u and len(f)%2==0 and any(prod(f,63,y)for y in E):bad=sorted(f^set(E));break
    assert bad and all(total(v for v in bad if D(v,y))==y for y in E)
    results={}
    for p,l in list(bank.items())+[(-1,[[1]*6]),(-2,[bad])]:
        for i,s in enumerate(l):
            f=s+[1]*(30-len(s))
            assert len(f)==30 and len(s)%2==0
            w=Full(f);w.build();raw,row=w.check(p)
            row['inputs']=f;results[str(p)+'/'+str(i)]=row
            if p in [75,656,-2] and i==0:
                path=Path('Full'+str(p)+'.obl')
                if '--record' in sys.argv:path.write_bytes(raw)
                assert path.read_bytes()==raw
    for r in results.values():
        if r["id"]>=0:assert total(a for a,t in zip([9,66,460,656,800],r["code"])if t)==r["id"]
    assert len({tuple(r['code']) for r in results.values() if r['id']>=0})==32
    assert len({r['body']for r in results.values()})==1
    content=dict(cost=w.blocks,records=results)
    text=json.dumps(content,separators=(',',':'),sort_keys=True)+'\n'
    path=Path('full.json')
    if '--record' in sys.argv:path.write_text(text)
    assert path.read_text()==text
    print('66 native populations, 32 calibrated tensors, two calibration failures, all inverses and opposite judgments.',w.blocks)
if __name__=='__main__':main()
