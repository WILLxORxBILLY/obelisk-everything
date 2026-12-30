"""Fixed interpreter and rational linear rows. One row per local constraint."""
from collections import Counter
from fractions import Fraction as F
import json
from pathlib import Path

def save(name,value):
    Path('data',name+'.json').write_text(json.dumps(value,sort_keys=True,separators=(',',':'),default=str)+'\n')
regs='ABINQ'
modes=('run','skip','take','pass')
tests={'F':'I','A':'A','B':'B',**{'R'+str(j):'N' for j in range(6)}}
edges=[]
def add(a,b,kind='plain',**kw):
    edges.append(dict(src=a,dst=b,kind=kind,**kw))
add('entry','f',init=True)
for node,r in tests.items():
    if node=='F':
        dest0,dest1='u0','u0'
        tags=[dict(setmode='run'),dict(setmode='skip')]
    elif node in ('A','B'):
        dest0,dest1='u0','u0'
        tags=[dict(setmode='take'),dict(setmode='pass')]
    else:
        j=int(node[1]);dest0,dest1='o'+str(j),'u'+str((j+1)%6)
        tags=[dict(transfer=True),dict(inc='Q') if j==5 else {}]
    add(node,dest0,'zero',**tags[0])
    add(node,'d'+node,'more',dec=r)
    add('d'+node,'d'+node,'stay')
    add('d'+node,dest1,'leave',**tags[1])
add('f','F')
for j in range(6):
    a='o'+str(j)
    add('u'+str(j),'R'+str(j))
    add(a,'f' if not j else 'u0',mode='skip')
    add(a,'u0',mode='pass',setmode='pass' if j else 'take')
    if j:add(a,'u0',mode='take',inc='I')
    else:add(a,'f',mode='take',reload=True)
    if j in (0,5):add(a,'entry',mode='run',halt=True)
    if j in (1,2):add(a,'u0',mode='run',inc='AB'[j-1],setmode='take')
    if j in (3,4):add(a,'AB'[j-3],mode='run')
names=['w'+str(i) for i in range(len(edges))]
pc=sorted(set(e['src'] for e in edges))
assert set(pc)==set(e['dst'] for e in edges)
def bag(f):
    return Counter({w:1 for w,e in zip(names,edges) if f(e)})
def V(x):
    if isinstance(x,str):return Counter({x:1}) if x else Counter()
    return Counter(x)
def sumv(*xs):
    z=Counter()
    for a in xs:z.update(V(a))
    return z
