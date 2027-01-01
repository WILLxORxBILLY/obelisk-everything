"""Observer 44. Original-eight literal order tests and same-value substitute."""
from pathlib import Path
import hashlib,json,os,sys,subprocess,tempfile,itertools,re
from collections import Counter
from functools import reduce
from operator import xor
def xs(V):return reduce(xor,V,0)
def vec(V):return '['+','.join(map(str,V))+']'
def sha(b):return hashlib.sha256(b).hexdigest()
def write(f,b):
    p=Path(f)
    if '--record'in sys.argv:p.write_bytes(b)
    assert p.read_bytes()==b,f
def execute(name,raw,expected):
    b=raw.encode()
    write(name+'.obl',b)
    lines=raw.splitlines(True)
    js=[i for i,s in enumerate(lines)if s.startswith(('prove ','refute '))]
    assert js
    with tempfile.TemporaryDirectory() as tmp:
        path=Path(tmp)/'test.obl'
        for i in [-1]+list(range(len(js))):
            s=lines.copy()
            if i!=-1:
                j=js[i]
                s[j]=('refute' if s[j].startswith('prove')else'prove')+' '+s[j].split(' ',1)[1]
            code=''.join(s).encode()
            path.write_bytes(code)
            res=subprocess.run([os.environ['B'],'run',path],capture_output=True)
            assert res.returncode==(0 if i==-1 else 2),(name,i,res.stderr[:480],res.stdout[:200])
            p=json.loads(res.stdout)['payload']
            assert p['input']['source_sha256']==sha(code)
            data=p['result'];vals=data['values']
            assert data['space']['ports']==8 and data['space']['rank']==8
            assert len(data['judgments'])==len(js)
            assert [q['index']for q in data['judgments']if not q['satisfied']]==([]if i==-1 else [i])
            for k,w in expected.items():
                assert vals[k]==w,(name,k,str(w)[:160],str(vals[k])[:160])
    return dict(bytes=len(b),sha256=sha(b),flips=len(js),
        entireValueMap=sha(json.dumps(vals,sort_keys=True).encode()))
J=[22,41,73,134,97,146,148,104]
def B(x,y):return sum((J[i]&y).bit_count()for i in range(8)if x>>i&1)&1
def T(a,x):return x^(a if B(a,x)else 0)
def q(h,x):return ((h&x).bit_count()+sum(B(1<<i,x&((1<<i)-1))for i in range(8)if x>>i&1))%2
def transfer(h,x):
    return xs((J[i]&((1<<i)-1))^(h&(1<<i))for i in range(8)if x>>i&1)
