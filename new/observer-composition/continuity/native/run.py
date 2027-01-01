"""Observer 43. Independent, offline replay."""
import csv,json,subprocess,tempfile,hashlib,sys,os,itertools,math
from pathlib import Path
from functools import reduce
from operator import xor
from collections import Counter
from fractions import Fraction
write='--record' in sys.argv
J={8:[22,41,73,134,97,146,148,104],6:[36,20,11,4,2,1]}
graphs={8:[23,142,178,212],6:[140,538,553,708,884]}
def dot(a,b):return (a&b).bit_count()&1
def total(v):return reduce(xor,v,0)
def act(C,x):return total(c for i,c in enumerate(C)if x>>i&1)
def basis(n):return [1<<i for i in range(n)]
def frame(n,b):return ([14,13,11,7]+basis(n)[4:])if b else basis(n)
def vec(a):return '['+','.join(map(str,a))+']'
def sha(b):return hashlib.sha256(b).hexdigest()
def persist(f,b):
    if write:Path(f).write_bytes(b)
    assert Path(f).read_bytes()==b,f
def check(name,raw,val):
    data=raw.encode();persist(name+'.obl',data)
    rows=raw.splitlines(keepends=True)
    targets=[i for i,s in enumerate(rows)if s.startswith(('prove ','refute '))]
    assert targets
    with tempfile.TemporaryDirectory()as d:
        src=Path(d)/'run.obl'
        for flip in [-1,*range(len(targets))]:
            lines=rows.copy()
            if flip!=-1:
                j=targets[flip]
                lines[j]=('prove ' if lines[j].startswith('refute ')else 'refute ')+lines[j].split(' ',1)[1]
            full=''.join(lines).encode();src.write_bytes(full)
            q=subprocess.run([os.environ['B'],'run',src],capture_output=True)
            assert q.returncode==(0 if flip<0 else 2),(name,q.returncode,q.stderr[:500],q.stdout[:300])
            r=json.loads(q.stdout)['payload']
            assert r['input']['source_sha256']==sha(full)
            out=r['result']
            assert [i['index']for i in out['judgments'] if not i['satisfied']]==([]if flip<0 else [flip])
            assert len(out['judgments'])==len(targets) and out['all_satisfied']==(flip==-1)
            for k,e in val.items():
                v=out['values'][k]; assert v==e,(name,k,str(e)[:100],str(v)[:100])
    return {'sha256':sha(data),'bytes':len(data),'reversed':len(targets),'rank':out['space']['rank']}

class Tape:
    def __init__(self,J,ports):
        self.J=J;self.ports=ports
        self.syms=['nilp',*ports];self.val=[0,*ports.values()];self.start=self.val[:]
        self.word=[];self.trail=[];self.answers={};self.cost=Counter()
        assert set(act(J,x)for x in range(1<<len(J)))==set(range(1<<len(J)))
        self.lines=['model Witness {',' port '+vec(ports),' compare = '+vec(vec(self.B(x,y)for y in ports.values())for x in ports.values()),'}']
        self.lines.append('nilp = other('+self.syms[1]+','+self.syms[1]+')')
    def B(self,a,b):return dot(act(self.J,a),b)
    def pos(self,s):return ['nilp',*self.ports].index(s)
    def new(self,*sources):
        r=len(self.val);self.val.append(0);self.syms.append('nilp');self.start.append(0)
        for u in sources:self.add(r,u)
        return r
    def update(self,kind,d,u,v=None):
        assert d!=0 and d!=u and d!=v
        self.word.append((kind,d,u,v));self.cost[kind]+=1
        a=self.val[u];t=self.val[d];z=self.syms[d];p=self.syms[u]
        if kind=='T':n=t^(a*self.B(a,t));rhs=f'turn({p},{z})'
        if kind=='X':n=t^a;rhs=f'other({p},{z})'
        if kind=='P':
            b=self.val[v];n=t^((a^b)*self.B(a,b));rhs=f'other({z},produce({p},{self.syms[v]}))'
        s=f'w{len(self.word)}';self.lines.append(f'{s} = {rhs}')
        self.val[d]=n;self.syms[d]=s;self.trail.append((s,n))
    def add(self,d,u):self.update('X',d,u)
    def turn(self,d,u):self.update('T',d,u)
    def produce(self,u,v):
        d=self.new();self.update('P',d,u,v);return d
    def delta(self,a,x):
        d=self.new(x);self.turn(d,a);self.add(d,x);return d
    def read(self,k,u,rr):
        self.lines.append(f'case domain{k} = '+vec(self.syms[i]for i in rr))
        self.lines.append(f'read {k} = compare({self.syms[u]},domain{k})')
        self.answers[k]=[self.B(self.val[u],self.val[i])for i in rr]
        self.cost['bits']+=len(rr)
    def finish(self,name,goals):
        fwd=len(self.word)
        for op in self.word[::-1]:self.update(*op)
        assert self.word==self.word[::-1] and self.val==self.start
        self.lines.append('case trail = '+vec([r for r,v in self.trail]+self.syms))
        for i,(p,v)in enumerate(self.ports.items()):
            k=f'trace{i}'
            self.lines.append(f'read {k} = compare({p},trail)')
            self.answers[k]=[self.B(v,z)for r,z in self.trail]+[self.B(v,z)for z in self.val]
        self.lines+=goals
        r=check(name,'\n'.join(self.lines)+'\n',self.answers)
        assert r['rank']==len(self.J)
        r.update(updates=2*fwd,slots=len(self.val),charge=dict(self.cost),ports=len(self.ports),
                 diagnostic_bits=len(self.ports)*(len(self.word)+len(self.val)))
        r['observed']=sha(json.dumps(self.answers,sort_keys=True).encode())
        return r

