"""Original-eight signed pulse calibration. All signed probes are supplied."""
import json,os,hashlib,itertools,subprocess,sys,tempfile,re
from pathlib import Path
from functools import reduce
from operator import xor
from collections import Counter
def vec(v):return '['+','.join(map(str,v))+']'
def add(items):return reduce(xor,items,0)
def sha(b):return hashlib.sha256(b).hexdigest()
def put(path,b):
    if '--record' in sys.argv:Path(path).write_bytes(b)
    assert Path(path).read_bytes()==b
J=[22,41,73,134,97,146,148,104]
H=[36,96,67,99,100];M=[a^63 for a in H[:4]]
def bits(x):return format(x,'08b')[::-1]
def B(a,b):return sum((c&b).bit_count()for i,c in enumerate(J)if a>>i&1)&1
def Z(x):return add(((c&((1<<i)-1))|(1<<i)) for i,c in enumerate(J)if x>>i&1)
def eps(x,y):return (Z(x)&y).bit_count()&1
def q(x):return eps(x,x)
def T(x,y):return y^x*B(x,y)
D=[x for x in range(256)if all(not B(x,k)for k in M)]
P=[5,58,82,138]
dual=[next(x for x in D if all(B(x,b)==int(a==b)for b in P))for a in P]
F=dict(E=[1,2,4,8,16,32,64,128],U=[14,13,11,7,16,32,64,128])
prep=dict(E=[(8,5),(0,1),(5,1),(1,2),(2,6)],U=[(8,5),(5,3),(3,6),(0,1),(5,1)])
def replay(name,src,vals):
    lines=src.splitlines(True)
    goals=[j for j,t in enumerate(lines) if t.startswith(('prove ','refute '))]
    put(name+'.obl',src.encode())
    with tempfile.TemporaryDirectory() as tmp:
        out=Path(tmp)/'program.obl'
        for flip in [-1,*range(len(goals))]:
            now=lines.copy()
            if flip!=-1:
                j=goals[flip];now[j]=('prove'if now[j].startswith('refute')else'refute')+' '+now[j].split(' ',1)[1]
            code=''.join(now).encode()
            out.write_bytes(code)
            z=subprocess.run([os.environ['B'],'run',out],capture_output=True)
            assert z.returncode==(0 if flip==-1 else 2),(name,z.stderr[:200],z.stdout[:200])
            doc=json.loads(z.stdout)['payload']
            assert doc['input']['source_sha256']==sha(code)
            data=doc['result']
            assert [v['index'] for v in data['judgments']if not v['satisfied']]==([] if flip==-1 else [flip])
            assert data['space']['rank']==data['space']['ports']==8
            for key,val in vals.items():
                assert data['values'][key]==val,(name,key,val,data['values'][key])
    return dict(sha256=sha(src.encode()),bytes=len(src.encode()),reversed=len(goals))