def mask(x):return format(x,'08b')[::-1]
def ordered(v):return [1<<i for i in range(8)if v>>i&1]
E=ordered(255);U=[14,13,11,7]+E[4:]
roles=['p'+str(i) for i in range(8)]
ops={'E':[(8,5),(0,1),(5,1),(1,2),(2,6)],'U':[(8,5),(5,3),(3,6),(0,1),(5,1)]}
def calc(a,b):return sum((J[i]&((1<<i)-1)&b).bit_count() for i in range(8)if a>>i&1)%2
class App:
    def __init__(self,bank,h,mode):
        self.bank=bank;self.h=h;self.mode=mode
        self.F=E if bank=='E' else U
        self.g=dict(zip(roles,self.F));self.w={};self.bits={};self.ex={};self.results={}
        self.lines=['model Lift {',' port '+vec(roles),' compare = '+vec(vec(B(x,y)for x in self.F)for y in self.F),'}']
        self.count=Counter()
        self.zero=self.grade('other','p0','p0')
        self.const=[self.bit(str(i),i)for i in [0,1]]
        self.un=self.seed(0);self.neg=self.seed(0,1)
        # LSB axis probes recovered as linear combinations of the actual 8.
        def profile(x):
            k=next(k for k in range(256)if xs(t for i,t in enumerate(self.F)if k>>i&1)==x)
            return reduce(lambda a,b:self.grade('other',a,b),[a for i,a in enumerate(roles)if k>>i&1])
        self.axis={a:profile(a)for a in E}
        dual=[profile(next(z for z in range(256)if all(B(z,b)==int(a==b)for b in E)))for a in E]
        factors=[self.seed(i) for i in E]
        def word(x):
            k=self.un
            for j,y in enumerate(dual):
                k=self.mul(k,self.choose(self.cmp(x,y),self.un,factors[j]))
            assert self.w[k]==(self.g[x],0)
            return k
        self.root=[(p,word(p))for p in roles]
        self.co=[(self.axis[a],word(self.axis[a]))for a in E[:4]]
    def emit(self,s):
        k='v'+str(len(self.lines))
        self.lines.append(k+' = '+s)
        self.count.update(re.findall(r'([a-z]+)\(',s))
        return k
    def grade(self,op,a,b):
        x,y=self.g[a],self.g[b];z=x^y if op=='other'else T(x,y)if op=='turn'else(x^y)*B(x,y)
        k=self.emit(f'{op}({a},{b})');self.g[k]=z;return k
    def term(self,s,x,w):
        k=self.emit(s);self.w[k]=(x,w)
        self.ex[k]=dict(kind='word',phase=w*2,sign=w,x=mask(x),z=mask(transfer(self.h,x)))
        return k
    def seed(self,x,w=0):
        z=transfer(self.h,x)
        token=''.join('IXZJ'[(x>>i&1)+2*(z>>i&1)] for i in range(8))
        return self.term('word("'+('-' if w else '')+token+'")',x,w)
    def mul(self,*args):
        def f(a,b):
            x,s=self.w[a];y,t=self.w[b]
            return self.term(f'enact({a},{b})',x^y,s^t^calc(x,y)^((self.h&x&y).bit_count()%2))
        return reduce(f,args)
    def inv(self,a):
        x,s=self.w[a];return self.term(f'enact({a},"inv")',x,s^q(self.h,x))
    def choose(self,k,a,b):
        return self.term(f'read([{a},{b}],{k})',*self.w[[a,b][self.bits[k]]])
    def bit(self,s,b):
        k=self.emit(s);self.bits[k]=b;self.ex[k]=b;return k
    def cmp(self,a,b):
        return self.bit(f'compare([{a}],[{b}])',B(self.g[a],self.g[b]))
    def sign(self,a):
        return self.bit(f'enact({a},"sign")',self.w[a][1])
    def sq(self,a):
        r=self.mul(a,a)
        assert self.w[r][1]==q(self.h,self.w[a][0])
        return self.sign(r)
    def eq(self,a,b):
        return self.bit(f'other(1,other({a},{b}))',int(self.bits[a]==self.bits[b]))
    def conj(self,*ks):
        return reduce(lambda a,b:self.bit(f'change({a},{b})',self.bits[a]*self.bits[b]),ks)
    def show(self,name,keys):
        self.lines.append(f'read {name} = '+vec(keys))
        self.ex[name]=[self.bits[k]for k in keys]
        self.results[name]=self.ex[name]
    def add(self,x,a):
        return self.grade('other',x[0],a[0]),self.mul(x[1],a[1])
    def step(self,x,a,inv=False):
        k=self.cmp(a[0],x[0])
        z=self.grade('turn',a[0],x[0])
        u=self.choose(k,self.un,a[1])
        r=self.mul(x[1],self.inv(self.mul(self.un,u))if inv else u)
        assert self.w[r][0]==self.g[z]
        return z,r
    def close(self,a,b):
        assert self.g[a[0]]==self.g[b[0]] and self.w[a[1]]==self.w[b[1]]
        t=self.mul(a[1],self.inv(b[1]));assert self.w[t]==(0,0)
    def prod(self,a,b):
        h=self.cmp(a[0],b[0])
        assert self.bits[h]
        return self.grade('produce',a[0],b[0]),self.mul(a[1],b[1])
    def square(self):
        # Actual held pair and 7 from original roots, no additional header positions.
        A=self.root[5];D=self.root[6];r=self.prod(*self.root[:2])
        x=self.add(r,self.co[2]);h=self.step(r,A)
        tr=[x,self.step(x,A)]
        for _ in range(4):
            p,u=tr[-2:]
            a=self.grade('produce',p[0],u[0])
            def delta(b,z):return self.grade('other',z,self.grade('turn',b,z))
            gate=self.grade('other',h[0],delta(p[0],delta(a,h[0])))
            proposals=[delta(delta(delta(z,p[0]),u[0]),gate) for z in roles]
            winner=reduce(lambda i,j:self.grade('other',i,j),proposals)
            assert sum(self.g[z]!=0 for z in proposals)==1
            dispatch=self.choose(self.cmp(winner,self.co[1][0]),D[1],A[1])
            # B(32,2)=1, B(64,2)=0. Selection of its word is charged.
            assert self.g[winner]==self.w[dispatch][0]
            tr.append(self.step(u,(winner,dispatch)))
        assert [self.g[a]for a,b in tr]==[7,39,103,71,7,39]
        self.show('squares',[self.sq(k[1])for k in [*tr[:4],r,h]])
        self.show('allHit',[self.cmp(u[0],v[0])for u,v in zip(tr,tr[1:])])
        return r,h,tr
    def table(self,name,t,mode):
        p,a,r,s=[x[1]for x in t];g=[x[0]for x in t];M=[];signs=[]
        for i,j in [(0,1),(2,3),(0,2),(0,3),(1,2),(1,3)]:
            M.append(self.cmp(g[i],g[j]))
            z=self.mul(t[i][1],t[j][1]);w=self.mul(t[j][1],t[i][1])
            ratio=self.mul(z,self.inv(w));assert self.w[ratio][0]==0
            signs.append(self.sign(ratio))
        assert [self.bits[u]for u in M]==[self.bits[u]for u in signs]
        assert ''.join(str(self.bits[u])for u in M)=='11'+mode
        actors=[self.grade('produce',g[i],g[i+1])for i in [0,2]]
        k=self.cmp(*actors);assert self.bits[k]==0
        self.show('table'+name,M+[k]);self.show('sign'+name,signs)
        sq=[self.sq(x[1])for x in t]
        fixed=[self.eq(m,self.const[int(b)])for m,b in zip(M,'11'+mode)]
        same=[self.eq(x,y)for x,y in zip(signs,M)]
        z=self.conj(*fixed,*same,self.eq(sq[0],sq[1]),self.eq(sq[2],sq[3]))
        scalar=self.conj(z,self.eq(M[2],M[3]),self.eq(M[2],M[4]),self.eq(M[2],M[5]))
        # The candidate is specialized to this cell. Its matrix and term signs gate release.
        K={'0000':self.un,'1111':self.neg}.get(mode)
        if mode=='0101':K=self.mul(r,s,self.choose(sq[2],self.un,self.neg))
        if mode=='1010':K=self.mul(r,s,self.choose(sq[2],self.neg,self.un))
        if mode=='1001':K=self.mul(r,s,p,a,self.choose(sq[0],self.un,self.neg),self.choose(sq[2],self.un,self.neg))
        # In the drift control the two left occurrences use -r,-s instead.
        drift=name=='South' and self.mode=='Drift'
        if drift:
            Lpair=[self.mul(self.neg,t[2][1]),self.mul(self.neg,t[3][1])]
        else:Lpair=[r,s]
        # Attach the actual central multiplier in this branch substitution model.
        ds=[self.mul(u,self.inv(v))for u,v in zip(Lpair,[r,s])]
        assert all(self.w[t][0]==0 for t in ds)
        signed=self.eq(*[self.sign(t)for t in ds])
        # In this named menu the two ratios are always equal, including under Drift.
        assert self.bits[signed]
        K=self.mul(self.un,self.choose(self.conj(z,signed),self.un,self.mul(ds[0],K)))
        # Literal reduced word acts on the retained anchor. Unavailable lift returns no tag.
        W=self.mul(self.root[7][1],K)
        self.close((self.root[7][0],self.mul(W,self.inv(K))),self.root[7])
        self.show('cell'+name,sq+[z,scalar,self.sign(K),self.sign(W)])
        if self.bits[z]:
            # Independent distributive check in twisted group ring. Original unnormalized sums.
            def expand(ab):
                for u,v in ab:
                    x,l=self.w[u];y,m=self.w[v]
                    yield x^y,(-1)**(l+m+((transfer(self.h,x)&y).bit_count()))
            L=dict(expand(itertools.product([p,a],Lpair)))
            R=dict(expand(itertools.product([r,s],[p,a])))
            assert len(L)==len(R)==4
            coeff=Counter()
            for x,c in L.items():
                for y,d in R.items():
                    coeff[x^y]+=c*d*(-1)**(q(self.h,y)+(transfer(self.h,x)&y).bit_count())
            v,sign=self.w[K]
            assert {u:v for u,v in coeff.items()if v}=={v:4*(-1)**sign},(name,coeff,self.w[K])
        return K
    def install(self,r):
        f=self.root.copy()
        # Occupation is an additional permission, a new expression is available here.
        no=self.grade('produce',r[0],f[6][0]);same=self.grade('turn',f[6][0],r[0])
        assert self.g[no]==0 and self.g[same]==3
        self.show('silent',[self.cmp(r[0],f[6][0])])
        f.append(self.add(r,f[6]))
        assert self.g[f[8][0]]==67
        for i,j in ops[self.bank]:
            f[j]=self.step(f[j],f[i])
        H=[f[i] for i in [6,1,8,5,2 if self.bank=='E'else 3]]
        assert [self.g[x[0]]for x in H]==[36,96,67,99,100]
        self.show('actorSquares',[self.sq(x[1])for x in H])
        return f,H
    def gate(self,r,f,H):
        # One calibrated return using the actual witness. A detached equal signed copy is also present.
        A,Bb,C,D,F=H
        stranger=self.add(F,(self.zero,self.un))
        X=f[7];W=self.prod(X,A)
        assert self.g[W[0]]==164
        keep=W[1] if self.mode!='Stale'else self.mul(W[1],self.neg)
        plan=[A,Bb,C,D,F,D,A,Bb,C]
        requests=plan.copy()
        if self.mode=='Clone':requests[4]=stranger
        if self.mode=='Swap':requests[4]=C
        if self.mode=='Skip':requests[4]=(self.zero,self.un)
        trace=[];old=X
        for k,actor in enumerate(requests):
            if k==4 and self.mode=='Skip':
                trace.append(self.bit('0',0))
            else:
                trace.append(self.cmp(X[0],actor[0]))
                X=self.step(X,actor)
        assert [self.bits[i]for i in trace]==[1,1,1,1,0,1,1,1,1]
        self.show('permits',trace)
        pulse=self.mul(self.inv(keep),X[1],A[1])
        assert self.w[pulse][0]==0
        self.show('pulse',[self.sign(pulse)])
        # Literal chronologically reversed word. No claim that the inverse schedule is endogenous.
        for k,actor in enumerate(requests[::-1]):
            if k==4 and self.mode=='Skip':continue
            X=self.step(X,actor,True)
        self.close(X,old)
        self.close(self.prod(X,A),W)
        for i,j in reversed(ops[self.bank]):f[j]=self.step(f[j],f[i],True)
        for a,b in zip(f,self.root):self.close(a,b)
        self.close((self.grade('other',f[8][0],f[6][0]),self.mul(f[8][1],self.inv(f[6][1]))),r)
        residual=self.mul(self.inv(r[1]),f[8][1],f[6][1]);assert not self.w[residual][0]
        self.show('wrongBack',[self.sign(residual)])
    def run(self):
        r,h,tr=self.square()
        f,H=self.install(r)
        # Use the same actual R endpoints on both mixed controls.
        P=self.table('North',[*tr[1:3],r,h],'0101')
        Q=self.table('South',[*tr[3:5],r,h],'1010')
        ratio=self.mul(P,self.inv(Q));assert not self.w[ratio][0]
        self.show('relative',[self.sign(ratio)])
        a=self.step(tr[0],r);b=self.step(a,self.root[6])
        self.table('Star',[r,h,a,b],'1111')
        self.table('Opposite',[H[2],H[3],H[0],H[4]],'1111')
        self.table('Silent',[r,h,H[0],H[4]],'0000')
        u,v,w,x=self.co
        pair1=self.prod(u,v);pair2=self.prod(w,x)
        self.table('Fold',[u,self.step(u,pair1),w,self.step(w,pair2)],'1001')
        self.gate(r,f,H)
        # Independently expose each generated profile under a spanning panel.
        self.lines.append('case domainTrail = '+vec(self.g))
        for j,p in enumerate(roles):
            self.lines.append(f'read trail{j} = compare({p},domainTrail)')
            self.ex[f'trail{j}']=[B(self.g[p],v)for v in self.g.values()]
        self.lines.append('read yes = [1]')
        for key in ['pulse','relative','wrongBack']:
            self.lines.append(('prove'if self.results[key][0]else'refute')+f' force(yes,1,{key},1)')
        source='\n'.join(self.lines)+'\n'
        ans=execute(self.bank+str(self.h)+self.mode,source,self.ex)
        ans.update(ops=dict(self.count),rows=self.results,wordValues=len(self.w),diagnosticBits=8*len(self.g),
             tableOutputBits=sum(len(v)for v in self.results.values()))
        return ans