def tiny():
    regimes=['Original','Skip','BothMoved','AfterSample','BeforeSample','CopiedMark','Unmarked','UnmarkedClone']
    results={}
    for name in regimes:
        t=Tape([2,1],dict(held=1,root=2,shadow=2))
        x,v,w=1,2,3
        old=t.new(v)
        d=t.new(x)
        t.read('initial',x,[v])
        anchor=w if name=='BothMoved' else v
        if not name.startswith('Unmarked'):t.add(anchor,x)
        if name=='CopiedMark':t.add(w,x)
        sensed=w if name=='BeforeSample' else anchor
        t.read('inspection',old,[sensed])
        use=w if name in ('AfterSample','BeforeSample','CopiedMark','BothMoved','UnmarkedClone')else v
        if name!='Skip':t.turn(d,use)
        if not name.startswith('Unmarked'):t.add(d,x)
        t.read('answer',old,[d]);t.read('second',x,[d])
        a=t.answers['answer'][0];b=t.answers['inspection'][0]
        answer=[0,7,32,39][t.val[d]]
        assert a==int(name in ('Original','BothMoved','CopiedMark','Unmarked','UnmarkedClone'))
        r=t.finish(name,['read yes = [1]',('prove' if a else 'refute')+' force(yes,1,answer,1)',
                         ('prove' if b else 'refute')+' force(yes,1,inspection,1)'])
        r.update(output=answer,sampled=b,receipt=a,post=t.answers['second'][0])
        results[name]=r
    assert all(results['Unmarked'][k]==results['UnmarkedClone'][k]for k in ['output','receipt','sampled','post'])
    return results