def mul(k,x):return Counter({y:i*k for y,i in V(x).items()})
def sub(x,y):return sumv(x,mul(-1,y))
def left(z):return {x:n for x,n in z.items() if n}
def code(j):return F(1,2**j)
def register(n,r,a):return code(n)**(1 if a=='x' else 2)
def at(r,a):return a+r
class System:
    def __init__(self):
        self.rows=[]; self.copies={}
        def eq(a,b):
            self.rows.append((left(sub(a,b)),False))
        def le(a,b):
            self.rows.append((left(sub(a,b)),True))
        def step(a):
            self.copies['@'+a]=[a]
            return '@'+a
        def compress(s,k):
            if k==1 or len(s)<=1:return s
            key='aggregate'+str(len(self.agg))
            if tuple(sorted(s)) not in self.agg:
                self.agg[tuple(sorted(s))]=key;eq(key,s)
            return self.agg[tuple(sorted(s))]
        self.agg={}
        def lock(b,x,y,k=1):
            if not b:return
            b=compress(b,k) if all(v==1 for v in V(b).values()) else b

            # (x-y) is zero at unit selector, bounded by k elsewhere
            for l,r in ((x,y),(y,x)):le(sub(l,r),mul(k,sub('U',b)))
        eq(bag(lambda e:True),'U')
        for i in range((len(pc)-1).bit_length()):
            bit=lambda s: (pc.index(s)>>i)&1
            key='@pc'+str(i)
            step(key[1:]);eq(key[1:],bag(lambda e:bit(e['src'])))
            eq(key,bag(lambda e:bit(e['dst'])))
        setting=bag(lambda e:'setmode' in e)
        for i in range(2):
            m='m'+str(i);on=lambda t:modes.index(t)>>i&1
            le(m,'U')
            le(bag(lambda e:'mode' in e and on(e['mode'])),m)
            le(m,sub('U',bag(lambda e:'mode' in e and not on(e['mode']))))
            # New bit = chosen bit + freely propagated mass on the remainder.
            s=bag(lambda e:'setmode' in e and on(e['setmode']))
            le(s,step(m));le('@'+m,sumv(s,sub('U',setting)))
            lock(sub('U',setting),'@'+m,m)
        halt=bag(lambda e:'halt' in e)
        le('age','U')
        le(bag(lambda e:e['src']=='entry'),'age')
        lock(sub('U',halt),mul(2,step('age')),'age',2)
        init=bag(lambda e:'init' in e)
        reload=bag(lambda e:'reload' in e)
        transfer=bag(lambda e:'transfer' in e)
        # Classify update by operand, not by instruction.
        for r in regs:
            inc=bag(lambda e:e.get('inc')==r)
            dec=bag(lambda e:e.get('dec')==r)
            for a,k in [('x',2),('y',4)]:
                v=at(r,a);nxt=step(v);le(v,'U')
                changes=sumv(inc,dec,init,halt)
                if inc:lock(inc,mul(k,nxt),v,k)
                lock(dec,nxt,mul(k,v),k)
                if r=='N':
                    lock(sumv(init,reload),nxt,'pin'+a)
                    lock(transfer,nxt,at('Q',a))
                    changes=sumv(changes,reload,transfer)
                elif r=='Q':
                    le(sumv(init,transfer),nxt)
                    changes=sumv(changes,transfer)
                else:le(init,nxt)
                lock(sub('U',changes),nxt,v)
        c=bag(lambda e:e['kind']!='plain')
        z=bag(lambda e:e['kind'] in ('zero','leave'))
        z=compress(z,4)
        J=bag(lambda e:e['dst'] in tests)
        assert not set(J)&set(c)
        eq('c',c);eq(step('c'),sumv(sub(c,z),J))
        for a,k in [('x',2),('y',4)]:
            le(a,c);le('j'+a,J)
            eq(step(a),sumv(mul(k,sub(a,z)),'j'+a))
            for r in regs:lock(bag(lambda e:e['src'] in tests and tests[e['src']]==r),a,at(r,a))
        le(mul(2,'x'),sumv('y',c))
        le(mul(2,'x'),sumv(c,z))
        for v in ('U','pinx','piny'):
            eq(step('v'+v),'v'+v);eq('v'+v,v)
        self.unit_labels=set(names)
        self.labels=sorted(set().union(*(row for row,_ in self.rows)))
        assert all(row for row,leq in self.rows)
    def compile(self):
        self.linear=[];dup={};self.bound={}
        for i,(row,leq) in enumerate(self.rows):
            r=Counter(row)

            L=[];R=[]
            for a,n in sorted(r.items()):
                self.bound.setdefault(a,1)
                for j in range(abs(n)):
                    k=a if not j else a+'.'+str(j)
                    (L if n>0 else R).append(k)
                    if j:
                        dup[k]=a
                        self.bound[k]=1
            self.linear.append([L,R,leq])
        self.dup=dup
        self.linear.extend([([k],[a],False) for k,a in sorted(dup.items())])
        return self
    def solve(self,run):
        for i,x in enumerate(run):
            y=run[(i+1)%len(run)]
            for k,terms in self.copies.items():x[k]=sum(y.get(t,0) for t in terms)
            for a in self.labels:x.setdefault(a,0)
            for terms,k in self.agg.items():x[k]=sum(x[a] for a in terms)
            for j,(row,leq) in enumerate(self.rows):
                gap=-sum(n*x[a] for a,n in row.items())
                assert gap>=0 and (leq or gap==0),(i,j,gap,row)

            for k,a in self.dup.items():x[k]=x[a]
            for l,r,leq in self.linear:assert sum(x[y] for y in l)<=sum(x[y] for y in r)
            for k,v in self.bound.items():assert 0<=x[k]<=v
        return run

def simulate(n,limit):
    reg={r:0 for r in regs};mode='run';label='entry';age=0
    rem=0;run=[];trace=[]
    for i in range(limit):
        v=dict(U=1,pinx=code(n),piny=code(n)**2,age=code(age))
        for b in (0,1):v['m'+str(b)]=modes.index(mode)>>b&1
        for a in 'xy':
            for r in regs:v[at(r,a)]=register(reg[r],r,a)
        for a in ('U','pinx','piny'):v['v'+a]=v[a]
        for j in range(5):v['pc'+str(j)]=pc.index(label)>>j&1
        step='plain'
        if label in tests:
            rem=reg[tests[label]]
            step='more' if rem else 'zero'
        elif label.startswith('d'):step='stay' if rem else 'leave'
        v['c']=int(step!='plain')
        if step!='plain':v.update(x=code(rem),y=code(rem)**2)
        (w,e),=[(w,e) for w,e in zip(names,edges) if e['src']==label and e['kind']==step and e.get('mode',mode)==mode]
        trace.append(dict(time=i,pc=label,mode=mode,edge=w,reg=reg.copy(),scratch=rem if step!='plain' else None))
        v[w]=1;run.append(v)
        if e.get('halt'):return run,trace
        if step in ('more','stay'):rem-=1
        if 'inc' in e:reg[e['inc']]+=1
        if 'dec' in e:reg[e['dec']]-=1
        if 'transfer' in e:reg['N'],reg['Q']=reg['Q'],0
        if 'reload' in e:reg['N']=n
        if 'init' in e:reg.update(A=0,B=0,N=n,I=0,Q=0)
        mode=e.get('setmode',mode);label=e['dst'];age+=1
        if label in tests:
            j=reg[tests[label]]
            v.update(jx=code(j),jy=code(j)**2)
    return None,trace
if __name__=='__main__':
    S=System().compile()
    print('pc,edges,rows,dynamic,labels,balances',len(pc),len(edges),len(S.rows),len(S.copies),len(S.bound),len(S.linear))
    print('base labels',len(S.labels),'dup',len(S.dup),'weight',sum(S.bound.values()))
    for n in (0,5,6,11,15,21,24):
        run,tr=simulate(n,5000)
        print(n,len(tr),bool(run))
        if run:S.solve(run)