class Program:
    def __init__(self,bank,mode):
        self.bank=bank;self.mode=mode
        f=F[bank];self.ports=['p'+str(i)for i in range(8)]
        self.g=dict(zip(self.ports,f));self.w={};self.values={};self.ops=Counter()
        self.lines=['model Calibrate {',' port '+vec(self.ports),' compare = '+vec(vec(B(a,b)for b in f)for a in f),'}']
        self.unit=self.lit('unitw',0)
        # Inputs are words, with no external grade-to-word cast.
        self.actual={k:self.lit('actual'+k,c)for k,c in zip('ABCD',[0]*4 if mode=='Zero'else [87,143,0,0])}
        self.shadow={k:self.lit('shadow'+k,0)for k in 'ABCD'}
        self.used=self.shadow if mode=='Detached'else self.actual
        self.probes=[self.lit('probe'+str(i),v) for i,v in enumerate(P)]
        self.duals=[self.lit('dual'+str(i),v)for i,v in enumerate(dual)]
    def emit(self,s,k=None):
        if k is None:k='a'+str(len(self.lines))
        self.ops.update(re.findall(r'([a-z]+)\(',s))
        self.lines.append(k+' = '+s)
        return k
    def reg(self,key,x,b):
        self.w[key]=(x,b)
        self.values[key]=dict(kind='word',x=bits(x),z=bits(Z(x)),phase=2*b,sign=b)
        return key
    def lit(self,k,x):
        u=''.join('IXZJ'[(x>>i&1)+2*(Z(x)>>i&1)]for i in range(8))
        return self.reg(self.emit('word("'+u+'")',k),x,0)
    def mult(self,*words):
        def join(a,b):
            x,s=self.w[a];y,t=self.w[b]
            return self.reg(self.emit(f'enact({a},{b})'),x^y,s^t^eps(x,y))
        return reduce(join,words)
    def inv(self,a):
        x,b=self.w[a]
        return self.reg(self.emit(f'enact({a},"inv")'),x,b^q(x))
    def effect(self,t,k,rev=False):
        d=self.used[k];u=self.inv(d)
        return self.mult(u,t,d) if rev else self.mult(d,t,u)
    def sign(self,a):
        x,b=self.w[a];assert x==0
        k=self.emit(f'enact({a},"sign")');self.values[k]=b
        return k
    def relative(self,v,w):return self.sign(self.mult(v,self.inv(w)))
    def choose(self,d,k):
        x=self.emit(f'read([{self.unit},{d}],{k})')
        return self.reg(x,*self.w[d if self.values[k]else self.unit])
    def grade(self,op,a,b):
        x=self.g[a];y=self.g[b]
        k=self.emit(f'{op}({a},{b})')
        self.g[k]=T(x,y)if op=='turn'else x^y if op=='other'else (x^y)*B(x,y)
        return k
    def report(self,label,row):
        self.lines.append(f'read {label} = '+vec(row))
        self.values[label]=[self.values[t] for t in row]
    def run(self):
        f=self.ports.copy()
        f.append(self.grade('produce',f[0],f[1]));assert self.g[f[8]]==3
        f[8]=self.grade('other',f[8],f[6]);assert self.g[f[8]]==67
        for i,j in prep[self.bank]:
            assert B(self.g[f[i]],self.g[f[j]])
            f[j]=self.grade('turn',f[i],f[j])
        axes={k:f[i]for k,i in zip('ABCDE',[6,1,8,5,2 if self.bank=='E'else 3])}
        assert list(map(self.g.get,axes.values()))==H
        rail=self.probes.copy();schedule='AACBEBDDC';flags=[];states=[128]
        for i,k in enumerate(schedule,1):
            a,x=axes[k],f[7]
            h=self.emit(f'compare([{a}],[{x}])')
            self.values[h]=B(self.g[a],self.g[x]);flags.append(h)
            f[7]=self.grade('turn',a,x);states.append(self.g[f[7]])
            if i in (2,3):rail=[self.effect(w,k)for w in rail]
            if i==3:
                four=[self.relative(w,t)for w,t in zip(rail,self.probes)]
                # This signed operand depends on actual first-stage readings.
                u=self.mult(self.unit,*[self.choose(d,z)for d,z in zip(self.duals,four)])
                assert self.w[u][0]==(self.w[self.used['A']][0]^self.w[self.used['C']][0])
                fifth=u
            if i in (6,7):fifth=self.effect(fifth,k)
            if i==7:last=self.relative(fifth,u)
        assert states==[128,164,128,195,163,163,195,160,195,128]
        self.report('hit',flags)
        self.report('calibration',four+[last]);self.report('gamma',[last])
        # Direct composite commutator is held out. It never controls the fifth choice.
        A,Bb,C,Dd=(self.actual[k]for k in 'ABCD')
        oracle=self.relative(self.mult(A,C,Bb,Dd),self.mult(Bb,Dd,A,C))
        self.report('independent',[oracle])
        same=self.emit(f'other(1,other({last},{oracle}))')
        self.values[same]=1^self.values[last]^self.values[oracle]
        self.report('aligned',[same])
        for i in range(9,0,-1):
            k=schedule[i-1]
            if i in (6,7):fifth=self.effect(fifth,k,True)
            if i in (2,3):rail=[self.effect(t,k,True)for t in rail]
            f[7]=self.grade('turn',axes[k],f[7]);assert self.g[f[7]]==states[i-1]
        assert self.w[fifth]==self.w[u] and list(map(self.w.get,rail))==list(map(self.w.get,self.probes))
        erase=self.mult(fifth,self.inv(u));assert self.w[erase]==(0,0)
        for i,j in prep[self.bank][::-1]:f[j]=self.grade('turn',f[i],f[j])
        f[8]=self.grade('other',f[8],f[6]);f[8]=self.grade('other',f[8],self.grade('produce',f[0],f[1]))
        assert [self.g[k] for k in f]==F[self.bank]+[0]
        self.lines.append('case traces = '+vec(self.g))
        for s in self.ports:
            self.lines.append(f'read trace{s} = compare({s},traces)')
            self.values['trace'+s]=[B(self.g[s],x)for x in self.g.values()]
        self.lines.append('read yes = [1]')
        for label in ['gamma','aligned']:
            self.lines.append(('prove' if self.values[label][0] else 'refute')+f' force(yes,1,{label},1)')
        out=replay(self.bank+self.mode,'\n'.join(self.lines)+'\n',self.values)
        out.update(ops=dict(self.ops),probe=self.w[u],signs=self.values['calibration'],independent=self.values[oracle],
            states=states,aligned=self.values[same],wordValues=len(self.w),diagnostics=8*len(self.g))
        return out
if __name__=='__main__':
    assert __debug__ and D==[0,5,58,63,82,87,104,109,138,143,176,181,216,221,226,231]
    assert dual==[82,138,143,104] and q(87)==q(143)==0 and B(87,143)==1
    assert set(D)==set(add(a for i,a in enumerate(P)if x>>i&1)for x in range(16))
    for a,b,c,d in itertools.product(D,repeat=4):
        u=add(y for t,y in zip(P,dual)if B(t,a)^B(t,c))
        assert u==a^c and B(u,b^d)==(B(u,b)^B(u,d))
    result={}
    for bank,mode in itertools.product('EU',['Zero','One','Detached']):
        r=Program(bank,mode).run()
        assert r['independent']==int(mode!='Zero') and r['aligned']==int(mode!='Detached')
        result[bank+mode]=r
        print(bank,mode,'probe',r['probe'],'responses',r['signs'],'independent',r['independent'])
    put('results.json',(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n').encode())
    print('65,536 finite orientation checks. Six native cases, twelve judgment reversals.')