def square(n,b):
    F=frame(n,b)
    t=Tape(J[n],{'seed':7,'spare':3,**{f'r{i}':v for i,v in enumerate(F)}})
    actors=[t.pos('r'+str(i))for i in range(n)]
    x=t.pos('seed');resident=actors[5]
    # Two prepared values, each actually turned by resident 32.
    y=t.new(x);t.turn(y,resident)
    if n==8:
        h=t.new(t.pos('spare'));t.turn(h,resident);assert t.val[h]==35
    # Derive each next value from the displacements on all actual lanes.
    track=[x,y];accepted=[];candidates=[]
    def L(a):return t.new(*(t.delta(v,a)for v in actors))
    for step in range(4):
        a=t.produce(x,y)
        gate=t.new(h,t.delta(x,t.delta(a,h)))if n==8 else L(L(L(a)))
        offer=[t.delta(t.delta(t.delta(v,x),y),gate)for v in actors]
        assert sum(t.val[o]!=0 for o in offer)==1
        a=t.new(*offer)
        # The target is a retained version. Dispatch is a conditional service.
        z=t.new(y);t.turn(z,a)
        actual=t.produce(y,z)
        assert t.val[a]==t.val[actual] and t.val[a] in F
        accepted.append(actual);track.append(z);candidates.append(t.val[a])
        x,y=y,z
    assert candidates==([64,32]*2 if n==8 else [16,32]*2)
    assert [t.val[i] for i in track]==([7,39,103,71,7,39] if n==8 else [7,39,55,23,7,39])
    # Uniform origins: paired probe applied to the original first displacement.
    x,y=track[:2]
    local=[t.delta(v,x)for v in actors]
    s=t.new(*local);c=t.new(*(t.delta(w,y)for w in local))
    t.read('disc',s,[c]);assert t.answers['disc']==[1-b]
    t.read('live',x,accepted)
    assert t.answers['live']==[1]*4
    r=t.finish('Square'+str(n)+'EU'[b],['read yes = [1]','read required = [1,1,1,1]','prove force(required,1,live,1)',('prove' if not b else 'refute')+' force(yes,1,disc,1)'])
    r.update(track=[7,39]+list(itertools.accumulate(candidates,xor,initial=39))[1:],actors=candidates)
    return r

def lift_symbols(C,x):
    # gamma_i = X_i product of Z_j for every neighbor j>i.
    # e_x = i^(number of selected edges mod 2) ordered product of gammas.
    z=total(C[i]&~((2<<i)-1)for i in range(len(C))if x>>i&1)
    phase=dot(x,z)
    return ('-i'if phase else '')+''.join('IXZJ'[(x>>i&1)+2*(z>>i&1)]for i in range(len(C)))

def signed(t,grades,prefix='k'):
    # Deliberately supplied quotations. No coercion from profile to word.
    for i,x in enumerate(grades):
        t.lines.append(f'{prefix}{i} = word("{lift_symbols(t.J,x)}")')
        t.lines.append(f'{prefix}check{i} = enact({prefix}{i},{prefix}{i})')
        t.answers[prefix+'check'+str(i)]=dict(kind='word',phase=0,sign=0,x='0'*len(t.J),z='0'*len(t.J))
        t.cost['word']+=1;t.cost['enact']+=1
    reading=[]
    for i,j in [(0,1),(2,3),(0,2),(0,3),(1,2),(1,3)]:
        fi=f'{prefix}{i}';fj=f'{prefix}{j}';v=f'{prefix}term{i}{j}'
        t.lines+=[f'{v}f = enact({fi},{fj})',f'{v}r = enact({fj},{fi})',
                  f'{v}loop = enact({v}f,enact({v}r,"inv"))',
                  f'{v}s = enact({v}loop,"sign")']
        reading.append(v+'s')
        h=t.B(grades[i],grades[j])
        t.answers[v+'loop']=dict(kind='word',phase=2*h,sign=h,x='0'*len(t.J),z='0'*len(t.J))
        t.answers[v+'s']=h
        t.cost['enact']+=5
    t.lines.append(f'read signrow = {vec(reading)}')
    t.answers['signrow']=[t.answers[i]for i in reading]
    return t.answers['signrow']