if __name__=='__main__':
    assert __debug__
    modes=['Real','Clone','Swap','Skip','Stale','Drift']
    results={}
    for bank in 'EU':
        for h in [0,255,101]:
            for mode in (modes if h==255 else ['Real']):
                ans=App(bank,h,mode).run()
                print(bank,h,mode,ans['rows']['squares'],ans['rows']['relative'],ans['rows']['pulse'])
                results[bank+str(h)+mode]=ans
            if h==255:
                assert len({results[bank+'255'+m]['entireValueMap']for m in modes[:3]})==1
                assert results[bank+'255Real']['rows']==results[bank+'255Skip']['rows']
                assert results[bank+'255Real']['rows']['pulse']==[1]
                assert results[bank+'255Real']['rows']['relative']==[1]
                assert results[bank+'255Drift']['rows']['relative']==[0]
                assert results[bank+'255Stale']['rows']['pulse']==[0]
    reject={}
    raw=Path('E255Real.obl').read_text().splitlines()
    for name,st,reason in [('NoLift','fail = other(v7,v8)','as a case reading vector'),
                           ('NoSlot','child = produce(p0,p1)\nline failed = line(p0,child)','generated profiles are not boundary ports')]:
        b=('\n'.join(raw[:9]+[st])+'\n').encode()
        f=name+'.obl';write(f,b)
        p=subprocess.run([os.environ['B'],'run',f],capture_output=True)
        assert p.returncode==2 and reason in p.stderr.decode(),(name,p.stderr)
        reject[name]=dict(sha256=sha(b),error=p.stderr.decode().strip(),exit=p.returncode)
    write('reject.json',(json.dumps(reject,sort_keys=True)+'\n').encode())
    print('Specific type refusals',len(reject))
    write('bills.json',(json.dumps(results,separators=(',',':'),sort_keys=True)+'\n').encode())
    print('Rank eight native:',len(results),'models and',sum(r['flips'] for r in results.values()),'judgment reversals.')