def contacts(name,C,bank,parents,prep=(),shadow=None):
    axes=basis(len(C)); ports={f'p{i}':v for i,v in enumerate(bank)}
    ports.update({f'a{i}':v for i,v in enumerate(axes)})
    ports.update({f'copy{i}':v for i,v in enumerate(parents)})
    t=Tape(C,ports)
    actor={v:t.pos(f'p{i}')for i,v in enumerate(bank)}
    for x,y in prep:
        received=t.produce(actor[x],actor[y]);assert t.val[received]==x^y;actor[x^y]=received
    p,q,r,s=[actor[v]for v in parents]
    def slots(index):
        return tuple(t.pos('copy'+str(i)) if shadow is not None and index>=shadow else u for i,u in enumerate((p,q,r,s)))
    for i,(a,b)in enumerate([(0,1),(2,3),(0,2),(0,3),(1,2),(1,3)]):
        x=slots(i)
        t.lines.append(f'g{i} = compare({t.syms[x[a]]},{t.syms[x[b]]})')
    t.lines.append('read actualsigns = [g0,g1,g2,g3,g4,g5]')
    t.cost['bits']+=6
    signs=signed(t,parents)
    assert signs[:2]==[1,1]
    t.answers['actualsigns']=signs
    # The two orders are executed serially on separately copied axis targets.
    # A fresh produce at each branch is essential for substitution testing.
    orders=[]
    for k in [0,1]:
        a,b,c,d=slots(6+k)
        left=t.produce(a,b);right=t.produce(c,d)
        o=[]
        for i in range(len(C)):
            target=t.new(t.pos('a'+str(i)))
            for v in ([left,right]if not k else [right,left]):t.turn(target,v)
            o.append(target)
        orders.append(o)
    z=[t.new(a,b) for a,b in zip(*orders)]
    t.read('difference',p,z)
    indirect=''.join(map(str,signs[2:]))
    goals=['read ones = [1,1,1,1,1,1]','prove force(ones,1,other(signrow,actualsigns),0)',
           ('prove'if indirect=='1111'else 'refute')+' force(ones,1,other(signrow,ones),0)']
    before=[t.val[i]for i in z]
    assert (sum(signs[2:])%2==0)==(not any(before))
    r=t.finish(name,goals)
    r.update(parents=parents,matrix=indirect,sameGrade=not any(before),literal=('same' if indirect=='0000'else 'opposite' if indirect=='1111'else 'mixed'))
    return r

def cross():
    out={}
    for b in itertools.product(range(2),repeat=4):
        code=''.join(map(str,b))
        A=[16+2+4*b[0]+8*b[1],32+1+4*b[2]+8*b[3],64+8+b[0]+2*b[2],128+4+b[1]+2*b[3],1,2,4,8]
        out[code]=contacts('Pattern'+code,A,[1,2,4,8],[1,2,4,8])
        assert out[code]['matrix']==code
    for n,b,p,prep in [(6,0,[1,4,6,33],[(2,4),(1,32)]),(6,1,[5,7,11,32],[(14,11)]),
                       (8,0,[1,2,5,34],[(1,4),(2,32)]),(8,1,[14,13,64,128],[])]:
        k='Chart'+str(n)+'EU'[b];out[k]=contacts(k,J[n],frame(n,b),p,prep)
        assert out[k]['matrix']=='1111'
    for k,p in [('Silent',[1,2,64,128]),('Mixed',[1,2,4,8])]:
        out[k]=contacts(k,J[8],frame(8,0),p)
    for j in range(1,8):
        k='Between'if j==7 else 'After'+str(j)
        out[k]=contacts(k,J[8],frame(8,1),[14,13,64,128],shadow=j)
        assert out[k]['observed']==out['Chart8U']['observed']
    return out

def phasewords(n):
    root=Path('../../common/peer')
    signal=list(map(int,json.loads((root/'words.json').read_text())['trace']))
    taps=[0,4,2,8,6,10,1,3][:n]
    xs=[sum(signal[(i+j)%512]<<k for k,j in enumerate(taps))for i in range(512)]
    seen=Counter();mass=0
    with (root/'packet.csv').open()as f:
        for u in csv.DictReader(f):
            mass+=int(u['weight'])
            if u['phase']:
                i=int(u['phase']);seen[i]+=int(u['weight'])
                assert xs[i]==int(u['X'+str(n)])
                assert dot(51,xs[i])==(int(u['four_slide'])<0)
    assert len(seen)==len(signal)==512 and set(seen.values())=={8} and mass==150528
    return xs

def packet(n,b):
    C=J[n]+([128,64,512,256]if n==6 else [])
    F=frame(n,b)
    t=Tape(C,{**{f'p{i}':v for i,v in enumerate(F)},**{f'a{i}':v for i,v in enumerate(basis(len(C)))}})
    def prepare(w):return t.new(*(t.pos('a'+str(i))for i in range(len(C))if w>>i&1))
    # Paid synthesis of all lifted actors from mounted axes.
    A=list(map(prepare,graphs[n]))
    reader=prepare(51)
    # This chart is for a supplied chronological aperture. Compile all masks
    # from raw starts, each at its own placement. No indicator enters by label.
    xs=phasewords(n)
    inputs=list(map(prepare,xs))
    armed=[];probes=[]
    for i,v in enumerate(F):
        z=t.new(t.pos('p'+str(i)))
        for a in A[::-1]:t.turn(z,a)
        w=t.val[z]
        assert all(t.B(w,x)==dot(x,v) for x in xs)
        name='hits'+str(i);t.read(name,z,inputs)
        t.lines.append(f'g{i} = compare({t.syms[z]},{t.syms[reader]})')
        t.lines.append('read mask'+str(i)+' = '+vec(['g'+str(i)]*512))
        t.lines.append(f'read armed{i} = change({name},mask{i})')
        t.answers['armed'+str(i)]=[dot(v,51)*dot(v,x)for x in xs]
        t.cost['bits']+=1;armed.append('armed'+str(i));probes.append(w)
    s=reduce(lambda u,v:f'other({u},{v})',armed)
    t.lines.append(f'read sliding = {s}')
    t.read('direct',reader,inputs)
    t.answers['sliding']=[dot(51,x)for x in xs]
    assert sum(t.answers['sliding'])==256
    assert all(total(v*dot(v,x)for v in F)==x for x in xs)
    t.lines.append('read expected = '+vec(t.answers['sliding']))
    r=t.finish('Packet'+str(n)+'EU'[b],['read ones = '+vec([1]*512),'prove force(ones,1,other(sliding,expected),0)',('prove'if n==6 else 'refute')+' force(ones,1,other(direct,expected),0)'])
    r.update(distinct=len(set(xs)),selectors=n,Boolean_ands=n*512,Boolean_xors=(n-1)*512,paid_input_copies=sum(i.bit_count()for i in xs),
             uncorrected=sum(a^b for a,b in zip(t.answers['direct'],t.answers['sliding'])),slide=sha(bytes(t.answers['sliding'])),positive=256,dual=probes)
    return r

def endpoints(world,age):
    # 10 A and 12 B, unweighted ordered pathways. No trajectory is sampled.
    a,b=world
    D0=[[(2,1),(3,0)],[(3,1),(2,0)]]
    D1=[list(enumerate(r,1))for r in ([1,0,2,0],[0,2,0,1])]
    result=[]
    for i,j in D0[a]+D1[b]:
        for path in itertools.product(((0,1),(1,0),(0,-1),(-1,0)),repeat=age):
            x,y=5-i,5-j
            for p,q in path:
                if 0<=x+p<=5 and 0<=y+q<=5:x,y=sorted((x+p,y+q))
            result.append(int(y<3))
    return result
def walk(n,a,b):
    # Exact amplitude-free recurrence, separate from literal address expansion.
    D0=[[(2,1),(3,0)],[(3,1),(2,0)]]
    D1=[list(enumerate(r,1))for r in ([1,0,2,0],[0,2,0,1])]
    f=Counter((n-1-i,n-1-j)for i,j in D0[a]+D1[b])
    h=[]
    for age in range(1,n-1):
        g=Counter()
        for (x,y),k in f.items():
            for i,j in ((x+1,y),(x-1,y),(x,y+1),(x,y-1)):
                g[tuple(sorted((i,j)))if 0<=i<n and 0<=j<n else(x,y)]+=k
        assert sum(g.values())==6*4**age;f=g
        h.append([sum(k for (x,y),k in g.items() if y<cut)for cut in range(1,n//2+age%2)])
        if n==6 and age in [2,3]:
            live=sum(k for (x,y),k in g.items() if y<3)
            assert live==sum(endpoints((a,b),age))
            assert Fraction(live,6*4**age)==([Fraction(1,32),Fraction(1,24)][a]if age==2 else [Fraction(7,128),Fraction(3,64)][b])
    return h

def pairfold(a,b):
    # Two genuinely orthogonal rank charts. The bridge is an explicit readout.
    F,G=frame(6,a),frame(8,b)
    C=J[6]+[v<<6 for v in J[8]]
    ports={f'p{i}':v for i,v in enumerate(F)}
    ports.update({f'q{i}':v<<6 for i,v in enumerate(G)})
    ports.update(x0=7,x1=7<<6)
    t=Tape(C,ports)
    for k,(n,bank)in enumerate([(6,'p'),(8,'q')]):
        x=t.pos(f'x{k}');y=t.new(x);t.turn(y,t.pos(bank+'5'))
        local=[t.delta(t.pos(bank+str(j)),x)for j in range(n)]
        s=t.new(*local);c=t.new(*(t.delta(v,y)for v in local))
        t.lines.append(f'flag{k} = other(bit(1),compare({t.syms[s]},{t.syms[c]}))')
        t.cost['bits']+=1
        t.answers['flag'+str(k)]=[a,b][k]
    goals=[]
    for age in [2,3]:
        # One binary pass per entire list of initial table slot × ordered path.
        h00,h10,h01,h11=[endpoints(w,age)for w in [(0,0),(1,0),(0,1),(1,1)]]
        d=[x^y for x,y in zip(h00,h10)];e=[x^y for x,y in zip(h00,h01)]
        assert h11==[x^y^z for x,y,z in zip(h00,d,e)]
        N=len(d)
        t.lines.extend([f'read base{age} = '+vec(h00),f'read step{age}a = '+vec(d),f'read step{age}b = '+vec(e),
                        f'read u{age} = '+vec(['flag0']*N),f'read v{age} = '+vec(['flag1']*N),
                        f'read paths{age} = other(base{age},other(change(step{age}a,u{age}),change(step{age}b,v{age})))',
                        f'read goal{age} = '+vec(endpoints((a,b),age)),f'read ones{age} = '+vec([1]*N)])
        t.answers[f'paths{age}']=endpoints((a,b),age)
        goals.append(f'prove force(ones{age},1,other(paths{age},goal{age}),0)')
    r=t.finish('Fold'+'EU'[a]+'EU'[b],goals)
    r.update(counts=[sum(endpoints((a,b),j))for j in [2,3]],six=walk(6,a,b),eight=walk(8,a,b))
    return r

def denied():
    raw='''model Closed {
 port [u,v]
 compare = [[0,1],[1,0]]
}
a = word("X")
b = word("Z")
'''
    rejects={}
    for k,line,reason in [
        ('DeniedSum','failed = other(a,b)','as a case reading vector'),
        ('DeniedEnact','failed = enact(a,produce(u,v))','enact(word, ...)'),
        ('DeniedPort','p = produce(u,v)\nline missing = line(u,p)','generated profiles are not boundary ports')]:
        src=k+'.obl';data=(raw+line+'\n').encode();persist(src,data)
        out=subprocess.run([os.environ['B'],'run',src],capture_output=True)
        assert out.returncode==2 and reason in out.stderr.decode(),(k,out.returncode,out.stderr)
        rejects[k]=dict(code=out.returncode,error=out.stderr.decode().strip(),sha256=sha(data))
    return rejects

def verify():
    assert __debug__
    results=dict(tiny=tiny(),cross=cross(),denied=denied(),square={},packet={},fold={})
    for n in [6,8]:
        for b in [0,1]:
            k=str(n)+'EU'[b]
            results['square'][k]=square(n,b);results['packet'][k]=packet(n,b)
    for a,b in itertools.product(range(2),repeat=2):results['fold']['EU'[a]+'EU'[b]]=pairfold(a,b)
    assert len({z['slide']for z in results['packet'].values()})==1
    assert all(z['observed']==results['tiny']['Original']['observed']for k,z in results['tiny'].items()if k=='BothMoved')
    assert results['tiny']['Unmarked']['observed']==results['tiny']['UnmarkedClone']['observed']
    n=sum(len(v)for k,v in results.items()if k!='denied')
    inv=sum(z['reversed']for k,v in results.items()if k!='denied'for z in v.values())
    assert inv==2*n
    persist('results.json',(json.dumps(results,sort_keys=True,separators=(',',':'))+'\n').encode())
    print(n,'native positive/negative files,',inv,'independent judgment flips,',len(results['denied']),'type refusals.')
    print('Marker',[(k,v['output'],v['receipt'])for k,v in results['tiny'].items()])
    print('512-start 51 untransported mismatches',[(k,v['uncorrected'])for k,v in results['packet'].items()])
    print('Literal PairFold paths',[(k,v['counts'])for k,v in results['fold'].items()])
if __name__=='__main__':verify()
